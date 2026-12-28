scoreboard players add #retry mu 1
tellraw @a[tag=mu_admin] [{text:"Yeterli güvenli nokta bulunamadı. Farklı noktalarla yeniden deneniyor: ",color:"yellow"},{score:{name:"#retry",objective:"mu"}},{text:" / 2"}]
function mugos:gen/request
