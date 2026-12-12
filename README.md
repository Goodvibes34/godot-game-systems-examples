# The Build Night · Godot game systems

## When can a player dash again?

A dash at physics tick 0 starts a three-tick cooldown. Can the player dash at tick 3, even if they kept tapping the button? Yes. Only a successful dash changes the deadline.

| Request tick | 0 | 0 again | 1 | 2 | 3 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Accepted | yes | no | no | no | yes | no | yes |

### Run the check

Use Godot 4.4.1 stable (standard Linux x86_64 build tested). With the executable on your PATH as `godot`, run these commands in a fresh directory.

```sh
git clone https://github.com/Goodvibes34/godot-game-systems-examples.git
cd godot-game-systems-examples
godot --headless --path .
```

Look for this line and exit status 0.

```text
PASS dash cooldown: 7 requests, accepted at ticks 0, 3, 6
```

The scene runs once. A mismatch prints the zero-based request index and tick, then exits with status 1. To test the check, change `tick < ready_at` to `tick <= ready_at` in [main.gd](main.gd). The first request should fail.

### Use it in a player controller

Keep one Dash instance per player. Pass a nonnegative, increasing physics tick counter to `try_dash` on input. Multiple requests in one tick use the same counter value. Apply movement only on success. The example tests the timing rule independently of input devices, collision handling and rendering.

## Check a Godot main scene path before opening the editor

Standalone Python 3 fixture for a Godot project setting. Run

```python
from configparser import ConfigParser
c=ConfigParser()
c.read_string('[application]\nrun/main_scene="res://Main.tscn"')
print(c["application"]["run/main_scene"].strip(chr(34))[6:])
```

Expected output is `Main.tscn`. Compare that relative path with the checkout. This checks a simple path fixture only. No engine execution required. AI-assisted example.

In [this checkout](https://github.com/Goodvibes34/godot-game-systems-examples), [project.godot](project.godot) points to [main.tscn](main.tscn) with a lowercase `m`. On a case-sensitive filesystem, the fixture’s `Main.tscn` would miss that file.

### Source and support

Original AI-assisted GDScript and scene for this example. No plugins, external assets or engine binaries included. The project files use the [MIT license](LICENSE). Godot is distributed separately.

Report issues with the engine version, platform, command and observed output.

[The Build Night](https://usefulgoodsco.com/) · thebuildnight@usefulgoodsco.com
