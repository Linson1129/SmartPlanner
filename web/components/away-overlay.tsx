"use client";

export function AwayOverlay() {
  return (
    <div className="away-overlay" role="status" aria-live="polite">
      <div className="away-content">
        <img className="away-logo" src="/brand/sp-logo.svg" alt="SmartPlanner" />
        <p>点击任意键继续</p>
      </div>
    </div>
  );
}
