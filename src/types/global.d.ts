interface DebugLogEntry {
  method: string;
  url: string;
  status?: number;
  duration?: number;
  params?: Record<string, unknown>;
}

interface Window {
  addDebugLog?: (entry: DebugLogEntry) => void;
}
