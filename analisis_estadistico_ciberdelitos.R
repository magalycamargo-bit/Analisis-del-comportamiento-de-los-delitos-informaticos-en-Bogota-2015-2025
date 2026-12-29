
# ==============================================================================
# Pruebas de hipótesis estadísticas sobre variaciones temporales
# Delitos informáticos en Bogotá D.C. (2015–2025)
# Entrada: tabla limpia fact_delitos_bogota.csv (exportada desde MySQL)
# ==============================================================================

# 1. Cargar directamente la tabla limpia exportada desde MySQL
df <- read.csv("fact_delitos_bogota.csv", stringsAsFactors = FALSE, fileEncoding = "UTF-8")

cat("Filas limpias:", nrow(df), "\n")
cat("Total casos:  ", sum(df$total_casos), "\n\n")

# 2. Agrupar por año y mes (132 observaciones mensuales)
mensual <- aggregate(total_casos ~ anio + mes, data = df, FUN = sum)

# 3. Asignar el periodo hito
mensual$hito <- ifelse(
  mensual$anio <= 2019, "1. Pre-pandemia (2015-2019)",
  ifelse(mensual$anio <= 2021, "2. Pandemia (2020-2021)",
         "3. Expansión IA (2022-2025)")
)
mensual$hito <- factor(mensual$hito)

# 4. Estadística descriptiva y prueba de normalidad Shapiro-Wilk por hito
cat("=== ESTADÍSTICA DESCRIPTIVA Y SHAPIRO-WILK ===\n")
for (nivel in levels(mensual$hito)) {
  datos <- mensual$total_casos[mensual$hito == nivel]
  sw <- shapiro.test(datos)
  cat(sprintf(
    "%s | n=%d | Media=%.1f | Mediana=%.1f | IQR=%.1f | W=%.4f | p=%.4e\n",
    nivel, length(datos), mean(datos), median(datos), IQR(datos),
    sw$statistic, sw$p.value
  ))
}

# 5. Prueba global no paramétrica: Kruskal-Wallis
cat("\n=== PRUEBA DE KRUSKAL-WALLIS (3 HITOS) ===\n")
kw <- kruskal.test(total_casos ~ hito, data = mensual)
print(kw)

# 6. Comparaciones por pares: U de Mann-Whitney con corrección Bonferroni
cat("\n=== PRUEBAS U DE MANN-WHITNEY (BONFERRONI, alpha = 0.0167) ===\n")
pw <- pairwise.wilcox.test(
  mensual$total_casos,
  mensual$hito,
  p.adjust.method = "bonferroni",
  exact = FALSE
)
print(pw)

# 7. Gráfico boxplot por periodo hito +
boxplot(
  total_casos ~ hito,
  data = mensual,
  col = c("#2B5B84", "#D97706", "#1E3A5F"),
  main = "Distribución mensual de denuncias por periodo hito en Bogotá (2015–2025)",
  xlab = "Periodo histórico",
  ylab = "Denuncias mensuales",
  names = c("Pre-pandemia\n(2015–2019)", "Pandemia\n(2020–2021)", "Expansión IA\n(2022–2025)")
)

png("boxplot_hitos_bogota.png", width = 900, height = 520, res = 120)
boxplot(
  total_casos ~ hito,
  data = mensual,
  col = c("#2B5B84", "#D97706", "#1E3A5F"),
  main = "Distribución mensual de denuncias por periodo hito en Bogotá (2015–2025)",
  xlab = "Periodo histórico",
  ylab = "Denuncias mensuales",
  names = c("Pre-pandemia\n(2015–2019)", "Pandemia\n(2020–2021)", "Expansión IA\n(2022–2025)")
)
dev.off()
cat("\nGráfico guardado en: boxplot_hitos_bogota.png\n")