import os
import requests

url = "https://api.perplexity.ai/chat/completions"
YOUR_API_KEY = os.environ.get('PERPLEXITYAI_API')

payload = {
    "model": "llama-3-sonar-small-32k-online",
    "messages": [
        {
            "role": "system",
            "content": "Be precise and concise."
        },
        {
            "role": "user",
            "content": "How many stars are there in our galaxy?"
        }
    ]
}
headers = {
    "accept": "application/json",
    "content-type": "application/json",
    "authorization": "Bearer "+YOUR_API_KEY
}

response = requests.post(url, json=payload, headers=headers)

print(response.text)
