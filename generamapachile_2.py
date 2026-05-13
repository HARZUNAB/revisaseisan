import matplotlib.pyplot as plt
#import cartopy.crs as ccrs
#import cartopy.feature as cfeature
import condacolab
import cartopy.crs as ccrs
import cartopy.feature as cfeature

# Crea una figura y un eje con la proyección adecuada
fig = plt.figure(figsize=(10, 10))
ax = fig.add_subplot(1, 1, 1, projection=ccrs.PlateCarree())
ax.set_extent([-76, -66, -56, -17], ccrs.PlateCarree())  # [long_min, long_max, lat_min, lat_max]

# Agrega las características del mapa
ax.add_feature(cfeature.BORDERS, linestyle=':')
ax.add_feature(cfeature.LAND, edgecolor='black')
ax.add_feature(cfeature.OCEAN)
ax.add_feature(cfeature.COASTLINE)

# Dibuja la cuadrícula (graticule)
gl = ax.gridlines(crs=ccrs.PlateCarree(), draw_labels=True,
                  linewidth=1, color='gray', alpha=0.5, linestyle='--')
gl.top_labels = False
gl.right_labels = False

plt.title("Mapa de Chile con Latitud y Longitud")
plt.show()
