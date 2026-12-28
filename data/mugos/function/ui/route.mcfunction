execute unless entity @s[tag=mu_admin] run return 0
execute if score #armed mu matches 1 unless score @s mu_menu matches 176..177 run return run function mugos:ui/progress
execute if score @s mu_menu matches 1 run return run function mugos:admin
execute if score @s mu_menu matches 2 run return run function mugos:alive
execute if score @s mu_menu matches 3 run return run function mugos:stop
execute if score @s mu_menu matches 4 run return run function mugos:live
execute if score @s mu_menu matches 5 run return run function mugos:restore
execute if score @s mu_menu matches 6 run return run function mugos:teams
execute if score @s mu_menu matches 7 run return run function mugos:roster
execute if score @s mu_menu matches 8 run return run function mugos:lottery
execute if score @s mu_menu matches 9 run return run function mugos:time
execute if score @s mu_menu matches 10 run return run function mugos:map
execute if score @s mu_menu matches 11 run return run function mugos:rules
execute if score @s mu_menu matches 12 run return run function mugos:world
execute if score @s mu_menu matches 13 run return run function mugos:reset
execute if score @s mu_menu matches 14 run return run function mugos:confirm
execute if score @s mu_menu matches 15 run return run function mugos:ui/team {team:1}
execute if score @s mu_menu matches 16 run return run function mugos:ui/team {team:2}
execute if score @s mu_menu matches 17 run return run function mugos:ui/team {team:3}
execute if score @s mu_menu matches 18 run return run function mugos:ui/team {team:4}
execute if score @s mu_menu matches 19 run return run function mugos:ui/team {team:5}
execute if score @s mu_menu matches 20 run return run function mugos:ui/team {team:6}
execute if score @s mu_menu matches 21 run return run function mugos:ui/team {team:7}
execute if score @s mu_menu matches 22 run return run function mugos:ui/team {team:8}
execute if score @s mu_menu matches 23 run return run function mugos:ui/team {team:9}
execute if score @s mu_menu matches 24 run return run function mugos:ui/team {team:10}
execute if score @s mu_menu matches 25 run return run function mugos:ui/team {team:11}
execute if score @s mu_menu matches 26 run return run function mugos:ui/team {team:12}
execute if score @s mu_menu matches 27 run return run function mugos:ui/team {team:0}
execute if score @s mu_menu matches 28 run return run function mugos:ui/team {team:-1}
execute if score @s mu_menu matches 29 run return run function mugos:ui/team {team:-2}
execute if score @s mu_menu matches 30 run return run function mugos:ui/begin
execute if score @s mu_menu matches 138 run return run function mugos:ui/on
execute if score @s mu_menu matches 139 run return run function mugos:ui/off
execute if score @s mu_menu matches 140 run return run function mugos:ui/shrink
execute if score @s mu_menu matches 141 run return run function mugos:end
execute if score @s mu_menu matches 142 run return run function mugos:draw
execute if score @s mu_menu matches 143 run return run function mugos:edit_width
execute if score @s mu_menu matches 144 run return run function mugos:edit_final
execute if score @s mu_menu matches 145 run return run function mugos:edit_x
execute if score @s mu_menu matches 146 run return run function mugos:edit_z
execute if score @s mu_menu matches 147 run return run function mugos:edit_gap
execute if score @s mu_menu matches 148 run return run function mugos:edit_buffer
execute if score @s mu_menu matches 149 run return run function mugos:ui/here
execute if score @s mu_menu matches 150 run return run function mugos:edit_difficulty
execute if score @s mu_menu matches 152 run return run function mugos:toggle_nether
execute if score @s mu_menu matches 153 run return run function mugos:toggle_locator
execute if score @s mu_menu matches 154 run return run function mugos:toggle_hud
execute if score @s mu_menu matches 155 run return run function mugos:toggle_death
execute if score @s mu_menu matches 156 run return run function mugos:toggle_adv
execute if score @s mu_menu matches 157 run return run function mugos:edit_teams
execute if score @s mu_menu matches 158 run return run function mugos:edit_players
execute if score @s mu_menu matches 159 run return run function mugos:all
execute if score @s mu_menu matches 160 run return run function mugos:none
execute if score @s mu_menu matches 161 run return run function mugos:edit_pvp
execute if score @s mu_menu matches 162 run return run function mugos:edit_delay
execute if score @s mu_menu matches 163 run return run function mugos:edit_duration
execute if score @s mu_menu matches 164 run return run function mugos:edit_shield
execute if score @s mu_menu matches 165 run return run function mugos:toggle_weather
execute if score @s mu_menu matches 166 run return run function mugos:toggle_cycle
execute if score @s mu_menu matches 167 run return run function mugos:toggle_phantom
execute if score @s mu_menu matches 168 run return run function mugos:toggle_mob
execute if score @s mu_menu matches 169 run return run function mugos:toggle_grief
execute if score @s mu_menu matches 170 run return run function mugos:toggle_debug
execute if score @s mu_menu matches 171 run return run function mugos:toggle_spectate
execute if score @s mu_menu matches 240 run return run function mugos:ui/ask {title:"PvP’yi aç",text:"Oyuncular hemen birbirine hasar verebilir. Planlanan dakika beklenmez.",yes:"PvP’yi aç",go:138}
execute if score @s mu_menu matches 241 run return run function mugos:ui/ask {title:"PvP’yi kapat",text:"Oyuncular birbirine hasar veremez. PvP dakikası henüz gelmediyse o dakikada yeniden açılır.",yes:"PvP’yi kapat",go:139}
execute if score @s mu_menu matches 242 run return run function mugos:ui/ask {title:"Daralmayı başlat",text:"Sınır hemen küçülmeye başlar. Bu işlem geri alınamaz.",yes:"Daralmayı başlat",go:140}
execute if score @s mu_menu matches 243 run return run function mugos:ui/staff
execute if score @s mu_menu matches 244 run return run function mugos:ui/staff_set {op:"add"}
execute if score @s mu_menu matches 246 run return run function mugos:ui/staff_set {op:"remove"}
execute if score @s mu_menu matches 245 run return run function mugos:config/toggle_feedback
execute if score @s mu_menu matches 100001.. run return run function mugos:ui/staff_pick
execute if score #active mu matches 1 run return 0
execute if score @s mu_menu matches 172 run return run function mugos:ui/lobby_confirm
execute if score @s mu_menu matches 173 run return run function mugos:ui/prepare
execute if score @s mu_menu matches 174 run return run function mugos:ui/progress
execute if score @s mu_menu matches 175 run return run function mugos:setup
execute if score @s mu_menu matches 176 run return run function mugos:ui/cancel_gen
execute if score @s mu_menu matches 177 run return run function mugos:ui/disarm
execute if score @s mu_menu matches 178 run return run function mugos:gen/request
execute if score @s mu_menu matches 179 run return run function mugos:names/list with storage mugos:ui view
execute if score @s mu_menu matches 180..191 run return run function mugos:names/open
execute if score @s mu_menu matches 276 run return run function mugos:lobby/mode
execute if score @s mu_menu matches 192..194 run return run function mugos:names/edit
execute if score @s mu_menu matches 277..292 run return run function mugos:names/edit
execute if score @s mu_menu matches 300 run return run function mugos:config/toggle_auto
execute if score @s mu_menu matches 201 run return run function mugos:edit_limit
execute if score @s mu_menu matches 202 run return run function mugos:edit_meetup
execute if score @s mu_menu matches 203 run return run function mugos:edit_grace
execute if score @s mu_menu matches 204 run return run function mugos:edit_mid
execute if score @s mu_menu matches 205 run return run function mugos:edit_late
execute if score @s mu_menu matches 206 run return run function mugos:config/toggle_center
execute if score @s mu_menu matches 210 run return run function mugos:settings
execute if score @s mu_menu matches 211 run return run function mugos:bans
execute if score @s mu_menu matches 221 run return run function mugos:config/toggle_ban {key:"banApple"}
execute if score @s mu_menu matches 222 run return run function mugos:config/toggle_ban {key:"banTotem"}
execute if score @s mu_menu matches 223 run return run function mugos:config/toggle_ban {key:"banPotion"}
execute if score @s mu_menu matches 224 run return run function mugos:config/toggle_ban {key:"banStew"}
execute if score @s mu_menu matches 225 run return run function mugos:config/toggle_ban {key:"banTrade"}
execute if score @s mu_menu matches 226 run return run function mugos:config/toggle_ban {key:"banMace"}
execute if score @s mu_menu matches 230 run return run function mugos:ui/default
execute if score @s mu_menu matches 310 run return run function mugos:ui/penalties
execute if score @s mu_menu matches 311 run return run function mugos:ui/penalty_open {key:18}
execute if score @s mu_menu matches 312 run return run function mugos:ui/penalty_open {key:19}
execute if score @s mu_menu matches 313 run return run function mugos:ui/penalty_open {key:20}
execute if score @s mu_menu matches 314 run return run function mugos:ui/penalty_open {key:21}
execute if score @s mu_menu matches 315 run return run function mugos:ui/penalty_open {key:22}
execute if score @s mu_menu matches 316 run return run function mugos:ui/penalty_open {key:23}
execute if score @s mu_menu matches 317 run return run function mugos:ui/penalty_open {key:24}
