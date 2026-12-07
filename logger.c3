module logger;
import std::io::file;

struct CancerLogger(Logger) {
  OutStream out;
  OutStream err;
}

fn void CancerLogger.log(&self, LogPriority priority, LogCategory category, LogTag tag, String file, String function, int line, String fmt, any[] args) @dynamic {
  String prefix;
  switch(priority) {
    case VERBOSE:
      prefix = "🔍 \x1b[90m[VERBOSE]\x1b[0m ";

    case DEBUG:
      prefix = "🐛 \x1b[35m[DEBUG]\x1b[0m ";

    case INFO:
      prefix = "ℹ️ \x1b[36m[INFO]\x1b[0m ";

    case WARN:
      prefix = "⚠️ \x1b[33m[WARNING]\x1b[0m ";

    case ERROR:
      prefix = "🚨 \x1b[31m[ERROR]\x1b[0m ";

    case CRITICAL:
      prefix = "💀 \x1b[1;31m[CRITICAL]\x1b[0m ";
    default:
      return;
  }

  switch(priority) {
    case VERBOSE:
    case DEBUG:
    case INFO:
    case WARN:
      if(self.out == null) return;
      $if log::LOG_FULL_PATH || log::FULL_LOG:
        (void)io::fprintf(self.out, "%s:%d: ", file, line);
      $endif
      (void)io::fprintf(self.out, "%s: ", prefix);
      (void)io::fprintfn(self.out, fmt, ...args);

    case ERROR:
    case CRITICAL:
      if(self.err == null) return;
      $if log::LOG_FULL_PATH || log::FULL_LOG:
        (void)io::fprintf(self.err, "%s:%d: ", file, line);
      $endif
      (void)io::fprintf(self.err, "%s: ", prefix);
      (void)io::fprintfn(self.err, fmt, ...args);
    default:
      return;
  }
}
