local Log = prism.components.Log

local CollectXPTarget = prism.Target():with(prism.components.XP):range(1)

--- @class CollectXP : Action
--- @overload fun(owner: Actor, xp: Actor)
local CollectXP = prism.Action:extend "CollectXP"
CollectXP.targets = { CollectXPTarget }

---@param level Level
---@param xp Actor
function CollectXP:perform(level, xp)
   local xpComponent = xp:get(prism.components.XP)
   local xpAmount = 0
   if xpComponent then xpAmount = xpComponent.amount end
   level:removeActor(xp)
   if self.owner:has(prism.components.PlayerController) then
      Game.xp = Game.xp + xpAmount
      Game.stats.xpCollected = Game.stats.xpCollected + xpAmount
      if Game.xp >= Game.levelThreshold then
         Game.xp = Game.xp - Game.levelThreshold
         Game.level = Game.level + 1
         Game.skillPoints = Game.skillPoints + 1
         Game:setLevelThreshold(Game.level)
         Log.addMessage(self.owner, "Level Up! You gained a skill point.")
      end
   end
end

return CollectXP
