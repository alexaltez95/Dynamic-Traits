-- Hook para modificar tooltips de ítems
local function addCustomTooltip(item, y, xOff, yOff, alpha)
    if item:getType() == "PillsBeta" then
        -- Personalizar el tooltip
        local tooltipText = "Testeo.\n" ..
                            "Testeo2.";
        
        -- Dibujar el tooltip
        local font = UIFont.Medium
        local tooltipWidth = 200
        local tooltipHeight = getTextManager():MeasureStringY(font, tooltipText) + 10
        local tooltipX = xOff + 50
        local tooltipY = yOff - tooltipHeight - 10

        -- Fondo del tooltip
        local r, g, b, a = 0, 0, 0, 0.8 * alpha -- Transparente con opacidad ajustada
        local padding = 5
        drawRect(tooltipX - padding, tooltipY - padding, tooltipWidth + (padding * 2), tooltipHeight + (padding * 2), r, g, b, a)

        -- Texto del tooltip
        local textR, textG, textB = 1, 1, 1 -- Blanco
        drawTextWrapped(tooltipText, tooltipX, tooltipY, tooltipWidth, font, textR, textG, textB, alpha)
    end
end

-- Hook al evento drawItemDetails
local originalDrawItemDetails = ISInventoryPage.drawItemDetails
function ISInventoryPage:drawItemDetails(item, y, xOff, yOff, red)
    originalDrawItemDetails(self, item, y, xOff, yOff, red) -- Llamar al original
    addCustomTooltip(item, y, xOff, yOff, self.fadeAlpha) -- Agregar nuestro tooltip
end
