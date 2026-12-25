<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>DocuMind — AI Document Intelligence</title>
  <style>
    :root {
      --bg: #f8f9fc;
      --surface: #ffffff;
      --text: #111827;
      --muted: #6b7280;
      --primary: #4f46e5;
      --primary-soft: #eef2ff;
      --border: #e5e7eb;
      --success: #059669;
      --success-soft: #ecfdf5;
      --radius: 16px;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Inter, sans-serif;
      background-color: var(--bg);
      color: var(--text);
      line-height: 1.6;
      padding: 40px 20px;
    }

    .container {
      max-width: 900px;
      margin: 0 auto;
    }

    /* Hero */
    .hero {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 48px 36px;
      text-align: center;
      margin-bottom: 24px;
    }

    .badge-row {
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
      gap: 8px;
      margin-bottom: 20px;
    }

    .badge {
      display: inline-block;
      padding: 4px 12px;
      font-size: 12px;
      font-weight: 600;
      border-radius: 999px;
      background: var(--primary-soft);
      color: var(--primary);
      border: 1px solid #e0e7ff;
    }

    .badge.green {
      background: var(--success-soft);
      color: var(--success);
      border-color: #d1fae5;
    }

    .hero h1 {
      font-size: 2.5rem;
      font-weight: 800;
      letter-spacing: -0.02em;
      margin-bottom: 12px;
    }

    .hero p {
      color: var(--muted);
      font-size: 1.1rem;
      max-width: 640px;
      margin: 0 auto;
    }

    /* Section Card */
    .card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: var(--radius);
      padding: 32px;
      margin-bottom: 20px;
    }

    .card h2 {
      font-size: 1.35rem;
      font-weight: 700;
      margin-bottom: 16px;
      color: var(--text);
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .card h2::before {
      content: "";
      display: inline-block;
      width: 4px;
      height: 18px;
      background: var(--primary);
      border-radius: 4px;
    }

    /* Grid */
    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
      gap: 16px;
    }

    .feature-box {
      border: 1px solid var(--border);
      border-radius: 12px;
      padding: 20px;
      background: #fcfcfd;
    }

    .feature-box h3 {
      font-size: 1rem;
      font-weight: 700;
      margin-bottom: 6px;
      color: var(--text);
    }

    .feature-box p {
      font-size: 0.92rem;
      color: var(--muted);
    }

    /* Code Block */
    pre {
      background: #0f172a;
      color: #e2e8f0;
      padding: 20px;
      border-radius: 12px;
      overflow-x: auto;
      font-family: "JetBrains Mono", "Fira Code", monospace;
      font-size: 0.88rem;
      line-height: 1.55;
      margin-top: 8px;
    }

    code {
      font-family: "JetBrains Mono", "Fira Code", monospace;
      font-size: 0.9em;
      background: #f1f5f9;
      padding: 2px 6px;
      border-radius: 6px;
      color: #334155;
    }

    pre code {
      background: transparent;
      padding: 0;
      color: inherit;
    }

    /* Roadmap */
    .roadmap {
      list-style: none;
      display: flex;
      flex-direction: column;
      gap: 12px;
    }

    .roadmap li {
      display: flex;
      align-items: center;
      gap: 12px;
      font-size: 0.96rem;
      color: var(--text);
    }

    .status-dot {
      width: 10px;
      height: 10px;
      border-radius: 50%;
      flex-shrink: 0;
    }

    .status-dot.done { background: var(--success); }
    .status-dot.wip { background: var(--primary); }
    .status-dot.todo { background: #cbd5e1; }

    /* Footer */
    .footer {
      text-align: center;
      color: var(--muted);
      font-size: 0.88rem;
      margin-top: 32px;
    }

    @media (max-width: 600px) {
      .hero { padding: 32px 20px; }
      .hero h1 { font-size: 1.9rem; }
      .card { padding: 22px; }
    }
  </style>
</head>
<body>
  <div class="container">
    <header class="hero">
      <div class="badge-row">
        <span class="badge">Flutter</span>
        <span class="badge">Dart</span>
        <span class="badge">BLoC / Cubit</span>
        <span class="badge">Clean Architecture</span>
        <span class="badge green">RAG Ready</span>
      </div>
      <h1>DocuMind</h1>
      <p>
        A Flutter application for document upload, AI-powered summarization, and grounded Q&amp;A (RAG)
        with page-level source citations. Built with a modular feature structure to cleanly separate
        UI rendering from async workflows.
      </p>
    </header>

    <section class="card">
      <h2>Core Features &amp; Flows</h2>
      <div class="grid">
        <div class="feature-box">
          <h3>Upload Pipeline</h3>
          <p>
            Stage-driven upload tracking powered by an <code>UploadStage</code> enum that maps
            progress, completion, and failure states directly to step indicators.
          </p>
        </div>
        <div class="feature-box">
          <h3>Document Summary</h3>
          <p>
            Dedicated module for report summaries, key takeaways, and <code>Skeletonizer</code>
            loading states while keeping live progress indicators responsive.
          </p>
        </div>
        <div class="feature-box">
          <h3>Grounded Chat (RAG)</h3>
          <p>
            Independent Q&amp;A flow featuring suggested prompts, message history, and clickable
            page citations (e.g., <code>p. 12</code>, <code>p. 14</code>).
          </p>
        </div>
        <div class="feature-box">
          <h3>Source Page View</h3>
          <p>
            Shared mock-page viewer that highlights cited sections and supports jumping from
            chat references without circular feature dependencies.
          </p>
        </div>
      </div>
    </section>

    <section class="card">
      <h2>Modular Architecture</h2>
      <p style="color: var(--muted); margin-bottom: 12px;">
        Each feature maintains its own <code>Cubit</code>, <code>State</code>, and presentation layer,
        while document metadata and citation models live in a shared domain layer.
      </p>
      <pre><code>lib/
├── core/                  # Theme, DI, networking, shared utils
├── shared/                # Shared document models &amp; SourcePageView
└── features/
    ├── upload/            # UploadStage state machine &amp; StepTile UI
    ├── summary/           # Summary view, key takeaways, skeleton loading
    └── chat/              # Q&amp;A messages, prompt chips, citation links</code></pre>
    </section>

    <section class="card">
      <h2>Project Roadmap</h2>
      <ul class="roadmap">
        <li><span class="status-dot done"></span> Core UI screens &amp; <code>UploadStage</code> state mapping</li>
        <li><span class="status-dot wip"></span> Summary skeleton loading &amp; mock-data Cubit integration</li>
        <li><span class="status-dot todo"></span> Real multipart file upload with <code>dio</code> &amp; error retries</li>
        <li><span class="status-dot todo"></span> Backend-mediated AI/RAG pipeline with page-level citations</li>
      </ul>
    </section>

    <footer class="footer">
      Built with Flutter by Radwa Adel &middot; DocuMind
    </footer>
  </div>
</body>
</html>