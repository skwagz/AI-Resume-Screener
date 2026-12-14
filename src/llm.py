from langchain_groq import ChatGroq
from src.config import GROQ_API_KEY, MODEL

def get_llm():
    if not GROQ_API_KEY:
        raise RuntimeError("GROQ_API_KEY is not set. Please set it in your environment variables.")
    return ChatGroq(api_key=GROQ_API_KEY, model=MODEL, temperature = 0)