/// injected source of the current time, so code never reads the global clock directly.
typedef Clock = DateTime Function();
