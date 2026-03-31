#### 🚀 Local AI Project Development with OpenVINO, Qwen3-Coder, and Continue Agent

This repository shows how to develop AI projects locally using OpenVINO, Qwen3-Coder, and the Continue AI agent in Visual Studio Code. It walks you through installing everything, configuring the tools, serving models locally, and even working offline with large language models.

OpenVINO is Intel’s toolkit for running AI models efficiently on Intel hardware like CPUs, GPUs, and NPUs. It takes models and optimizes them into a format called Intermediate Representation, or IR, which uses less memory and runs faster while keeping good accuracy. This makes it possible to run models like Qwen3-Coder entirely on your own machine instead of relying on cloud APIs. Using OpenVINO, you get smooth AI inference on Intel GPUs and Arc graphics, smaller models with INT4 quantization, and an easy way to serve models using OpenVINO Model Server, or OVMS. Everything runs locally, so your data never leaves your machine.

For demonstration, we created a Next.js 14 project with TypeScript and Bootstrap 5 installed via npm, including both Bootstrap and Popper.js. Once the dependencies are installed, the project can be worked on entirely offline. You can generate UI components, pages, and code with Qwen3-Coder through Continue which is an open-source AI code agent, and it all works locally without internet. As an example, we created a navigation bar with a ‘Sign In’ modal and a page that displays random images from the Picsum API, with the generated files organized into their proper folders.

Using this setup, you can experiment with tool-enabled AI coding entirely on your own machine, exploring the features of Continue and OpenVINO while keeping everything offline and secure.

#### 👉 Links & Resources

- [OpenVINO](https://docs.openvino.ai/2026/index.html)  
- [Qwen3-Coder-30B-A3B-Instruct-int4-ov](https://huggingface.co/OpenVINO/Qwen3-Coder-30B-A3B-Instruct-int4-ov)  
- [ovms_windows_python_on.zip
](https://github.com/openvinotoolkit/model_server/releases)  


---
### Downloads

Artifacts required to run this project locally: the **OpenVINO IR model** (chat + tokenizer) from Hugging Face, and the **OpenVINO Model Server** Windows bundle used by `start_ovms.bat`.

- 📁 **model/Qwen3-Coder-30B-A3B-Instruct-int4-ov/** — OpenVINO IR, tokenizer, and configs (pull the full repo or use `huggingface-cli download` / `start_ovms.bat`).  
  - [Hugging Face — OpenVINO/Qwen3-Coder-30B-A3B-Instruct-int4-ov](https://huggingface.co/OpenVINO/Qwen3-Coder-30B-A3B-Instruct-int4-ov)

- 📁 **ovms/** — OVMS runtime for Windows (extract the zip so `ovms\` sits next to `start_ovms.bat`).  
  - [ovms_windows_python_on.zip (v2026.0)](https://github.com/openvinotoolkit/model_server/releases/download/v2026.0/ovms_windows_python_on.zip)


#### 🚀 Clone and Run

```bash
# Clone the repository
git clone https://github.com/Ashot72/openvino-continue-qwen3-local-llm
cd openvino-continue-qwen3-local-llm

# Run
start_ovms.bat
```

📺 **Video** [Watch on YouTube](https://youtu.be/4dHmb71w8O4) 