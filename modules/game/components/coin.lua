--- @class Coin: Component
--- @field amount integer
--- @overload fun(amount: integer)
local Coin = prism.Component:extend("Coin")

--- @param amount integer
function Coin:__new(amount)
   self.amount = amount
end

return Coin
