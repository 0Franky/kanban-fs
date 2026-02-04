import { useState } from "react";

// ─── Color System ───
const C = {
  bg: "#0f1117",
  surface: "#181b23",
  surface2: "#1f2330",
  surface3: "#262a36",
  border: "#2a2e3a",
  borderLight: "#353a48",
  text: "#e4e6ed",
  textMuted: "#8b8fa3",
  textDim: "#5c6070",
  accent: "#6c8cff",
  accentDim: "#4a65c7",
  green: "#3dd68c",
  greenDim: "#1a3d2e",
  red: "#ff5f6d",
  redDim: "#3d1a1e",
  orange: "#ffb347",
  orangeDim: "#3d2e1a",
  purple: "#b57cff",
  yellow: "#ffe066",
  cyan: "#5ce0d8",
};

const problemColors = ["#6c8cff", "#b57cff", "#ff5f6d", "#ffb347", "#3dd68c", "#5ce0d8", "#ff85b3", "#ffe066"];

// ─── Icons (inline SVG) ───
const Icon = ({ type, size = 16, color = C.textMuted }) => {
  const s = { width: size, height: size, display: "inline-block", flexShrink: 0 };
  const icons = {
    lightbulb: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><path d="M9 21h6M12 3a6 6 0 0 0-3 11.2V17h6v-2.8A6 6 0 0 0 12 3z"/></svg>,
    tree: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><path d="M12 3v18M8 7l4-4 4 4M5 12h14M8 17h8"/></svg>,
    kanban: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><rect x="3" y="3" width="5" height="18" rx="1"/><rect x="10" y="3" width="5" height="12" rx="1"/><rect x="17" y="3" width="5" height="15" rx="1"/></svg>,
    timeline: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><path d="M3 12h18M8 6v12M16 6v12"/></svg>,
    chart: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><path d="M18 20V10M12 20V4M6 20v-6"/></svg>,
    settings: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><circle cx="12" cy="12" r="3"/><path d="M12 1v4M12 19v4M4.22 4.22l2.83 2.83M16.95 16.95l2.83 2.83M1 12h4M19 12h4M4.22 19.78l2.83-2.83M16.95 7.05l2.83-2.83"/></svg>,
    plus: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><path d="M12 5v14M5 12h14"/></svg>,
    close: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><path d="M18 6L6 18M6 6l12 12"/></svg>,
    check: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2.5"><path d="M5 13l4 4L19 7"/></svg>,
    folder: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"/></svg>,
    terminal: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><polyline points="4 17 10 11 4 5"/><line x1="12" y1="19" x2="20" y2="19"/></svg>,
    filter: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><polygon points="22 3 2 3 10 12.46 10 19 14 21 14 12.46 22 3"/></svg>,
    grid: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/></svg>,
    list: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/><line x1="8" y1="18" x2="21" y2="18"/><line x1="3" y1="6" x2="3.01" y2="6"/><line x1="3" y1="12" x2="3.01" y2="12"/><line x1="3" y1="18" x2="3.01" y2="18"/></svg>,
    robot: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><rect x="3" y="8" width="18" height="12" rx="2"/><path d="M12 2v6M7 13h0M17 13h0M9 17h6"/></svg>,
    play: <svg style={s} viewBox="0 0 24 24" fill={color} stroke="none"><polygon points="5 3 19 12 5 21 5 3"/></svg>,
    doc: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>,
    chevDown: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><polyline points="6 9 12 15 18 9"/></svg>,
    chevRight: <svg style={s} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2"><polyline points="9 18 15 12 9 6"/></svg>,
    spinner: <svg style={{...s, animation: "spin 1s linear infinite"}} viewBox="0 0 24 24" fill="none" stroke={color} strokeWidth="2.5"><path d="M12 2a10 10 0 0 1 10 10" strokeLinecap="round"/></svg>,
  };
  return icons[type] || null;
};

// ─── Shared Styles ───
const pill = (bg, color) => ({
  display: "inline-flex", alignItems: "center", gap: 4,
  padding: "2px 8px", borderRadius: 10, fontSize: 11, fontWeight: 500,
  background: bg, color, whiteSpace: "nowrap",
});

const btn = (variant = "default") => {
  const base = {
    display: "inline-flex", alignItems: "center", gap: 6,
    padding: "7px 14px", borderRadius: 8, fontSize: 13, fontWeight: 500,
    cursor: "pointer", border: "none", transition: "all .15s",
    fontFamily: "inherit",
  };
  if (variant === "primary") return { ...base, background: C.accent, color: "#fff" };
  if (variant === "ghost") return { ...base, background: "transparent", color: C.textMuted, padding: "7px 10px" };
  if (variant === "danger") return { ...base, background: C.redDim, color: C.red };
  return { ...base, background: C.surface3, color: C.text };
};

// ─── Mock Data ───
const problems = [
  { id: "P001", title: "Implementare autenticazione OAuth2", color: problemColors[0], status: "executing", round: "3/3", issues: 3, tasks: 5, repos: ["auth-service", "shared-lib"] },
  { id: "P002", title: "Migrare database a PostgreSQL 16", color: problemColors[1], status: "spec-refinement", round: "2/5", issues: 2, tasks: 0, repos: ["db-service"] },
  { id: "P003", title: "Implementare sistema di caching Redis", color: problemColors[2], status: "draft", round: "-", issues: 0, tasks: 0, repos: ["api-gateway"] },
  { id: "P004", title: "Refactor payment processing pipeline", color: problemColors[3], status: "done", round: "3/3", issues: 4, tasks: 8, repos: ["payment-svc", "billing-api"] },
];

const kanbanColumns = [
  { id: "backlog", name: "Backlog", type: "fixed", cards: [
    { id: "P002", type: "problem", title: "Migrare database PostgreSQL 16", color: problemColors[1], progress: "0/4", dots: "○○○○" },
  ]},
  { id: "progress", name: "In Progress", type: "fixed", cards: [
    { id: "T003", problemId: "P001", title: "Implementare GoogleAuthProvider", color: problemColors[0], repos: ["auth-service"], actions: { done: 1, running: 1, total: 4 }, priority: "high" },
    { id: "T006", problemId: "P001", title: "Creare OAuthConfig model", color: problemColors[0], repos: ["shared-lib"], actions: { done: 2, running: 1, total: 3 }, priority: "medium" },
  ]},
  { id: "ai-review", name: "AI Review", type: "default", cards: [
    { id: "T001", problemId: "P001", title: "Setup OAuth provider config", color: problemColors[0], repos: ["auth-service", "shared-lib"], actions: { done: 2, running: 0, total: 2 }, priority: "high" },
  ]},
  { id: "validation", name: "Validation", type: "default", cards: [] },
  { id: "waiting", name: "Waiting", type: "special", cards: [] },
  { id: "problem-verification", name: "Problem Verification", type: "special", cards: [] },
  { id: "human-review", name: "Human Review", type: "fixed", cards: [
    { id: "T002", problemId: "P001", title: "Scrivere test OAuth flow", color: problemColors[0], repos: ["auth-service"], actions: { done: 3, running: 0, total: 3 }, priority: "medium" },
  ]},
  { id: "done", name: "Done", type: "fixed", cards: [] },
];

const settingsTabs = ["General", "Kanban Columns", "Repositories", "Agents", "Execution", "Indexing", "Workflow", "About"];

// ─── Components ───

const StepIndicator = ({ steps, current }) => (
  <div style={{ display: "flex", alignItems: "center", gap: 0, padding: "16px 24px" }}>
    {steps.map((step, i) => (
      <div key={i} style={{ display: "flex", alignItems: "center" }}>
        <div style={{ display: "flex", flexDirection: "column", alignItems: "center", gap: 4 }}>
          <div style={{
            width: 28, height: 28, borderRadius: "50%", display: "flex", alignItems: "center", justifyContent: "center",
            background: i < current ? C.green : i === current ? C.accent : C.surface3,
            color: i <= current ? "#fff" : C.textDim, fontSize: 12, fontWeight: 600,
            border: i === current ? `2px solid ${C.accent}` : "2px solid transparent",
          }}>
            {i < current ? <Icon type="check" size={14} color="#fff" /> : i + 1}
          </div>
          <span style={{ fontSize: 10, color: i <= current ? C.text : C.textDim, whiteSpace: "nowrap" }}>{step}</span>
        </div>
        {i < steps.length - 1 && (
          <div style={{ width: 40, height: 2, background: i < current ? C.green : C.surface3, margin: "0 4px", marginBottom: 16 }} />
        )}
      </div>
    ))}
  </div>
);

const TaskCard = ({ card, onClick }) => {
  const isProblem = card.type === "problem";
  return (
    <div onClick={onClick} style={{
      background: C.surface2, borderRadius: 10, padding: 12, cursor: "pointer",
      borderLeft: `3px solid ${card.color}`, transition: "all .15s",
      marginBottom: 8,
    }}>
      <div style={{ display: "flex", justifyContent: "space-between", marginBottom: 4 }}>
        <span style={{ fontSize: 11, color: card.color, fontWeight: 600 }}>{card.problemId || card.id}</span>
        <span style={{ fontSize: 11, color: C.textDim }}>{card.id}</span>
      </div>
      <div style={{ fontSize: 13, color: C.text, fontWeight: 500, marginBottom: 8, lineHeight: 1.35 }}>{card.title}</div>
      
      {isProblem && (
        <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
          <span style={{ fontSize: 12, color: C.textDim, letterSpacing: 2 }}>{card.dots}</span>
          <span style={{ fontSize: 11, color: C.textMuted }}>{card.progress} tasks</span>
        </div>
      )}
      
      {!isProblem && (
        <>
          <div style={{ display: "flex", gap: 4, flexWrap: "wrap", marginBottom: 6 }}>
            {card.repos?.map(r => (
              <span key={r} style={pill(C.surface3, C.textMuted)}>
                <Icon type="folder" size={10} color={C.textMuted} /> {r}
              </span>
            ))}
          </div>
          <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center" }}>
            <div style={{ display: "flex", gap: 2 }}>
              {Array.from({ length: card.actions?.total || 0 }, (_, i) => (
                <div key={i} style={{
                  width: 14, height: 14, borderRadius: "50%", display: "flex", alignItems: "center", justifyContent: "center",
                  background: i < card.actions.done ? C.greenDim : i < card.actions.done + card.actions.running ? C.surface3 : C.surface3,
                  border: `1.5px solid ${i < card.actions.done ? C.green : i < card.actions.done + card.actions.running ? C.orange : C.borderLight}`,
                }}>
                  {i < card.actions.done && <Icon type="check" size={8} color={C.green} />}
                  {i >= card.actions.done && i < card.actions.done + card.actions.running && <Icon type="spinner" size={8} color={C.orange} />}
                </div>
              ))}
            </div>
            <span style={{ fontSize: 11, color: C.textMuted }}>{card.actions?.done}/{card.actions?.total}</span>
          </div>
          {card.priority && (
            <div style={{ marginTop: 6 }}>
              <span style={pill(
                card.priority === "high" ? C.redDim : card.priority === "medium" ? C.orangeDim : C.surface3,
                card.priority === "high" ? C.red : card.priority === "medium" ? C.orange : C.textMuted,
              )}>
                {card.priority === "high" ? "🔴" : card.priority === "medium" ? "🟡" : "⚪"} {card.priority}
              </span>
            </div>
          )}
        </>
      )}
    </div>
  );
};

const KanbanColumn = ({ col, onCardClick }) => {
  const typeColors = { fixed: C.accent, default: C.purple, special: C.cyan };
  const typeBadge = { fixed: "🔒", default: "⚙️", special: "🔄" };
  return (
    <div style={{
      minWidth: 260, maxWidth: 260, background: C.surface, borderRadius: 12, display: "flex", flexDirection: "column",
      border: `1px solid ${C.border}`, overflow: "hidden", maxHeight: "100%",
    }}>
      <div style={{
        padding: "12px 14px", borderBottom: `1px solid ${C.border}`,
        display: "flex", justifyContent: "space-between", alignItems: "center",
      }}>
        <div style={{ display: "flex", alignItems: "center", gap: 6 }}>
          <span style={{ fontSize: 10 }}>{typeBadge[col.type]}</span>
          <span style={{ fontSize: 13, fontWeight: 600, color: C.text }}>{col.name}</span>
          <span style={{
            background: C.surface3, color: C.textDim, fontSize: 11, fontWeight: 600,
            padding: "1px 7px", borderRadius: 8,
          }}>{col.cards.length}</span>
        </div>
        <div style={{ cursor: "pointer", opacity: 0.5 }}><Icon type="settings" size={14} /></div>
      </div>
      <div style={{ padding: 8, flex: 1, overflowY: "auto" }}>
        {col.cards.map(card => <TaskCard key={card.id} card={card} onClick={() => onCardClick(card)} />)}
        {col.cards.length === 0 && (
          <div style={{ padding: 20, textAlign: "center", color: C.textDim, fontSize: 12 }}>No tasks</div>
        )}
      </div>
    </div>
  );
};

// ─── Problem Modal ───
const ProblemModal = ({ problem, onClose }) => {
  const [activeStep, setActiveStep] = useState(
    problem.status === "draft" ? 0 : problem.status === "spec-refinement" ? 2 : problem.status === "executing" ? 4 : 4
  );
  const steps = ["Create", "Validate", "Spec Refinement", "Review Specs", "Execute"];
  
  return (
    <div style={{
      position: "fixed", inset: 0, background: "rgba(0,0,0,0.7)", display: "flex", alignItems: "center", justifyContent: "center",
      zIndex: 1000, backdropFilter: "blur(4px)",
    }} onClick={onClose}>
      <div style={{
        background: C.surface, borderRadius: 16, width: "85%", maxWidth: 900, maxHeight: "85vh",
        border: `1px solid ${C.border}`, overflow: "hidden", display: "flex", flexDirection: "column",
      }} onClick={e => e.stopPropagation()}>
        {/* Header */}
        <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", padding: "16px 24px", borderBottom: `1px solid ${C.border}` }}>
          <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
            <div style={{ width: 12, height: 12, borderRadius: 3, background: problem.color }} />
            <span style={{ fontSize: 15, fontWeight: 600, color: C.text }}>{problem.id} — {problem.title}</span>
          </div>
          <div onClick={onClose} style={{ cursor: "pointer" }}><Icon type="close" size={18} color={C.textMuted} /></div>
        </div>

        {/* Step Indicator */}
        <StepIndicator steps={steps} current={activeStep} />

        {/* Content per step */}
        <div style={{ flex: 1, overflow: "auto", padding: "0 24px 24px" }}>
          {activeStep === 0 && (
            <div>
              <label style={{ fontSize: 12, color: C.textMuted, display: "block", marginBottom: 6 }}>Problem Description</label>
              <textarea style={{
                width: "100%", minHeight: 120, background: C.surface2, border: `1px solid ${C.border}`,
                borderRadius: 8, color: C.text, padding: 12, fontSize: 13, fontFamily: "inherit", resize: "vertical",
              }} defaultValue="Implementare autenticazione OAuth2 con supporto Google e GitHub provider, token refresh automatico e UI di login/logout." />
              
              <label style={{ fontSize: 12, color: C.textMuted, display: "block", marginBottom: 6, marginTop: 16 }}>Repositories</label>
              <div style={{ display: "flex", gap: 6 }}>
                {["auth-service", "shared-lib"].map(r => (
                  <span key={r} style={pill(C.surface2, C.textMuted)}>
                    <Icon type="folder" size={10} /> {r}
                  </span>
                ))}
                <button style={btn("ghost")}>+ Add</button>
              </div>

              <div style={{ display: "flex", gap: 10, marginTop: 20 }}>
                <button style={btn("primary")}>
                  <Icon type="robot" size={14} color="#fff" /> Valida Descrizione
                </button>
                <button style={btn()}>Avvia Spec Refinement →</button>
              </div>
            </div>
          )}

          {activeStep === 2 && (
            <div>
              <div style={{
                display: "flex", alignItems: "center", gap: 10, padding: "12px 16px",
                background: C.surface2, borderRadius: 10, marginBottom: 16,
              }}>
                <Icon type="spinner" size={16} color={C.accent} />
                <span style={{ fontSize: 13, color: C.text }}>Spec Refinement in corso</span>
                <span style={pill(C.accentDim, C.accent)}>Round {problem.round}</span>
              </div>
              
              <div style={{ display: "grid", gap: 10 }}>
                {["Architecture Doc", "High Level Specs"].map((doc, i) => (
                  <div key={i} style={{
                    display: "flex", alignItems: "center", gap: 10, padding: "10px 14px",
                    background: C.surface2, borderRadius: 8, border: `1px solid ${C.border}`, cursor: "pointer",
                  }}>
                    <Icon type="doc" size={16} color={C.accent} />
                    <span style={{ fontSize: 13, color: C.text, flex: 1 }}>{doc}</span>
                    <Icon type="chevRight" size={14} />
                  </div>
                ))}
              </div>

              <h4 style={{ color: C.text, fontSize: 13, fontWeight: 600, marginTop: 20, marginBottom: 10 }}>Generated Issues ({problem.issues})</h4>
              <div style={{ display: "grid", gap: 8 }}>
                {["Setup OAuth provider (Google, GitHub)", "Modificare AuthService per OAuth", "Aggiornare UI login/logout"].map((issue, i) => (
                  <div key={i} style={{
                    padding: "10px 14px", background: C.surface2, borderRadius: 8,
                    borderLeft: `3px solid ${problem.color}`, cursor: "pointer",
                    display: "flex", alignItems: "center", justifyContent: "space-between",
                  }}>
                    <div>
                      <span style={{ fontSize: 11, color: C.textDim }}>I{String(i+1).padStart(3,"0")}</span>
                      <span style={{ fontSize: 13, color: C.text, marginLeft: 8 }}>{issue}</span>
                    </div>
                    <Icon type="chevRight" size={14} />
                  </div>
                ))}
              </div>
            </div>
          )}

          {activeStep === 4 && (
            <div>
              <div style={{ display: "flex", gap: 6, marginBottom: 16 }}>
                <span style={pill(C.greenDim, C.green)}>✓ Specs Approved</span>
                <span style={pill(C.surface3, C.textMuted)}>{problem.tasks} tasks generated</span>
              </div>
              
              <h4 style={{ color: C.text, fontSize: 13, fontWeight: 600, marginBottom: 10 }}>Tasks</h4>
              <div style={{ display: "grid", gap: 6 }}>
                {[
                  { id: "T001", title: "Setup OAuth provider config", status: "ai-review" },
                  { id: "T002", title: "Scrivere test OAuth flow", status: "human-review" },
                  { id: "T003", title: "Implementare GoogleAuthProvider", status: "in-progress" },
                  { id: "T004", title: "Implementare token refresh", status: "backlog" },
                  { id: "T005", title: "UI login/logout component", status: "backlog" },
                ].map(t => (
                  <div key={t.id} style={{
                    padding: "10px 14px", background: C.surface2, borderRadius: 8,
                    display: "flex", alignItems: "center", justifyContent: "space-between",
                    cursor: "pointer",
                  }}>
                    <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
                      <span style={{ fontSize: 11, color: C.textDim, fontFamily: "monospace" }}>{t.id}</span>
                      <span style={{ fontSize: 13, color: C.text }}>{t.title}</span>
                    </div>
                    <span style={pill(
                      t.status === "in-progress" ? C.orangeDim : t.status === "backlog" ? C.surface3 : t.status === "ai-review" ? "rgba(108,140,255,0.15)" : C.greenDim,
                      t.status === "in-progress" ? C.orange : t.status === "backlog" ? C.textDim : t.status === "ai-review" ? C.accent : C.green,
                    )}>{t.status}</span>
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>
      </div>
    </div>
  );
};

// ─── Task Detail Modal ───
const TaskDetailModal = ({ card, onClose }) => {
  const [terminalOpen, setTerminalOpen] = useState(false);
  const columns = [
    { name: "In Progress", checked: true },
    { name: "AI Review", checked: true },
    { name: "Validation", checked: true },
    { name: "Human Review", checked: true },
  ];
  
  return (
    <div style={{
      position: "fixed", inset: 0, background: "rgba(0,0,0,0.7)", display: "flex", alignItems: "center", justifyContent: "center",
      zIndex: 1000, backdropFilter: "blur(4px)",
    }} onClick={onClose}>
      <div style={{
        background: C.surface, borderRadius: 16, width: "85%", maxWidth: 800, maxHeight: "85vh",
        border: `1px solid ${C.border}`, overflow: "hidden", display: "flex", flexDirection: "column",
      }} onClick={e => e.stopPropagation()}>
        {/* Header */}
        <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", padding: "16px 24px", borderBottom: `1px solid ${C.border}` }}>
          <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
            <div style={{ width: 12, height: 12, borderRadius: 3, background: card.color }} />
            <span style={{ fontSize: 11, color: C.textDim }}>{card.problemId}</span>
            <span style={{ fontSize: 15, fontWeight: 600, color: C.text }}>{card.id} — {card.title}</span>
          </div>
          <div onClick={onClose} style={{ cursor: "pointer" }}><Icon type="close" size={18} color={C.textMuted} /></div>
        </div>

        <div style={{ flex: 1, overflow: "auto", padding: 24, display: "flex", flexDirection: "column", gap: 20 }}>
          {/* Problem Context */}
          <div>
            <h4 style={{ fontSize: 12, color: C.textMuted, marginBottom: 8, textTransform: "uppercase", letterSpacing: 1 }}>Problem Context</h4>
            <div style={{ padding: "10px 14px", background: C.surface2, borderRadius: 8, fontSize: 13, color: C.text, lineHeight: 1.5 }}>
              Questo task fa parte del problema <strong style={{ color: card.color }}>P001 — Implementare OAuth2</strong>. Collegato con le issue I001 (Setup OAuth provider) e I002 (AuthService modification).
            </div>
          </div>

          {/* Architecture Doc */}
          <div>
            <h4 style={{ fontSize: 12, color: C.textMuted, marginBottom: 8, textTransform: "uppercase", letterSpacing: 1 }}>Generated Docs</h4>
            <div style={{
              display: "inline-flex", alignItems: "center", gap: 8, padding: "8px 14px",
              background: C.surface2, borderRadius: 8, cursor: "pointer", border: `1px solid ${C.border}`,
            }}>
              <Icon type="doc" size={16} color={C.accent} />
              <span style={{ fontSize: 13, color: C.accent }}>architecture-oauth2.md</span>
            </div>
          </div>

          {/* Task Specs */}
          <div>
            <h4 style={{ fontSize: 12, color: C.textMuted, marginBottom: 8, textTransform: "uppercase", letterSpacing: 1 }}>Task Specs</h4>
            <div style={{ padding: "12px 14px", background: C.surface2, borderRadius: 8, fontSize: 13, color: C.text, lineHeight: 1.6 }}>
              Implementare il GoogleAuthProvider seguendo il pattern definito nell'architettura. Deve supportare: login, logout, token refresh. Integrare con AuthService esistente. Rispettare le interfacce definite in shared-lib.
            </div>
          </div>

          {/* Column Assignment */}
          <div>
            <h4 style={{ fontSize: 12, color: C.textMuted, marginBottom: 8, textTransform: "uppercase", letterSpacing: 1 }}>Column Assignment</h4>
            <div style={{ display: "flex", gap: 8, flexWrap: "wrap" }}>
              {columns.map((col, i) => (
                <label key={i} style={{
                  display: "flex", alignItems: "center", gap: 6, padding: "6px 12px",
                  background: col.checked ? C.surface2 : C.surface, borderRadius: 8,
                  border: `1px solid ${col.checked ? C.accent : C.border}`, cursor: "pointer", fontSize: 13,
                  color: col.checked ? C.text : C.textDim,
                }}>
                  <input type="checkbox" defaultChecked={col.checked} style={{ accentColor: C.accent }} />
                  {col.name}
                </label>
              ))}
            </div>
          </div>

          {/* Repos & Test */}
          <div style={{ display: "grid", gridTemplateColumns: "1fr 1fr", gap: 16 }}>
            <div>
              <h4 style={{ fontSize: 12, color: C.textMuted, marginBottom: 8, textTransform: "uppercase", letterSpacing: 1 }}>Repositories</h4>
              <div style={{ display: "flex", gap: 6 }}>
                {card.repos?.map(r => (
                  <span key={r} style={pill(C.surface2, C.textMuted)}>
                    <Icon type="folder" size={10} /> {r}
                  </span>
                ))}
              </div>
            </div>
            <div>
              <h4 style={{ fontSize: 12, color: C.textMuted, marginBottom: 8, textTransform: "uppercase", letterSpacing: 1 }}>Test Command</h4>
              <input style={{
                width: "100%", background: C.surface2, border: `1px solid ${C.border}`,
                borderRadius: 6, color: C.text, padding: "6px 10px", fontSize: 12, fontFamily: "monospace",
              }} defaultValue="npm run test" />
            </div>
          </div>

          {/* Action Progress */}
          <div>
            <h4 style={{ fontSize: 12, color: C.textMuted, marginBottom: 8, textTransform: "uppercase", letterSpacing: 1 }}>Action Progress</h4>
            <div style={{ display: "grid", gap: 6 }}>
              {[
                { name: "AI Code Review", agent: "Reviewer", status: "done" },
                { name: "Run unit tests", agent: null, status: "running" },
                { name: "Vulnerability check", agent: "SecurityAnalyst", status: "pending" },
                { name: "Pre-deploy test (ENABLE_PAYMENT=true)", agent: null, status: "pending" },
              ].map((a, i) => (
                <div key={i} style={{
                  display: "flex", alignItems: "center", gap: 10, padding: "8px 12px",
                  background: C.surface2, borderRadius: 8,
                }}>
                  {a.status === "done" && <Icon type="check" size={16} color={C.green} />}
                  {a.status === "running" && <Icon type="spinner" size={16} color={C.orange} />}
                  {a.status === "pending" && <div style={{ width: 16, height: 16, borderRadius: "50%", border: `2px solid ${C.borderLight}` }} />}
                  <span style={{ fontSize: 13, color: a.status === "pending" ? C.textDim : C.text, flex: 1 }}>{a.name}</span>
                  {a.agent && <span style={pill(C.surface3, C.textMuted)}><Icon type="robot" size={10} /> {a.agent}</span>}
                </div>
              ))}
            </div>
          </div>

          {/* Terminal */}
          <div>
            <div onClick={() => setTerminalOpen(!terminalOpen)} style={{
              display: "flex", alignItems: "center", gap: 8, cursor: "pointer", padding: "10px 14px",
              background: C.surface2, borderRadius: terminalOpen ? "8px 8px 0 0" : 8,
              border: `1px solid ${C.border}`,
            }}>
              <Icon type="terminal" size={16} color={C.green} />
              <span style={{ fontSize: 13, color: C.text, flex: 1 }}>Terminal — Agent Coder</span>
              <Icon type={terminalOpen ? "chevDown" : "chevRight"} size={14} />
            </div>
            {terminalOpen && (
              <div style={{
                background: "#0c0e14", border: `1px solid ${C.border}`, borderTop: "none",
                borderRadius: "0 0 8px 8px", padding: 12, fontFamily: "monospace", fontSize: 12,
              }}>
                <div style={{ color: C.green }}>$ claude --task T003</div>
                <div style={{ color: C.textDim, marginTop: 4 }}>✓ Analyzing task specs...</div>
                <div style={{ color: C.textDim }}>✓ Reading architecture-oauth2.md</div>
                <div style={{ color: C.orange }}>⟳ Implementing GoogleAuthProvider...</div>
                <div style={{ marginTop: 8, display: "flex", alignItems: "center", gap: 4 }}>
                  <span style={{ color: C.accent }}>❯</span>
                  <div style={{ width: 8, height: 14, background: C.accent, animation: "blink 1s infinite" }} />
                </div>
              </div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
};

// ─── Settings View ───
const SettingsView = () => {
  const [activeTab, setActiveTab] = useState(0);
  return (
    <div style={{ display: "flex", height: "100%", background: C.bg }}>
      {/* Sidebar */}
      <div style={{ width: 200, borderRight: `1px solid ${C.border}`, padding: "16px 0" }}>
        {settingsTabs.map((tab, i) => (
          <div key={i} onClick={() => setActiveTab(i)} style={{
            padding: "10px 20px", cursor: "pointer", fontSize: 13,
            color: i === activeTab ? C.accent : C.textMuted,
            background: i === activeTab ? C.surface2 : "transparent",
            borderRight: i === activeTab ? `2px solid ${C.accent}` : "2px solid transparent",
            fontWeight: i === activeTab ? 600 : 400,
          }}>{tab}</div>
        ))}
      </div>
      {/* Content */}
      <div style={{ flex: 1, padding: 24, overflow: "auto" }}>
        {activeTab === 0 && (
          <div style={{ maxWidth: 600 }}>
            <h2 style={{ fontSize: 18, color: C.text, marginBottom: 20 }}>General</h2>
            {[
              { label: "Project Name", type: "text", value: "kanban-fs" },
              { label: "Version", type: "text", value: "0.2.0", disabled: true },
              { label: "Default Agent", type: "select", options: ["claude-code", "github-copilot", "cursor"] },
              { label: "Max Rounds Spec Refinement", type: "range", value: 3, min: 1, max: 10 },
            ].map((f, i) => (
              <div key={i} style={{ marginBottom: 18 }}>
                <label style={{ fontSize: 12, color: C.textMuted, display: "block", marginBottom: 6 }}>{f.label}</label>
                {f.type === "select" ? (
                  <select style={{ width: "100%", background: C.surface2, border: `1px solid ${C.border}`, borderRadius: 6, color: C.text, padding: "8px 10px", fontSize: 13 }}>
                    {f.options.map(o => <option key={o}>{o}</option>)}
                  </select>
                ) : f.type === "range" ? (
                  <div style={{ display: "flex", alignItems: "center", gap: 12 }}>
                    <input type="range" min={f.min} max={f.max} defaultValue={f.value} style={{ flex: 1, accentColor: C.accent }} />
                    <span style={{ color: C.text, fontSize: 14, fontWeight: 600, minWidth: 20 }}>{f.value}</span>
                  </div>
                ) : (
                  <input disabled={f.disabled} defaultValue={f.value} style={{
                    width: "100%", background: f.disabled ? C.surface : C.surface2, border: `1px solid ${C.border}`,
                    borderRadius: 6, color: f.disabled ? C.textDim : C.text, padding: "8px 10px", fontSize: 13,
                  }} />
                )}
              </div>
            ))}
          </div>
        )}
        
        {activeTab === 3 && (
          <div style={{ maxWidth: 700 }}>
            <h2 style={{ fontSize: 18, color: C.text, marginBottom: 20 }}>Agents</h2>
            <div style={{ display: "grid", gap: 10 }}>
              {[
                { name: "Architect", builtin: true, genDocs: true },
                { name: "Planner / Orchestrator", builtin: true, genDocs: true },
                { name: "Coder", builtin: true, genDocs: false },
                { name: "Reviewer", builtin: true, genDocs: false },
                { name: "Tester", builtin: true, genDocs: false },
                { name: "SecurityAnalyst", builtin: false, genDocs: false },
              ].map((agent, i) => (
                <div key={i} style={{
                  display: "flex", alignItems: "center", gap: 12, padding: "12px 16px",
                  background: C.surface2, borderRadius: 10, border: `1px solid ${C.border}`,
                }}>
                  <Icon type="robot" size={18} color={agent.builtin ? C.accent : C.purple} />
                  <span style={{ fontSize: 14, color: C.text, flex: 1, fontWeight: 500 }}>{agent.name}</span>
                  {agent.builtin && <span style={pill(C.accentDim, C.accent)}>built-in</span>}
                  {!agent.builtin && <span style={pill(C.surface3, C.purple)}>custom</span>}
                  <label style={{ display: "flex", alignItems: "center", gap: 4, fontSize: 11, color: C.textMuted, cursor: "pointer" }}>
                    <input type="checkbox" defaultChecked={agent.genDocs} style={{ accentColor: C.accent }} />
                    Gen docs
                  </label>
                  <button style={btn("ghost")}>Edit Prompt</button>
                </div>
              ))}
            </div>
            <button style={{ ...btn(), marginTop: 12 }}><Icon type="plus" size={14} color={C.text} /> Add Custom Agent</button>
          </div>
        )}

        {activeTab === 4 && (
          <div style={{ maxWidth: 600 }}>
            <h2 style={{ fontSize: 18, color: C.text, marginBottom: 20 }}>Execution</h2>
            
            <div style={{ marginBottom: 24 }}>
              <h3 style={{ fontSize: 14, color: C.text, marginBottom: 12 }}>Agent Execution Mode</h3>
              <div style={{ display: "flex", gap: 10 }}>
                {["Locale", "Docker"].map((mode, i) => (
                  <label key={i} style={{
                    display: "flex", alignItems: "center", gap: 8, padding: "10px 16px",
                    background: i === 0 ? C.surface2 : C.surface, borderRadius: 8,
                    border: `1px solid ${i === 0 ? C.accent : C.border}`, cursor: "pointer",
                    fontSize: 13, color: i === 0 ? C.text : C.textMuted,
                  }}>
                    <input type="radio" name="execMode" defaultChecked={i === 0} style={{ accentColor: C.accent }} />
                    {mode}
                  </label>
                ))}
              </div>
            </div>

            <div style={{ marginBottom: 24 }}>
              <h3 style={{ fontSize: 14, color: C.text, marginBottom: 12 }}>Session Management</h3>
              <div style={{ display: "flex", gap: 10 }}>
                {["In Session", "New Session (default)"].map((mode, i) => (
                  <label key={i} style={{
                    display: "flex", alignItems: "center", gap: 8, padding: "10px 16px",
                    background: i === 1 ? C.surface2 : C.surface, borderRadius: 8,
                    border: `1px solid ${i === 1 ? C.accent : C.border}`, cursor: "pointer",
                    fontSize: 13, color: i === 1 ? C.text : C.textMuted,
                  }}>
                    <input type="radio" name="sessionMode" defaultChecked={i === 1} style={{ accentColor: C.accent }} />
                    {mode}
                  </label>
                ))}
              </div>
            </div>

            <div style={{ marginBottom: 24 }}>
              <h3 style={{ fontSize: 14, color: C.text, marginBottom: 12 }}>Execution Timeout</h3>
              <div style={{ display: "flex", alignItems: "center", gap: 8 }}>
                <input type="number" defaultValue={30} style={{
                  width: 80, background: C.surface2, border: `1px solid ${C.border}`,
                  borderRadius: 6, color: C.text, padding: "8px 10px", fontSize: 13, textAlign: "center",
                }} />
                <span style={{ fontSize: 13, color: C.textMuted }}>minutes</span>
              </div>
            </div>
            
            <div style={{ display: "flex", alignItems: "center", gap: 10, padding: "12px 16px", background: C.redDim, borderRadius: 10, border: `1px solid ${C.red}30` }}>
              <span style={{ fontSize: 13, color: C.red, fontWeight: 500 }}>⚠️ YOLO Mode</span>
              <span style={{ fontSize: 12, color: C.textMuted, flex: 1 }}>Skip permission confirmations (dangerous without Docker)</span>
              <input type="checkbox" style={{ accentColor: C.red }} />
            </div>
          </div>
        )}

        {activeTab === 1 && (
          <div style={{ maxWidth: 700 }}>
            <h2 style={{ fontSize: 18, color: C.text, marginBottom: 20 }}>Kanban Columns</h2>
            <p style={{ fontSize: 12, color: C.textMuted, marginBottom: 16 }}>Drag to reorder. Click ⚙️ to configure actions per column.</p>
            <div style={{ display: "grid", gap: 6 }}>
              {kanbanColumns.map((col, i) => (
                <div key={i} style={{
                  display: "flex", alignItems: "center", gap: 10, padding: "10px 14px",
                  background: C.surface2, borderRadius: 8, border: `1px solid ${C.border}`, cursor: "grab",
                }}>
                  <span style={{ color: C.textDim, cursor: "grab" }}>⠿</span>
                  <span style={{ fontSize: 13, color: C.text, flex: 1, fontWeight: 500 }}>{col.name}</span>
                  <span style={pill(
                    col.type === "fixed" ? C.accentDim : col.type === "special" ? "rgba(92,224,216,0.15)" : C.surface3,
                    col.type === "fixed" ? C.accent : col.type === "special" ? C.cyan : C.purple,
                  )}>{col.type}</span>
                  <button style={btn("ghost")}><Icon type="settings" size={14} /></button>
                </div>
              ))}
            </div>
            <button style={{ ...btn(), marginTop: 12 }}><Icon type="plus" size={14} color={C.text} /> Add Custom Column</button>
          </div>
        )}

        {[2, 5, 6, 7].includes(activeTab) && (
          <div style={{ maxWidth: 600 }}>
            <h2 style={{ fontSize: 18, color: C.text, marginBottom: 20 }}>{settingsTabs[activeTab]}</h2>
            <div style={{ padding: 40, textAlign: "center", color: C.textDim, fontSize: 13, background: C.surface2, borderRadius: 10 }}>
              Configuration panel for {settingsTabs[activeTab]}
            </div>
          </div>
        )}
      </div>
    </div>
  );
};

// ─── Issues View ───
const IssuesView = () => {
  const [viewMode, setViewMode] = useState("tree");
  const [expanded, setExpanded] = useState({ P001: true });
  
  const issuesData = [
    { problemId: "P001", problemTitle: "Implementare OAuth2", color: problemColors[0], issues: [
      { id: "I001", title: "Setup OAuth provider (Google, GitHub)", tasks: ["T001", "T003"] },
      { id: "I002", title: "Modificare AuthService per OAuth", tasks: ["T002", "T006"] },
      { id: "I003", title: "Aggiornare UI login/logout", tasks: ["T004", "T005"] },
    ]},
    { problemId: "P002", problemTitle: "Migrare database PostgreSQL 16", color: problemColors[1], issues: [
      { id: "I004", title: "Schema migration planning", tasks: [] },
      { id: "I005", title: "Data migration scripts", tasks: [] },
    ]},
  ];
  
  return (
    <div style={{ padding: 24, height: "100%", overflow: "auto" }}>
      <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: 20 }}>
        <h1 style={{ fontSize: 20, color: C.text, fontWeight: 700 }}>Issues</h1>
        <div style={{ display: "flex", gap: 4, background: C.surface, borderRadius: 8, padding: 2, border: `1px solid ${C.border}` }}>
          <button onClick={() => setViewMode("tree")} style={{ ...btn(viewMode === "tree" ? "primary" : "ghost"), padding: "5px 10px" }}>
            <Icon type="tree" size={14} color={viewMode === "tree" ? "#fff" : C.textMuted} /> Tree
          </button>
          <button onClick={() => setViewMode("flat")} style={{ ...btn(viewMode === "flat" ? "primary" : "ghost"), padding: "5px 10px" }}>
            <Icon type="list" size={14} color={viewMode === "flat" ? "#fff" : C.textMuted} /> Flat
          </button>
        </div>
      </div>

      {viewMode === "tree" ? (
        <div style={{ display: "grid", gap: 8 }}>
          {issuesData.map(p => (
            <div key={p.problemId}>
              <div onClick={() => setExpanded(prev => ({ ...prev, [p.problemId]: !prev[p.problemId] }))} style={{
                display: "flex", alignItems: "center", gap: 10, padding: "12px 16px",
                background: C.surface, borderRadius: 10, cursor: "pointer",
                border: `1px solid ${C.border}`, borderLeft: `3px solid ${p.color}`,
              }}>
                <Icon type={expanded[p.problemId] ? "chevDown" : "chevRight"} size={14} color={C.textMuted} />
                <span style={{ fontSize: 11, color: p.color, fontWeight: 600 }}>{p.problemId}</span>
                <span style={{ fontSize: 14, color: C.text, fontWeight: 500, flex: 1 }}>{p.problemTitle}</span>
                <span style={pill(C.surface3, C.textMuted)}>{p.issues.length} issues</span>
              </div>
              {expanded[p.problemId] && (
                <div style={{ marginLeft: 28, borderLeft: `2px solid ${C.border}`, marginTop: 4 }}>
                  {p.issues.map(issue => (
                    <div key={issue.id} style={{ marginLeft: 16, padding: "8px 14px", marginBottom: 4 }}>
                      <div style={{ display: "flex", alignItems: "center", gap: 8, cursor: "pointer" }}>
                        <span style={{ fontSize: 11, color: C.textDim }}>{issue.id}</span>
                        <span style={{ fontSize: 13, color: C.text }}>{issue.title}</span>
                        {issue.tasks.length > 0 && (
                          <span style={pill(C.surface3, C.textDim)}>{issue.tasks.length} tasks</span>
                        )}
                      </div>
                      {issue.tasks.length > 0 && (
                        <div style={{ marginLeft: 20, marginTop: 4, display: "flex", gap: 4, flexWrap: "wrap" }}>
                          {issue.tasks.map(t => (
                            <span key={t} style={{ ...pill(C.surface2, C.textMuted), fontFamily: "monospace", fontSize: 10 }}>{t}</span>
                          ))}
                        </div>
                      )}
                    </div>
                  ))}
                </div>
              )}
            </div>
          ))}
        </div>
      ) : (
        <div style={{ display: "grid", gap: 6 }}>
          {issuesData.flatMap(p => p.issues.map(issue => (
            <div key={issue.id} style={{
              display: "flex", alignItems: "center", gap: 10, padding: "10px 16px",
              background: C.surface, borderRadius: 8, border: `1px solid ${C.border}`,
              borderLeft: `3px solid ${p.color}`, cursor: "pointer",
            }}>
              <span style={{ fontSize: 11, color: p.color }}>{p.problemId}</span>
              <span style={{ fontSize: 11, color: C.textDim }}>{issue.id}</span>
              <span style={{ fontSize: 13, color: C.text, flex: 1 }}>{issue.title}</span>
              <span style={pill(C.surface3, C.textDim)}>{issue.tasks.length} tasks</span>
            </div>
          )))}
        </div>
      )}
    </div>
  );
};

// ─── Column Config Modal ───
const ColumnConfigModal = ({ column, onClose }) => (
  <div style={{
    position: "fixed", inset: 0, background: "rgba(0,0,0,0.7)", display: "flex", alignItems: "center", justifyContent: "center",
    zIndex: 1000, backdropFilter: "blur(4px)",
  }} onClick={onClose}>
    <div style={{
      background: C.surface, borderRadius: 16, width: 500, maxHeight: "80vh",
      border: `1px solid ${C.border}`, overflow: "hidden",
    }} onClick={e => e.stopPropagation()}>
      <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", padding: "16px 20px", borderBottom: `1px solid ${C.border}` }}>
        <span style={{ fontSize: 15, fontWeight: 600, color: C.text }}>⚙️ Configure: AI Review</span>
        <div onClick={onClose} style={{ cursor: "pointer" }}><Icon type="close" size={18} color={C.textMuted} /></div>
      </div>
      <div style={{ padding: 20 }}>
        <div style={{ marginBottom: 16 }}>
          <label style={{ fontSize: 12, color: C.textMuted, display: "block", marginBottom: 6 }}>Default Agent</label>
          <select style={{ width: "100%", background: C.surface2, border: `1px solid ${C.border}`, borderRadius: 6, color: C.text, padding: "8px 10px", fontSize: 13 }}>
            <option>Reviewer</option><option>Coder</option><option>Tester</option>
          </select>
        </div>
        
        <h4 style={{ fontSize: 12, color: C.textMuted, marginBottom: 10, textTransform: "uppercase", letterSpacing: 1 }}>Actions</h4>
        <div style={{ display: "grid", gap: 8 }}>
          {[
            { type: "🤖 AI Action", name: "Task Compliance Verification", agent: "Reviewer" },
            { type: "🤖 AI Action", name: "Run and fix tests", agent: "Tester" },
            { type: "🧪 Test Action", name: "npm run test", agent: null },
            { type: "🧪 Test Action", name: "npm run pre-deploy-test", agent: null, env: "ENABLE_PAYMENT=true" },
          ].map((a, i) => (
            <div key={i} style={{
              padding: "10px 14px", background: C.surface2, borderRadius: 8,
              border: `1px solid ${C.border}`, cursor: "grab",
            }}>
              <div style={{ display: "flex", alignItems: "center", gap: 8 }}>
                <span style={{ color: C.textDim, cursor: "grab" }}>⠿</span>
                <span style={{ fontSize: 12, color: C.textMuted }}>{a.type}</span>
                <span style={{ fontSize: 13, color: C.text, flex: 1 }}>{a.name}</span>
                <button style={btn("ghost")}><Icon type="close" size={12} /></button>
              </div>
              {a.agent && <div style={{ marginLeft: 28, marginTop: 4 }}><span style={pill(C.surface3, C.textMuted)}><Icon type="robot" size={10} /> {a.agent}</span></div>}
              {a.env && <div style={{ marginLeft: 28, marginTop: 4 }}><span style={{ fontSize: 11, color: C.orange, fontFamily: "monospace" }}>env: {a.env}</span></div>}
            </div>
          ))}
        </div>
        
        <div style={{ marginTop: 12, display: "flex", gap: 8 }}>
          <select style={{ flex: 1, background: C.surface2, border: `1px solid ${C.border}`, borderRadius: 6, color: C.text, padding: "8px 10px", fontSize: 13 }}>
            <option>🤖 AI Action</option>
            <option>🧪 Test Action</option>
            <option>⚡ Command Action</option>
            <option>✋ Approval Action</option>
            <option>📜 Script Execution</option>
          </select>
          <button style={btn("primary")}>
            <Icon type="plus" size={14} color="#fff" /> Add
          </button>
        </div>
      </div>
    </div>
  </div>
);

// ─── Main App ───
export default function KanbanFS() {
  const [activeView, setActiveView] = useState("kanban");
  const [selectedProblem, setSelectedProblem] = useState(null);
  const [selectedCard, setSelectedCard] = useState(null);
  const [showColumnConfig, setShowColumnConfig] = useState(false);
  const [problemViewMode, setProblemViewMode] = useState("grid");

  const navItems = [
    { id: "problems", label: "Problems", icon: "lightbulb" },
    { id: "issues", label: "Issues", icon: "tree" },
    { id: "kanban", label: "Kanban", icon: "kanban" },
    { id: "roadmap", label: "Roadmap", icon: "timeline" },
    { id: "analytics", label: "Analytics", icon: "chart" },
    { id: "settings", label: "Settings", icon: "settings" },
  ];

  return (
    <div style={{ display: "flex", height: "100vh", background: C.bg, fontFamily: "'DM Sans', 'Segoe UI', system-ui, sans-serif", color: C.text }}>
      <style>{`
        @import url('https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&display=swap');
        @keyframes spin { to { transform: rotate(360deg) } }
        @keyframes blink { 0%,100% { opacity: 1 } 50% { opacity: 0 } }
        * { box-sizing: border-box; margin: 0; padding: 0; }
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: transparent; }
        ::-webkit-scrollbar-thumb { background: ${C.surface3}; border-radius: 3px; }
        ::-webkit-scrollbar-thumb:hover { background: ${C.borderLight}; }
        input, select, textarea { outline: none; font-family: inherit; }
        input:focus, select:focus, textarea:focus { border-color: ${C.accent} !important; }
      `}</style>

      {/* Navigation Rail */}
      <div style={{
        width: 72, background: C.surface, borderRight: `1px solid ${C.border}`,
        display: "flex", flexDirection: "column", alignItems: "center", paddingTop: 16, gap: 4,
      }}>
        {/* Logo */}
        <div style={{
          width: 40, height: 40, borderRadius: 10, background: `linear-gradient(135deg, ${C.accent}, ${C.purple})`,
          display: "flex", alignItems: "center", justifyContent: "center", marginBottom: 16,
          fontSize: 16, fontWeight: 700, color: "#fff",
        }}>K</div>

        {navItems.map(item => (
          <div key={item.id} onClick={() => setActiveView(item.id)} style={{
            width: 56, padding: "10px 0", borderRadius: 10, cursor: "pointer",
            display: "flex", flexDirection: "column", alignItems: "center", gap: 4,
            background: activeView === item.id ? C.surface2 : "transparent",
            transition: "all .15s",
          }}>
            <Icon type={item.icon} size={20} color={activeView === item.id ? C.accent : C.textDim} />
            <span style={{ fontSize: 10, color: activeView === item.id ? C.accent : C.textDim, fontWeight: activeView === item.id ? 600 : 400 }}>
              {item.label}
            </span>
          </div>
        ))}
      </div>

      {/* Content Area */}
      <div style={{ flex: 1, display: "flex", flexDirection: "column", overflow: "hidden" }}>
        
        {/* ─── Problems View ─── */}
        {activeView === "problems" && (
          <div style={{ padding: 24, height: "100%", overflow: "auto" }}>
            <div style={{ display: "flex", justifyContent: "space-between", alignItems: "center", marginBottom: 20 }}>
              <h1 style={{ fontSize: 20, color: C.text, fontWeight: 700 }}>Problems</h1>
              <div style={{ display: "flex", gap: 8 }}>
                <div style={{ display: "flex", gap: 4, background: C.surface, borderRadius: 8, padding: 2, border: `1px solid ${C.border}` }}>
                  <button onClick={() => setProblemViewMode("grid")} style={{ ...btn(problemViewMode === "grid" ? "primary" : "ghost"), padding: "5px 10px" }}>
                    <Icon type="grid" size={14} color={problemViewMode === "grid" ? "#fff" : C.textMuted} />
                  </button>
                  <button onClick={() => setProblemViewMode("list")} style={{ ...btn(problemViewMode === "list" ? "primary" : "ghost"), padding: "5px 10px" }}>
                    <Icon type="list" size={14} color={problemViewMode === "list" ? "#fff" : C.textMuted} />
                  </button>
                </div>
                <button style={btn("primary")}><Icon type="plus" size={14} color="#fff" /> New Problem</button>
              </div>
            </div>

            <div style={{
              display: problemViewMode === "grid" ? "grid" : "flex",
              gridTemplateColumns: "repeat(auto-fill, minmax(300px, 1fr))",
              flexDirection: "column",
              gap: 12,
            }}>
              {problems.map(p => (
                <div key={p.id} onClick={() => setSelectedProblem(p)} style={{
                  background: C.surface, borderRadius: 12, padding: 16, cursor: "pointer",
                  border: `1px solid ${C.border}`, borderLeft: `4px solid ${p.color}`,
                  transition: "all .15s",
                }}>
                  <div style={{ display: "flex", justifyContent: "space-between", marginBottom: 6 }}>
                    <span style={{ fontSize: 12, color: p.color, fontWeight: 600 }}>{p.id}</span>
                    <span style={pill(
                      p.status === "done" ? C.greenDim : p.status === "executing" ? C.orangeDim : p.status === "spec-refinement" ? C.accentDim : C.surface3,
                      p.status === "done" ? C.green : p.status === "executing" ? C.orange : p.status === "spec-refinement" ? C.accent : C.textDim,
                    )}>{p.status}</span>
                  </div>
                  <h3 style={{ fontSize: 15, color: C.text, fontWeight: 600, marginBottom: 10, lineHeight: 1.35 }}>{p.title}</h3>
                  <div style={{ display: "flex", gap: 4, flexWrap: "wrap", marginBottom: 8 }}>
                    {p.repos.map(r => <span key={r} style={pill(C.surface2, C.textMuted)}><Icon type="folder" size={10} /> {r}</span>)}
                  </div>
                  <div style={{ display: "flex", gap: 12, fontSize: 12, color: C.textMuted }}>
                    <span>{p.issues} issues</span>
                    <span>{p.tasks} tasks</span>
                    {p.status === "spec-refinement" && <span style={{ color: C.accent }}>Round {p.round}</span>}
                  </div>
                </div>
              ))}
            </div>
          </div>
        )}

        {/* ─── Issues View ─── */}
        {activeView === "issues" && <IssuesView />}

        {/* ─── Kanban Board ─── */}
        {activeView === "kanban" && (
          <div style={{ height: "100%", display: "flex", flexDirection: "column" }}>
            {/* Header */}
            <div style={{
              padding: "16px 24px", borderBottom: `1px solid ${C.border}`,
              display: "flex", justifyContent: "space-between", alignItems: "center",
            }}>
              <h1 style={{ fontSize: 20, color: C.text, fontWeight: 700 }}>Kanban Board</h1>
              <div style={{ display: "flex", gap: 8 }}>
                <button style={btn()}><Icon type="filter" size={14} color={C.textMuted} /> Filters</button>
                <button onClick={() => setShowColumnConfig(true)} style={btn("ghost")}>
                  <Icon type="settings" size={14} color={C.textMuted} /> Configure Columns
                </button>
              </div>
            </div>
            {/* Board */}
            <div style={{ flex: 1, overflow: "auto", padding: 16 }}>
              <div style={{ display: "flex", gap: 12, height: "100%", minWidth: "max-content" }}>
                {kanbanColumns.map(col => (
                  <KanbanColumn key={col.id} col={col} onCardClick={card => card.type === "problem" ? setSelectedProblem(problems.find(p => p.id === card.id)) : setSelectedCard(card)} />
                ))}
              </div>
            </div>
          </div>
        )}

        {/* ─── Roadmap (Placeholder) ─── */}
        {activeView === "roadmap" && (
          <div style={{ display: "flex", alignItems: "center", justifyContent: "center", height: "100%", flexDirection: "column", gap: 12 }}>
            <Icon type="timeline" size={48} color={C.textDim} />
            <span style={{ fontSize: 16, color: C.textDim }}>Roadmap — Coming Soon</span>
          </div>
        )}

        {/* ─── Analytics (Placeholder) ─── */}
        {activeView === "analytics" && (
          <div style={{ display: "flex", alignItems: "center", justifyContent: "center", height: "100%", flexDirection: "column", gap: 12 }}>
            <Icon type="chart" size={48} color={C.textDim} />
            <span style={{ fontSize: 16, color: C.textDim }}>Analytics — Coming Soon</span>
          </div>
        )}

        {/* ─── Settings ─── */}
        {activeView === "settings" && <SettingsView />}
      </div>

      {/* Modals */}
      {selectedProblem && <ProblemModal problem={selectedProblem} onClose={() => setSelectedProblem(null)} />}
      {selectedCard && <TaskDetailModal card={selectedCard} onClose={() => setSelectedCard(null)} />}
      {showColumnConfig && <ColumnConfigModal onClose={() => setShowColumnConfig(false)} />}
    </div>
  );
}
