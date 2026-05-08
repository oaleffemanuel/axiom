/// Distraction guard state during a session.
enum GuardStatus {
  off, // guard not active (session not running)
  active, // guard active, user is focused
  warning, // user left the app (detected via lifecycle)
}
