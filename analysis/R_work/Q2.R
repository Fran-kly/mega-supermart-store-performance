library(tidyverse)
df <- read_csv("C:/Users/HPEB840/Downloads/Data Analytics Mentorship Programme(RDAMP)/Task 3/Task3_Files/data/sql_export/Q2_Daily.csv")
# Filter for usable days
df_clean <- df |> 
  filter(All12HoursAvailable == 1,!is.na(Visitors))
# 3. Calculate Correlations (Pearson and Spearman)
corr_results <- df_clean |> 
  group_by(StoreID,SourceYear) |> 
  summarise(
    Usable_days = n(),
    Pearson_cor = cor(Visitors,NetSalesCAD,method="pearson"),
    Spearman_cor = cor(Visitors,NetSalesCAD,method="spearman")
  ) |> 
  mutate(across(where(is.numeric),~round(.,2)))
print("----Correlataion Results---")
print(as.data.frame(corr_results))
write.csv(corr_results,"C:/Users/HPEB840/Downloads/Data Analytics Mentorship Programme(RDAMP)/Task 3/Task3_Files/data/R_work/Q2_Correlation_Summary.csv",row.names = F)

#Create Scatter Plots
p <- ggplot(df_clean,aes(x=Visitors, y=NetSalesCAD))+
  geom_point(alpha = 0.3,colour = "grey")+
  geom_smooth(method = "lm",colour = "blue",se=T)+
  facet_grid(SourceYear~StoreID, scales = "free")+
  labs(
    title = "Daily Footfall vs. Daily Net Sales(By Store & Year)",
    x= "Daily Footfall(Visitors)",
    y = "Daily Net Sales (CAD)"
  )+
  theme_minimal()
  ggsave("C:/Users/HPEB840/Downloads/Data Analytics Mentorship Programme(RDAMP)/Task 3/Task3_Files/data/R_work/Q2_Scatter_Plots.png",plot = p,width = 12,height =8)
  
  # 5. Check Unusual Days (Outliers)
  outliers <- df_clean |> 
    group_by(StoreID,SourceYear) |> 
    mutate(Sales_ZScore = (NetSalesCAD - mean(NetSalesCAD)) / sd(NetSalesCAD)) |> 
    filter(abs(Sales_ZScore)> 2.5) |> 
    arrange(desc(Sales_ZScore)) |> 
    ungroup()
  print("--- Unusual Days (Outliers > 2.5 SD) ---")
  print(outliers |> select(StoreID,ObservationDate,Visitors,NetSalesCAD,Sales_ZScore))
