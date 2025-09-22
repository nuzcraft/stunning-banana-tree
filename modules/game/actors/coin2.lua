prism.registerActor("Coin2", function()
   return prism.Actor.fromComponents {
      prism.components.Name("Coin"),
      prism.components.Position(),
      prism.components.Drawable({
         char = "coin_stack",
         color = YELLOW,
         background = prism.Color4.TRANSPARENT,
         layer = 1,
      }),
      prism.components.Item(),
      prism.components.Coin(2),
   }
end)
