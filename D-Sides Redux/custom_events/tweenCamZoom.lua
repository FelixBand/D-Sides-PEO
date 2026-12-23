valueOne = {}

function onEvent(n,v1,v2)
    if n == 'tweenCamZoom' then
        valueOne = stringSplit(v1, ',')

        startTween('camz', 'game', {defaultCamZoom = valueOne[1] * (getPropertyFromClass("states.PlayState", "isPixelStage") and 0.25 or 1)}, valueOne[2], {ease = v2})
    end
end