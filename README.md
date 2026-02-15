# AI Resume Critiquer 🤖

[ภาษาไทย](#ภาษาไทย) | [English](#english)

---

## ภาษาไทย

AI Resume Critiquer เป็นเครื่องมือช่วยวิเคราะห์และติชม Resume (เรซูเม่) ของคุณโดยใช้พลังของ AI (LLM) เพื่อให้คำแนะนำที่เจาะจงตามสายงานที่คุณต้องการ ช่วยเพิ่มโอกาสในการได้งานและพัฒนาการเขียนเรซูเม่ให้เป็นมืออาชีพมากขึ้น

### ✨ คุณสมบัติเด่น
- **วิเคราะห์ตามสายงาน**: สามารถระบุตำแหน่งงานที่ต้องการ (Job Role) เพื่อได้รับการวิเคราะห์ที่ตรงประเด็นมากขึ้น
- **ผลลัพธ์ที่เป็นระบบ**: ให้ Feedback แบ่งเป็นหัวข้อชัดเจน เช่น ความชัดเจนของเนื้อหา (Content Clarity), การนำเสนอทักษะ (Skills Presentation), และคำแนะนำเพื่อการปรับปรุง
- **ทำงานแบบ Local**: ใช้ Ollama ในรานโมเดล AI ในเครื่องของคุณเอง เพื่อความเป็นส่วนตัวของข้อมูล

### 🛠️ Tech Stack
- **Frontend**: [Streamlit](https://streamlit.io/) (Python Framework สำหรับสร้าง Web App)
- **AI Engine**: [Ollama](https://ollama.com/) (รันโมเดล `llama3:8b`)
- **PDF Processing**: `PyPDF2`

---

### 🚀 วิธีการติดตั้งและเริ่มใช้งาน

คุณสามารถเลือกใช้งานได้ 2 วิธี: แบบรันบนเครื่องโดยตรง (Native) หรือใช้ Docker

#### Prerequisites
1. ติดตั้ง [Ollama](https://ollama.com/) และรันไว้ในเครื่อง
2. ติดตั้ง Python 3.9+ หรือ Docker (เลือกอย่างใดอย่างหนึ่ง)

#### วิธีที่ 1: รันบนเครื่องโดยตรง (Native)

1. **ดาวน์โหลดโมเดล**:
   ```bash
   ollama pull llama3:8b
   ```

2. **ติดตั้ง Dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

3. **รันแอปพลิเคชัน**:
   ```bash
   streamlit run main.py
   ```

#### วิธีที่ 2: รันผ่าน Docker

เราเตรียม `Makefile` และ `docker-compose.yml` ไว้ให้แล้วเพื่อให้เริ่มใช้งานได้ง่ายที่สุด

1. **Setup และโหลดโมเดลเข้า Docker VM**:
   ```bash
   make setup-docker
   ```

2. **เริ่มทำงาน**:
   ```bash
   make up-docker
   ```
   แอปพลิเคชันจะพร้อมใช้งานที่ [http://localhost:8501](http://localhost:8501)

---

### 📖 วิธีใช้งาน
1. เปิดแอปพลิเคชันผ่าน Browser
2. อัปโหลดไฟล์ Resume (PDF หรือ TXT)
3. (ระบุเพิ่มเติม) ใส่ชื่อตำแหน่งงานที่คุณกำลังสนใจ
4. กดปุ่ม **"Analyze Resume"** เพื่อเริ่มการวิเคราะห์
5. รอรับผลตอบรับจาก AI และนำไปพัฒนาเรซูเม่ของคุณได้ทันที!

---

## English

AI Resume Critiquer is an AI-powered tool designed to analyze and provide feedback on your resume using Large Language Models (LLM). It offers tailored suggestions based on your target job role, helping you improve your professional profile and increase your chances of getting hired.

### ✨ Key Features
- **Job-Specific Analysis**: Specify your target job role to receive more relevant and precise feedback.
- **Structured Feedback**: Get organized results categorized by Content Clarity, Skills Presentation, and actionable improvements.
- **Local Execution**: Powered by Ollama to run AI models locally on your machine, ensuring data privacy.

### 🛠️ Tech Stack
- **Frontend**: [Streamlit](https://streamlit.io/)
- **AI Engine**: [Ollama](https://ollama.com/) (Running `llama3:8b`)
- **PDF Processing**: `PyPDF2`

---

### � Getting Started

You can run the application in two ways: Native (directly on your machine) or via Docker.

#### Prerequisites
1. Install [Ollama](https://ollama.com/) and ensure it is running.
2. Install Python 3.9+ or Docker (choose one).

#### Option 1: Native Installation

1. **Pull the Model**:
   ```bash
   ollama pull llama3:8b
   ```

2. **Install Dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

3. **Run the App**:
   ```bash
   streamlit run main.py
   ```

#### Option 2: Run via Docker

We provide a `Makefile` and `docker-compose.yml` for an easy setup.

1. **Setup and Pull Model to Docker VM**:
   ```bash
   make setup-docker
   ```

2. **Start the System**:
   ```bash
   make up-docker
   ```
   The application will be available at [http://localhost:8501](http://localhost:8501)

---

### 📖 How to Use
1. Open the application in your browser.
2. Upload your resume (PDF or TXT).
3. (Optional) Enter the job role you are targeting.
4. Click **"Analyze Resume"** to start the analysis.
5. Review the AI feedback and enhance your resume!

---

## �📝 License
This project is for educational and AI demonstration purposes.
