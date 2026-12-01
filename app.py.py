import ollama

response = ollama.chat(
    model="qwen2.5-coder:0.5b",
    messages=[
        {
            "role": "user",
            "content": "Write a simple Python program to calculate Fibonacci number?"
        }
    ]
)

print(response.message.content)
