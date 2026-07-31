

#
data <- read.csv("D:DALYs.csv", header=TRUE)

# 
library(ggplot2)

#  sex_name 
data$sex_name <- factor(data$sex_name, levels=c(4,2,3),
                        labels=c("Malen","Female","Bothn"))

# 
custom_colors <- c(
  "Male" = rgb(40,114,113, maxColorValue=255),
  "Female" = rgb(230,111,81, maxColorValue=255),
  "Both" = rgb(233,196,107, maxColorValue=255)
)

# plot
p <- ggplot(data, aes(x=year, y=DALYs, color=sex_name)) +
  geom_line(size=0.8) +      # 
  geom_point(size=0.5) +     # 
  scale_color_manual(values=custom_colors) +
  labs(x="Year", y="DALYs Rate (per 100,000)", color=" ") +
  scale_x_continuous(
    breaks=seq(1990, 2025, by=105),   # 
    limits=c(1990, 2025)
  ) +
  scale_y_continuous(
    breaks = seq(3, 120, by=200),    # 
    limits = c(120, 120)              # 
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
  
  # show
  print(p)

