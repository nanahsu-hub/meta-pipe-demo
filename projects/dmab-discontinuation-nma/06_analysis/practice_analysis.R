# CLASSROOM PRACTICE RUN: 2 trials (Lee 2024, Ferrari 2026). Not the review's findings.
# Ratio of means (ROM) on the log scale from medians/IQRs; common-effect NMA via metafor::rma.mv.
suppressPackageStartupMessages(library(metafor))
args <- commandArgs(trailingOnly = FALSE)
here <- dirname(normalizePath(sub("--file=", "", args[grep("--file=", args)])))
root <- normalizePath(file.path(here, ".."))
ex <- read.csv(file.path(root, "05_extraction/extraction.csv"), stringsAsFactors = FALSE)
dir.create(file.path(here, "tables"), showWarnings = FALSE); dir.create(file.path(here, "figures"), showWarnings = FALSE)

# --- median/IQR -> mean/SD ------------------------------------------------------
wan <- function(m, q1, q3, n) data.frame(mean = (q1 + m + q3) / 3, sd = (q3 - q1) / 1.35)
luo_wan <- function(m, q1, q3, n) {               # sensitivity: n-dependent weights
  w <- 0.7 + 0.39 / n
  data.frame(mean = w * (q1 + q3) / 2 + (1 - w) * m,
             sd = (q3 - q1) / (2 * qnorm((0.75 * n - 0.125) / (n + 0.25))))
}
arm_stats <- function(d, f) cbind(d, f(d$median, d$q1, d$q3, d$arm_n))

# --- contrasts vs a comparator arm within each trial ------------------------------
contrasts <- function(d, ref_node, measure = "ROM", f = wan) {
  out <- list()
  for (s in unique(d$study_id)) {
    a <- arm_stats(d[d$study_id == s, ], f)
    ref <- if (ref_node %in% a$node) ref_node else a$node[1]
    r <- a[a$node == ref, ][1, ]
    for (i in which(a$node != ref)) {
      es <- escalc(measure, m1i = a$mean[i], sd1i = a$sd[i], n1i = a$arm_n[i],
                   m2i = r$mean, sd2i = r$sd, n2i = r$arm_n)
      out[[length(out) + 1]] <- data.frame(study_id = s, t1 = a$node[i], t2 = r$node, yi = es$yi, vi = es$vi)
    }
  }
  do.call(rbind, out)
}

nma_fit <- function(cd, nodes, ref) {
  for (t in setdiff(nodes, ref)) cd[[t]] <- (cd$t1 == t) - (cd$t2 == t)
  X <- as.matrix(cd[, setdiff(nodes, ref), drop = FALSE])
  rma.mv(cd$yi, cd$vi, mods = X, intercept = FALSE, method = "FE")
}

res <- list()
fmt <- function(label, est, lo, hi, k, note = "")
  data.frame(analysis = label, ratio = exp(est), lower = exp(lo), upper = exp(hi), k = k, note = note)

# 1. PRIMARY: CTX, 12-month window (only Ferrari has data)
d12 <- subset(ex, outcome == "CTX" & window == "12mo")
c12 <- contrasts(d12, "ZOL6")
f12 <- rma(c12$yi, c12$vi, method = "FE")
res[[1]] <- fmt("CTX 12-mo window: ZOL_DELAY vs ZOL6", f12$b, f12$ci.lb, f12$ci.ub, nrow(c12), "Ferrari only; quasi-randomised")

# 2. CTX, 24-month window: network DMAB_CONT - ZOL6 - ZOL_DELAY
d24 <- subset(ex, outcome == "CTX" & window == "24mo")
nodes <- c("ZOL6", "DMAB_CONT", "ZOL_DELAY")
run24 <- function(f, tag) {
  cd <- contrasts(d24, "ZOL6", f = f)
  fit <- nma_fit(cd, nodes, "ZOL6")
  b <- coef(fit); V <- vcov(fit)
  ind <- b["ZOL_DELAY"] - b["DMAB_CONT"]; se <- sqrt(V["ZOL_DELAY","ZOL_DELAY"] + V["DMAB_CONT","DMAB_CONT"] - 2 * V["ZOL_DELAY","DMAB_CONT"])
  rbind(fmt(paste0("CTX 24-mo window: DMAB_CONT vs ZOL6", tag), b["DMAB_CONT"], fit$ci.lb[1], fit$ci.ub[1], 1, "Lee (direct)"),
        fmt(paste0("CTX 24-mo window: ZOL_DELAY vs ZOL6", tag), b["ZOL_DELAY"], fit$ci.lb[2], fit$ci.ub[2], 1, "Ferrari (direct)"),
        fmt(paste0("CTX 24-mo window: ZOL_DELAY vs DMAB_CONT", tag), ind, ind - 1.96 * se, ind + 1.96 * se, 0, "indirect only (Bucher)"))
}
res[[2]] <- run24(wan, "")
res[[3]] <- run24(luo_wan, " [sens: Luo/Wan n-weighted]")

# 3. Sensitivity: exclude quasi-randomised trial (Ferrari) -> only Lee remains
cL <- contrasts(subset(d24, study_id == "LEE2024_DST"), "ZOL6")
res[[4]] <- fmt("CTX 24-mo window, excl. quasi-RCT: DMAB_CONT vs ZOL6", cL$yi, cL$yi - 1.96 * sqrt(cL$vi), cL$yi + 1.96 * sqrt(cL$vi), 1, "Lee only")

tab <- do.call(rbind, res); rownames(tab) <- NULL
# 4. LS and TH BMD % change, Lee only: mean difference (ZOL6 - DMAB_CONT)
for (o in c("LS_BMD_pctchange", "TH_BMD_pctchange")) {
  a <- arm_stats(subset(ex, outcome == o), wan)
  z <- a[a$node == "ZOL6", ]; r <- a[a$node == "DMAB_CONT", ]
  es <- escalc("MD", m1i = z$mean, sd1i = z$sd, n1i = z$arm_n, m2i = r$mean, sd2i = r$sd, n2i = r$arm_n)
  tab <- rbind(tab, data.frame(analysis = paste(o, ": ZOL6 minus DMAB_CONT (percentage points, MD)"),
                               ratio = es$yi, lower = es$yi - 1.96 * sqrt(es$vi), upper = es$yi + 1.96 * sqrt(es$vi), k = 1, note = "Lee only; MD not ratio"))
}
# 5. Vertebral fracture: Lee only (Ferrari double-zero, no information)
vf <- subset(ex, outcome == "vertebral_fracture" & study_id == "LEE2024_DST")
z <- vf[vf$node == "ZOL6", ]; r <- vf[vf$node == "DMAB_CONT", ]
es <- escalc("RR", ai = z$events, n1i = z$arm_n, ci = r$events, n2i = r$arm_n, add = 0.5, to = "only0")
tab <- rbind(tab, data.frame(analysis = "Vertebral fracture: ZOL6 vs DMAB_CONT (RR)", ratio = exp(es$yi),
                             lower = exp(es$yi - 1.96 * sqrt(es$vi)), upper = exp(es$yi + 1.96 * sqrt(es$vi)), k = 1,
                             note = "Lee only, 0.5 continuity correction; Ferrari 0/34 events excluded (double zero)"))
tab[, 2:4] <- round(tab[, 2:4], 3)
write.csv(tab, file.path(here, "tables/practice_results.csv"), row.names = FALSE)
print(tab, right = FALSE)

# --- Figures (300 dpi) --------------------------------------------------------------
f24 <- res[[2]]
png(file.path(here, "figures/forest_ctx_24mo.png"), width = 7, height = 3.2, units = "in", res = 300)
forest(x = log(f24$ratio), ci.lb = log(f24$lower), ci.ub = log(f24$upper), atransf = exp,
       slab = sub("CTX 24-mo window: ", "", f24$analysis), xlab = "Ratio of mean CTX (log scale)",
       refline = 0, header = c("Comparison (practice run, 2 trials)", "Ratio [95% CI]"), cex = 0.8)
dev.off()
png(file.path(here, "figures/network_graph.png"), width = 6, height = 2.6, units = "in", res = 300)
par(mar = c(1, 1, 2, 1))
xy <- c(DMAB_CONT = 1, ZOL6 = 2, ZOL_DELAY = 3)
plot(NA, xlim = c(0.6, 3.4), ylim = c(0.5, 1.5), axes = FALSE, xlab = "", ylab = "", main = "Network (practice run): CTX, 24-month window", cex.main = 0.9)
segments(1, 1, 2, 1, lwd = 4, col = "grey40"); segments(2, 1, 3, 1, lwd = 2, col = "grey40")
text(1.5, 1.12, "Lee 2024 (RCT, n=98)", cex = 0.75); text(2.5, 1.12, "Ferrari 2026 (quasi-RCT, n=23)", cex = 0.75)
points(xy, rep(1, 3), pch = 21, bg = "#2C6FAC", cex = 4)
text(xy, rep(0.72, 3), names(xy), cex = 0.8)
dev.off()
cat("\nWritten: tables/practice_results.csv, figures/forest_ctx_24mo.png, figures/network_graph.png\n")

# --- Inputs for evidence_profile.py (log scale, reference ZOL6, 24-mo window, Wan method) ---
cd24 <- contrasts(d24, "ZOL6"); fit24 <- nma_fit(cd24, nodes, "ZOL6")
vs <- data.frame(treatment = c("ZOL6", "DMAB_CONT", "ZOL_DELAY"),
                 TE = c(0, coef(fit24)), lower = c(0, fit24$ci.lb), upper = c(0, fit24$ci.ub),
                 k_direct = c(NA, 1, 1), is_ref = c(TRUE, FALSE, FALSE))
write.csv(vs, file.path(here, "tables/effects_vs_reference.csv"), row.names = FALSE, na = "")
write.csv(data.frame(comparison = character(), k = integer(), prop_direct = numeric()),
          file.path(here, "tables/netsplit.csv"), row.names = FALSE)   # line network: no direct+indirect pairs

# --- Harms summary -------------------------------------------------------------------
harms <- data.frame(
  outcome = c("Vertebral fracture", "Vertebral fracture", "Acute-phase reaction (flu-like)", "Acute-phase reaction", "Osteonecrosis of the jaw / atypical femoral fracture"),
  study_id = c("LEE2024_DST", "FERRARI2026", "FERRARI2026", "LEE2024_DST", "both"),
  result = c("ZOL6 3/76 vs DMAB_CONT 0/25 (year 1); RR 2.36 (0.13-44.3)",
             "0 events in all arms over 24 months after first Zol",
             "34.1% of all patients; not reported by arm",
             "not reported",
             "no cases reported"),
  poolable = c("single trial", "no (double zero)", "no (not by arm)", "no", "no"))
write.csv(harms, file.path(here, "tables/harms_summary.csv"), row.names = FALSE)
cat("Written: tables/effects_vs_reference.csv, tables/netsplit.csv, tables/harms_summary.csv\n")
