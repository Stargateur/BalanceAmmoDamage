for name, technology in pairs(data.raw.technology) do
  if technology.effects then
    for i, effect in ipairs(technology.effects) do
      if effect.type == "turret-attack" then
        local turret_effect = table.remove(technology.effects, i)
        for _, effect in ipairs(technology.effects) do
          if effect.type == "ammo-damage" then
            effect.modifier = (1 + effect.modifier) * (1 + turret_effect.modifier) - 1
          end
        end
        break
      end
    end
  end
end
