"use client";

export function AwayOverlay() {
  return (
    <div className="away-overlay" role="status" aria-live="polite">
      <div className="away-card">
        <span className="away-dot" aria-hidden="true" />
        <strong>已暂时离开</strong>
        <small>点击或按任意键继续</small>
      </div>
    </div>
  );
}
