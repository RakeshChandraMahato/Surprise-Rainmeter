local tick,blink,reaction,nextBlink,last,x,y,offset=0,0,0,100,'',0,0,0
function Initialize()
 math.randomseed(os.time())
 cursor=SKIN:GetMeasure('Pointer')
 nextBlink=math.random(55,160)
end
-- Rainmeter delivers LeftMouseUpAction for clicks and consumes drag releases.
function React()
 reaction=23
 blink=0
 nextBlink=tick+math.random(95,185)
end
local function set(m,k,v) SKIN:Bang('!SetOption',m,k,tostring(v)) end
function Update()
 tick=tick+1
 local n=cursor:GetValue()
 local dx=n%2097152-1048576-tonumber(SKIN:GetVariable('CURRENTCONFIGX'))-132
 local dy=math.floor(n/2097152)-1048576-tonumber(SKIN:GetVariable('CURRENTCONFIGY'))-124
 local r=math.sqrt(dx*dx+dy*dy+4600)
 x=x+0.32*(6*dx/r-x)
 y=y+0.32*(4*dy/r-y)
 local key='g'..math.floor(x+6.5)..'_'..math.floor(y+4.5)
 local hop=0
 if reaction>0 then
   local t=23-reaction
   hop=math.floor(0.5+((t<3 and 2*t) or (t<14 and -12*math.sin((t-3)*math.pi/11)) or (t<19 and 3*math.sin((t-14)*math.pi/5)) or 0))
   if t<4 then key='blink'..(t+1) elseif t<9 then key='blink4' elseif t<12 then key='blink'..(12-t) end
   if t==0 then SKIN:Bang('!ShowMeter','Spark') end
   if t==19 then SKIN:Bang('!HideMeter','Spark') end
   reaction=reaction-1
 elseif tick>=nextBlink then
   blink=blink+1
   key='blink'..math.min(blink,9-blink)
   if blink==8 then blink=0 nextBlink=tick+math.random(94,215) end
 end
 if offset~=hop then
   set('Sticker','Y',hop)
   set('Eyes','Y',96+hop)
   offset=hop
 end
 if key~=last then
   set('Eyes','ImageName',SKIN:GetVariable('@')..'HD\\'..key..'.png')
   last=key
 end
 return tick
end


