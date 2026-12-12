extends Node

# A dash consumes three ticks. Rejected input never resets the clock.
class Dash:
    var ready_at := 0

    func try_dash(tick: int) -> bool:
        if tick < ready_at:
            return false
        ready_at = tick + 3
        return true


func _ready() -> void:
    var dash := Dash.new()
    var expected := [true, false, false, false, true, false, true]
    var ticks := [0, 0, 1, 2, 3, 5, 6]
    for i in ticks.size():
        var accepted := dash.try_dash(ticks[i])
        if accepted != expected[i]:
            printerr("FAIL request %d at tick %d" % [i, ticks[i]])
            get_tree().quit(1)
            return
    print("PASS dash cooldown: 7 requests, accepted at ticks 0, 3, 6")
    get_tree().quit(0)
