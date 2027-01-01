local LU=require("level_utils")
local SU=require("script_utils")
local V=require("lib.klua.vector")
local level={}
local west_door,west_exit=V.v(135,624),V.v(135,592)
local middle_door,middle_exit=V.v(417,362),V.v(417,326)
local barracks_door,barracks_exit=V.v(611,650),V.v(611,611)
local events={{1,27,barracks_door,barracks_exit,8,1,120,0.8,2,3,false,5},{2,2,west_door,west_exit,8,1,50,0.7,4,5,false,9},{2,25,west_door,west_exit,8,1,50,0.8,2,1,false,3},{2,39,middle_door,middle_exit,1,1,74,0.8,3,1,false,4},{3,0,128,673},{3,0,660,242},{3,17,middle_door,middle_exit,1,1,74,0.8,3,4,false,7},{3,25,128,673},{3,25,660,242},{4,0,318,261},{4,0,879,666},{4,20,318,261},{4,20,879,666},{4,40,318,261},{4,40,879,666},{5,12,barracks_door,barracks_exit,8,1,120,0.8,2,3,false,5},{5,17,barracks_door,barracks_exit,8,1,120,0.8,0,0,false,3},{7,33,west_door,west_exit,8,1,50,0.8,4,4,false,8},{8,0,128,673},{8,0,318,261},{8,0,660,242},{8,0,879,666},{8,30,128,673},{8,30,318,261},{8,30,660,242},{8,30,879,666},{8,50,128,673},{8,50,318,261},{8,50,660,242},{8,50,879,666},{9,0,west_door,west_exit,8,1,50,0.7,4,4,false,8},{9,0,middle_door,middle_exit,1,1,74,0.7,2,2,false,4},{9,0,barracks_door,barracks_exit,8,1,110,0.7,3,3,false,6},{9,50,west_door,west_exit,8,1,50,0.7,4,4,false,8},{9,50,middle_door,middle_exit,1,1,74,0.7,2,2,false,4},{9,50,barracks_door,barracks_exit,8,1,110,0.7,3,3,false,6},{11,0,660,242},{11,0,879,666},{11,20,660,242},{11,20,879,666},{11,45,west_door,west_exit,8,1,50,0.7,5,4,false,9},{11,45,middle_door,middle_exit,1,1,74,0.7,3,4,false,7},{12,0,128,673},{12,0,318,261},{12,0,660,242},{12,0,879,666},{12,30,128,673},{12,30,318,261},{12,30,660,242},{12,30,879,666},{13,0,west_door,west_exit,8,1,50,0.7,4,4,false,8},{13,0,middle_door,middle_exit,1,1,74,0.7,2,2,false,4},{13,0,barracks_door,barracks_exit,8,1,110,0.7,3,3,false,6},{13,25,barracks_door,barracks_exit,8,1,120,0.8,2,1,false,3},{13,30,barracks_door,barracks_exit,8,1,120,0.8,0,0,false,3},{13,70,west_door,west_exit,8,1,50,0.7,4,4,false,8},{13,70,middle_door,middle_exit,1,1,74,0.7,2,2,false,4},{15,8,barracks_door,barracks_exit,8,1,110,0.9,0,15,false,15},{15,13,middle_door,middle_exit,1,1,74,0.9,0,15,false,15},{15,15,128,673},{15,15,318,261},{15,15,barracks_door,barracks_exit,8,1,110,0.9,15,0,false,15},{15,15,660,242},{15,15,879,666},{15,18,west_door,west_exit,8,1,50,0.9,15,0,false,15},{15,20,middle_door,middle_exit,1,1,74,0.9,15,0,false,15},{15,25,west_door,west_exit,8,1,50,0.9,0,15,false,15},{15,45,128,673},{15,45,318,261},{15,45,660,242},{15,45,879,666},{15,75,128,673},{15,75,318,261},{15,75,660,242},{15,75,879,666}}
function level:init(store)
self.boss_defeated=false
self.awaiting_boss=store.level_mode==GAME_MODE_CAMPAIGN
end
function level:update(store)
SU.insert_sprite(store,"decal_kr4_hh_malagar",V.v(672,718))
if self.awaiting_boss then
local fight=SU.insert_sprite(store,"controller_kr4_hh_boss",V.v(0,0))
fight.stage,fight.boss,fight.path="036","alric",2
SU.insert_sprite(store,"controller_kr4_hh_ambush",V.v(0,0)).schedule=events
end
while not store.waves_finished or LU.has_alive_enemies(store) or self.awaiting_boss do
coroutine.yield()
end
end
return level
