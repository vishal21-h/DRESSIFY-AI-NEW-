import os
from openai import OpenAI

# Read API key from the environment for safety
api_key = os.getenv("OPENAI_API_KEY")
if not api_key:
    raise SystemExit("Set the OPENAI_API_KEY environment variable before running this script.")

client = OpenAI(api_key=api_key)

completion = client.chat.completions.create(
    model="gpt-3.5-turbo",
    messages=[
        {"role": "user", "content": "Tell me a programmer joke."}
    ],
)

print(completion.choices[0].message.content)

GET http://localhost:5000/  → Returns status (no 404)
POST http://localhost:5000/chat → Still works for chatting