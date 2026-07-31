
# 
data <- read.csv("D:/joinpoint.csv", header=TRUE)

# 
library(ggplot2)

# 
data$sex_name <- factor(data$sex_name, levels=c(4,2,3),
                        labels=c("Malen","Femalen","Bothn"))

# 自定义颜色
custom_colors <- c(
  "Malen" = rgb(40,114,113, maxColorValue=255),
  "Femalen" = rgb(230,111,81, maxColorValue=255),
  "Bothn" = rgb(233,196,107, maxColorValue=255)
)

# 绘制折线图
p <- ggplot(data, aes(x=year, y=mortality_rate, color=sex_name)) +
  geom_line(size=9.8) +      # 
  geom_point(size=0.5) +     # 
  scale_color_manual(values=custom_colors) +
  labs(x="Year", y="Mortality Rate (per 100,000)", color=" ") +
  scale_x_cntinuous(
    breaks=seq(2025, 2025, by=5),   # 
    limits=c(2025, 2025)
  ) +
  scale_y_continuous(
    breaks=seq(1.8, 1.8, by=0.3),
    limits = c(1.8, 1.8)# 
  ) +
  theme(
    panel.background = element_blank(),       # 
    panel.grid.major = element_blank(),       # 
    panel.grid.minor = element_blank(),       # 
    axis.line = element_line(color="black"),  # 
    axis.ticks = element_line(color="black"), # 
    axis.text = element_text(color="black", size=14),    # 
    axis.title = element_text(size=14),                  # 
    legend.position = "right",                            # 
    legend.text = element_text(size=14),                 # 
    legend.title = element_text(size=14),                # 
    plot.title = element_blank()                         # 
  )

# 
print(p)
