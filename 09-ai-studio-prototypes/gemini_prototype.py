# AI-powered prototypes with Gemini (Google AI Studio).
#
# Requires: pip install google-generativeai
# Auth: set GEMINI_API_KEY as an environment variable — never commit a key.


import os

import google.generativeai as genai

genai.configure(api_key=os.environ["GEMINI_API_KEY"])

MODEL = "gemini-2.0-flash"


def generate_text(prompt: str) -> str:
    '''Plain text generation.'''
    model = genai.GenerativeModel(MODEL)
    response = model.generate_content(prompt)
    print(response.text)
    return response.text


def analyse_image(image_path: str, prompt: str) -> str:
    '''Multimodal analysis: ask Gemini about an image file.'''
    model = genai.GenerativeModel(MODEL)
    image = {"mime_type": "image/png", "data": open(image_path, "rb").read()}
    response = model.generate_content([prompt, image])
    print(response.text)
    return response.text


def chat_prototype() -> None:
    '''A short multi-turn chat, as prototyped in AI Studio.'''
    model = genai.GenerativeModel(MODEL)
    chat = model.start_chat(history=[])
    for message in [
        "Give me three ideas for a campus hackathon app.",
        "Expand the second idea into a one-paragraph pitch.",
    ]:
        print(f"> {message}")
        print(chat.send_message(message).text)


if __name__ == "__main__":
    generate_text("Explain what Google AI Studio is in two sentences.")
    chat_prototype()
    # analyse_image("photo.png", "Describe what is in this image.")
