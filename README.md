# Smart Receipt Scanner App 📱🧾

A high-performance, cross-platform mobile application built with Flutter to automate expense tracking by extracting key financial information from physical receipts.

## 🚀 Key Features
* **Automated Data Extraction:** Integration with Google ML Kit OCR to capture and parse merchant names, transactions dates, and final amounts.
* **Reactive State Management:** Utilizes GetX for seamless routing and predictable architecture workflows.
* **Persistent Local Storage:** Implements Drift (SQLite) for rapid, offline-first data querying, editing, and record tracking.
* **Performance Tuning:** Optimized database schemas to support quick data entry and responsive filtering layout blocks.

## 🛠️ Tech Stack & Architecture
* **Frontend:** Flutter & Dart (Cross-Platform iOS/Android support)
* **State Management:** GetX
* **Database:** Drift / SQLite
* **Machine Learning / Vision:** Google ML Kit Text Recognition API

## 📦 System Architecture Workflow
1. **Capture:** User captures an image of a receipt using the device camera.
2. **Process:** Google ML Kit processes the canvas frame to analyze text layout bounds.
3. **Parse:** Core application logic filters dates, pricing integers, and strings.
4. **Persist:** Structured parameters write locally directly to the Drift database framework.

