<div align="center">

DocuMind

<p> <strong>AI-powered document intelligence built with Flutter.</strong><br /> Upload PDFs, generate structured summaries, and ask grounded questions backed by page-level source citations. </p>

<p> <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" /> <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" /> <img src="https://img.shields.io/badge/BLoC%20%2F%20Cubit-00A8E8?style=for-the-badge&logo=flutter&logoColor=white" alt="BLoC / Cubit" /> <img src="https://img.shields.io/badge/Architecture-Feature--First-4F46E5?style=for-the-badge" alt="Architecture" /> <img src="https://img.shields.io/badge/Status-In%20Development-059669?style=for-the-badge" alt="Status" /> </p>

<p> <a href="#-overview">Overview</a> • <a href="#-key-features">Features</a> • <a href="#-architecture">Architecture</a> • <a href="#-roadmap">Roadmap</a> • <a href="#-getting-started">Getting Started</a> </p>

</div>

<hr />

📖 Overview

DocuMind is a mobile application designed to turn dense documents into actionable insights. It combines a clean, modern UI with explicit state-machine architecture to guide users through three core workflows:

Uploading a document with clear, stage-driven feedback.

Reviewing an AI-generated executive summary and key takeaways.

Chatting with the document via grounded Q&A (RAG), where every answer links back to the exact source page.

<br />

✨ Key Features

<table> <tr> <td width="50%" valign="top"> <h3>📤 Stage-Driven Upload Pipeline</h3> <p> Tracks the document lifecycle using an explicit <code>UploadStage</code> enum state machine (<code>fileSelected</code> → <code>uploading</code> → <code>processing</code> → <code>success</code> / <code>error</code>). Separates state-to-UI mapping (<code>statusForStep</code>) from rendering widgets (<code>StepTile</code>). </p> </td> <td width="50%" valign="top"> <h3>📄 Document Summary & Smart Loading</h3> <p> Dedicated feature presenting executive summaries, key takeaways, and document metadata. Uses <strong>Skeletonizer</strong> during loading states to preserve layout stability while keeping live progress indicators responsive. </p> </td> </tr> <tr> <td width="50%" valign="top"> <h3>💬 Grounded Q&A (Chat)</h3> <p> Independent chat module featuring an empty state with suggested prompts, conversational history, and typing indicators. Displays clickable page citation chips (e.g., <code>p. 12</code>, <code>p. 14</code>) directly beneath AI responses. </p> </td> <td width="50%" valign="top"> <h3>🔍 Shared Source Page View</h3> <p> Reusable citation viewer decoupled from both <code>summary</code> and <code>chat</code> features. Highlights cited passages and supports direct navigation from chat references to verify source context instantly. </p> </td> </tr> </table>

<br />

🏗️ Architecture

DocuMind follows a feature-first modular structure so each workflow stays isolated, testable, and free of circular dependencies:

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

<details> <summary><strong>Click to view key engineering decisions</strong></summary> <br /> <ul> <li><strong>Independent State Layers:</strong> Separate <code>Cubit</code> / <code>State</code> pairs for <code>Upload</code>, <code>Summary</code>, and <code>Chat</code>.</li> <li><strong>Dumb UI Widgets:</strong> Presentational widgets strictly react to mapped visual states (e.g., <code>pending</code>, <code>active</code>, <code>completed</code>, <code>failed</code>).</li> <li><strong>Security-First AI Integration:</strong> Planned backend-mediated RAG architecture keeps API keys, PDF chunking, and LLM calls off the client device.</li> </ul> </details>

<br />

🛠️ Tech Stack

<p> <img src="https://img.shields.io/badge/flutter_bloc-02569B?style=flat-square&logo=flutter&logoColor=white" alt="flutter_bloc" /> <img src="https://img.shields.io/badge/skeletonizer-6C63FF?style=flat-square" alt="skeletonizer" /> <img src="https://img.shields.io/badge/dio_(planned)-009688?style=flat-square" alt="dio" /> <img src="https://img.shields.io/badge/file_picker_(planned)-4CAF50?style=flat-square" alt="file_picker" /> </p>

<br />

🗺️ Roadmap

[x] Modular architecture design (upload, summary, chat, shared)

[x] UploadStage state machine & StepTile status mapping

[x] UI flows for Summary, Skeleton Loading, Chat, and Source Page

[ ] Wire Upload, Summary, and Chat Cubits with mock repositories

[ ] Integrate live multipart file upload with dio & error recovery

[ ] Connect backend RAG & summarization endpoints

[ ] Upgrade SourcePageView with real PDF rendering & bounding-box highlights

<br />

🚀 Getting Started

# Clone the repository
git clone https://github.com/radwaadel17/documind.git

# Navigate into the project directory
cd documind

# Install dependencies
flutter pub get

# Run the app
flutter run

<hr />

<div align="center"> <p>Licensed under the <a href="LICENSE">MIT License</a>.</p> <p><strong>Built by <a href="https://github.com/radwaadel17">Radwa Adel</a></strong> — Flutter Developer & UI/UX Designer</p> </div>