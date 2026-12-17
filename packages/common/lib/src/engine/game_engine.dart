//reference: https://developer.android.com/games/sdk/game-controller/controller-input
enum PlayerInputKey {
  dpad,
  buttonA,
  buttonB,
  buttonX,
  buttonY,
  leftBumper,
  rightBumper,
  start,
  select,
}

enum PlayerInputAxis {
  leftAnalogX,
  leftAnalogY,
  rightAnalogX,
  rightAnalogY,
  leftTrigger,
  rightTrigger,
}

class PlayerInputs {
  final keyInputs = <PlayerInputKey, bool>{};
  final axisInputs = <PlayerInputAxis, double>{};
}
