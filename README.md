<div align="center"> <h1>🧠 DocuMind</h1> <p><strong>AI-Powered Document Intelligence built with Flutter</strong></p> <p> Upload PDFs, generate structured summaries, and ask grounded questions backed by exact page-level source citations. </p>

<p> <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" /> <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" /> <img src="https://img.shields.io/badge/BLoC_%2F_Cubit-00A8E8?style=for-the-badge&logo=flutter&logoColor=white" alt="BLoC / Cubit" /> <img src="https://img.shields.io/badge/Architecture-Feature--First-4F46E5?style=for-the-badge" alt="Architecture" /> <img src="https://img.shields.io/badge/Status-In_Development-F59E0B?style=for-the-badge" alt="Status" /> </p>

<p> <a href="#-overview">Overview</a> • <a href="#-key-features">Features</a> • <a href="#-architecture">Architecture</a> • <a href="#-screenshots">Screenshots</a> • <a href="#-roadmap">Roadmap</a> • <a href="#-getting-started">Getting Started</a> </p> </div>

<hr />

<h2 id="-overview">📖 Overview</h2> <p> <strong>DocuMind</strong> turns dense documents into clear, verifiable insights. Designed around a clean mobile interface and explicit state-machine architecture, it guides users smoothly through three core flows: <strong>uploading a document</strong>, <strong>reviewing an AI-generated summary</strong>, and <strong>chatting with the document via grounded Q&A (RAG)</strong>. </p> <p> Every answer links back to the exact source page where the information originated—so users can verify facts instead of blindly trusting AI outputs. </p>

<h2 id="-key-features">✨ Key Features</h2>

<table> <tr> <td width="50%" valign="top"> <h3>📤 Stage-Driven Upload Pipeline</h3> <p> Tracks the full upload lifecycle using an explicit <code>UploadStage</code> enum state machine (<code>fileSelected</code> → <code>uploading</code> → <code>processing</code> → <code>success</code> / <code>error</code>). Keeps UI widgets dumb by delegating visual state mapping to <code>statusForStep</code>. </p> </td> <td width="50%" valign="top"> <h3>📄 Document Summary & Smart Loading</h3> <p> Dedicated module presenting executive summaries, key takeaways, and document metadata. Uses <strong>Skeletonizer</strong> during loading states to preserve layout stability while keeping live progress indicators responsive. </p> </td> </tr> <tr> <td width="50%" valign="top"> <h3>💬 Grounded Q&A (Chat)</h3> <p> Independent chat feature with an empty state of suggested prompts, conversational history, and typing states. Displays clickable page citation chips (e.g., <code>p. 12</code>, <code>p. 14</code>) right beneath AI answers. </p> </td> <td width="50%" valign="top"> <h3>🔍 Shared Source Page View</h3> <p> Reusable citation viewer decoupled from both <code>summary</code> and <code>chat</code>. Highlights cited sections and allows instant jumping from chat references without circular dependencies. </p> </td> </tr> </table>

<h2 id="-architecture">🏗️ Architecture & Engineering Decisions</h2> <p> DocuMind follows a <strong>feature-first modular architecture</strong> so each workflow can evolve independently: </p>

lib/
├── core/
│   ├── theme/          # Design tokens, typography, and colors
│   ├── routing/        # App navigation
│   └── network/        # API client setup (Dio) & interceptors
├── shared/
│   ├── models/         # Document metadata & Citation models
│   └── widgets/        # SourcePageView & reusable UI components
└── features/
    ├── upload/         # UploadStage state machine, Cubit, views, widgets
    ├── summary/        # Summary Cubit, skeleton loading, takeaways UI
    └── chat/           # Chat Cubit, prompt suggestions, citation chips

<ul> <li><strong>Isolated State Management:</strong> Separate <code>Cubit</code> / <code>State</code> layers for <code>upload</code>, <code>summary</code>, and <code>chat</code>.</li> <li><strong>Status-Driven UI:</strong> Presentational components like <code>StepTile</code> react strictly to mapped states (<code>pending</code>, <code>active</code>, <code>completed</code>, <code>failed</code>).</li> <li><strong>Security-First AI Integration:</strong> Backend-mediated RAG design keeps API keys, PDF chunking, and LLM calls completely off the client.</li> </ul>

<h2>🛠️ Tech Stack</h2> <p> <img src="https://img.shields.io/badge/flutter_bloc-02569B?style=flat-square&logo=flutter&logoColor=white" alt="flutter_bloc" /> <img src="https://img.shields.io/badge/skeletonizer-6C63FF?style=flat-square" alt="skeletonizer" /> <img src="https://img.shields.io/badge/dio_(planned)-009688?style=flat-square" alt="dio" /> <img src="https://img.shields.io/badge/file_picker_(planned)-4CAF50?style=flat-square" alt="file_picker" /> </p>

<h2 id="-screenshots">📱 Screenshots</h2> <div align="center"> <table> <thead> <tr> <th align="center">Summary Ready</th> <th align="center">Summary Loading</th> <th align="center">Chat Start</th> <th align="center">Chat & Citations</th> <th align="center">Source Page</th> </tr> </thead> <tbody> <tr> <td align="center"><code>08_summary.jpg</code></td> <td align="center"><code>09_summary_loading.png</code></td> <td align="center"><code>10_chat_start.png</code></td> <td align="center"><code>11_chat_answer.png</code></td> <td align="center"><code>12_source_page.png</code></td> </tr> </tbody> </table> <p><sub><em>Add your images inside <code>assets/screenshots/</code> and replace the text cells above with <code><img src="assets/screenshots/..." width="180" /></code>.</em></sub></p> </div>

<h2 id="-roadmap">🗺️ Roadmap</h2> <ul> <li>✅ Modular architecture design (<code>upload</code>, <code>summary</code>, <code>chat</code>, <code>shared</code>)</li> <li>✅ <code>UploadStage</code> state machine & <code>StepTile</code> status mapping</li> <li>✅ Core UI flows for Summary, Skeleton Loading, Chat, and Source Page</li> <li>⬜ Wire <code>Upload</code>, <code>Summary</code>, and <code>Chat</code> Cubits with mock repositories</li> <li>⬜ Integrate live multipart file upload with <code>dio</code> & error recovery</li> <li>⬜ Connect backend RAG & summarization endpoints</li> <li>⬜ Upgrade <code>SourcePageView</code> with real PDF rendering & highlight overlays</li> </ul>

<h2 id="-getting-started">🚀 Getting Started</h2>

# Clone the repository
git clone https://github.com/radwaadel17/documind.git

# Navigate into the project directory
cd documind

# Install dependencies
flutter pub get

# Run the app
flutter run

<hr />

<div align="center"> <p>Licensed under the <a href="LICENSE">MIT License</a>.</p> <p><strong>Built with ❤️ by <a href="https://github.com/radwaadel17">Radwa Adel</a></strong> — Flutter Developer & UI/UX Designer</p> </div>