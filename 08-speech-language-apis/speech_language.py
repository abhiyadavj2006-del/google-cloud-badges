# Speech and Language Solutions with pre-trained APIs.
#
# Requires: pip install google-cloud-speech google-cloud-texttospeech google-cloud-translate
# Auth: Application Default Credentials (gcloud auth application-default login).
# Audio/text files are placeholders — supply your own files when running.


import os

from google.cloud import speech
from google.cloud import texttospeech
from google.cloud import translate_v2 as translate

AUDIO_FILE = os.environ.get("AUDIO_FILE", "sample.wav")
OUTPUT_MP3 = os.environ.get("OUTPUT_MP3", "output.mp3")


def transcribe_audio(path: str) -> str:
    '''Transcribe a local audio file with Speech-to-Text.'''
    client = speech.SpeechClient()
    with open(path, "rb") as audio_file:
        content = audio_file.read()
    audio = speech.RecognitionAudio(content=content)
    config = speech.RecognitionConfig(
        encoding=speech.RecognitionConfig.AudioEncoding.LINEAR16,
        sample_rate_hertz=16000,
        language_code="en-US",
    )
    response = client.recognize(config=config, audio=audio)
    transcript = " ".join(
        result.alternatives[0].transcript for result in response.results
    )
    print("Transcript:", transcript)
    return transcript


def synthesize_speech(text: str, output_path: str) -> None:
    '''Synthesize speech from text with Text-to-Speech.'''
    client = texttospeech.TextToSpeechClient()
    synthesis_input = texttospeech.SynthesisInput(text=text)
    voice = texttospeech.VoiceSelectionParams(
        language_code="en-US",
        ssml_gender=texttospeech.SsmlVoiceGender.NEUTRAL,
    )
    audio_config = texttospeech.AudioConfig(
        audio_encoding=texttospeech.AudioEncoding.MP3
    )
    response = client.synthesize_speech(
        input=synthesis_input, voice=voice, audio_config=audio_config
    )
    with open(output_path, "wb") as out:
        out.write(response.audio_content)
    print(f"Audio written to {output_path}")


def translate_text(text: str, target_language: str = "hi") -> str:
    '''Translate text with the Translation API.'''
    client = translate.Client()
    result = client.translate(text, target_language=target_language)
    print(f"Translated ({target_language}):", result["translatedText"])
    return result["translatedText"]


if __name__ == "__main__":
    text = transcribe_audio(AUDIO_FILE)
    synthesize_speech(text or "Hello from Google Cloud", OUTPUT_MP3)
    translate_text("Hello, welcome to Google Cloud", target_language="hi")
