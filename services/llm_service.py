import requests
import os

class LLMService:
    def __init__(self):
        self.model = os.getenv("LLM_MODEL", "llama3:8b")
        self.temperature = float(os.getenv("LLM_TEMPERATURE", 0.7))
        self.max_tokens = int(os.getenv("LLM_MAX_TOKENS", 1000))
        self.timeout = int(os.getenv("LLM_TIMEOUT", 120))

        if os.getenv("DOCKER_ENV"):
            self.base_url = "http://host.docker.internal:11434"
        else:
            self.base_url = os.getenv("LLM_BASE_URL", "http://localhost:11434")

    def generate(self, prompt: str) -> str:
        response = requests.post(
            f"{self.base_url}/api/generate",
            json={
                "model": self.model,
                "prompt": prompt,
                "stream": False,
                "options": {
                    "temperature": self.temperature,
                    "num_predict": self.max_tokens
                }
            },
            timeout=self.timeout
        )

        if response.status_code != 200:
            raise Exception(f"LLM call failed: {response.text}")

        return response.json()["response"]
