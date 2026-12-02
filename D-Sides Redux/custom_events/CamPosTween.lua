valueOne = {}
valueTwo = {}

function onEvent(n,v1,v2)
    if n == 'CamPosTween' then
        valueOne = stringSplit(v1, ',')
        valueTwo = stringSplit(v2, ',')

        setProperty('isCameraOnForcedPos', true)

        doTweenX('camFollowX', 'camFollow', valueOne[1], valueTwo[1], valueTwo[2])
        doTweenY('camFollowY', 'camFollow', valueOne[2], valueTwo[1], valueTwo[2])
    end
end