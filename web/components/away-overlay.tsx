"use client";

export function AwayOverlay() {
  return (
    <div className="away-overlay" role="status" aria-live="polite">
      <div className="away-content">
        <span className="away-emoji" role="img" aria-label="思考中">🤔</span>
        <p>点击任意键继续</p>
      </div>
    </div>
  );
}
