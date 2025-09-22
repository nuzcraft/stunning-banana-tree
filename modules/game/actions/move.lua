local MoveTarget = prism.Target():isPrototype(prism.Vector2):range(1)

---@class Move : Action
---@field name string
---@field targets Target[]
---@field previousPosition Vector2
local Move = prism.Action:extend("Move")
Move.name = "move"
Move.targets = { MoveTarget }

Move.requiredComponents = {
   prism.components.Controller,
   prism.components.Mover,
}

--- @param level Level
--- @param destination Vector2
function Move:canPerform(level, destination)
   local mover = self.owner:expect(prism.components.Mover)
   return level:getCellPassableByActor(destination.x, destination.y, self.owner, mover.mask)
      and level:inBounds(destination:decompose())
end

--- @param level Level
--- @param destination Vector2
function Move:perform(level, destination)
   local collectXPTarget = level:query(prism.components.XP):at(destination:decompose()):first()
   local collectXP = prism.actions.CollectXP(self.owner, collectXPTarget)
   if level:canPerform(collectXP) and self.owner:has(prism.components.XPCollector) then level:perform(collectXP) end
   local collectCoinTarget = level:query(prism.components.Coin):at(destination:decompose()):first()
   local collectCoin = prism.actions.CollectCoin(self.owner, collectCoinTarget)
   if level:canPerform(collectCoin) and self.owner:has(prism.components.CoinCollector) then
      level:perform(collectCoin)
   end

   level:moveActor(self.owner, destination)
end

return Move
