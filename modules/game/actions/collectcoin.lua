local CollectCoinTarget = prism.Target():with(prism.components.Coin):range(1)

--- @class CollectCoin : Action
--- @overload fun(owner: Actor, coin: Actor)
local CollectCoin = prism.Action:extend "CollectCoin"
CollectCoin.targets = { CollectCoinTarget }

---@param level Level
---@param coin Actor
function CollectCoin:perform(level, coin)
   local coinComponent = coin:get(prism.components.Coin)
   local coinAmount = 0
   if coinComponent then coinAmount = coinComponent.amount end
   level:removeActor(coin)
   if self.owner:has(prism.components.PlayerController) then
      Game.coins = Game.coins + coinAmount
      Game.stats.coinsCollected = Game.stats.coinsCollected + coinAmount
   end
end

return CollectCoin
