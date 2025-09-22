prism.registerActor("Coin", function()
   return prism.Actor.fromComponents {
      prism.components.Name("Coin"),
      prism.components.Position(),
      prism.components.Drawable({
         char = "coin",
         color = YELLOW,
         background = prism.Color4.TRANSPARENT,
         layer = 1,
      }),
      prism.components.Item(),
      prism.components.Coin(1),
   }
end)
