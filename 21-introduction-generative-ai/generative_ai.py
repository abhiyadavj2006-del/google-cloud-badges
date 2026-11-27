# Introduction to Generative AI — prompt-engineering patterns with Gemini.
#
# Requires: pip install google-generativeai
# Auth: set GEMINI_API_KEY as an environment variable — never commit a key.


import os

import google.generativeai as genai

genai.configure(api_key=os.environ["GEMINI_API_KEY"])

MODEL = "gemini-2.0-flash"


def ask(prompt: str) -> str:
    model = genai.GenerativeModel(MODEL)
    return model.generate_content(prompt).text


def zero_shot() -> str:
    '''Zero-shot: no examples, just the instruction.'''
    return ask("Classify this review as positive or negative: "
               "'The workshop was clear, practical and well paced.'")


def few_shot() -> str:
    '''Few-shot: give examples of the input/output pattern first.'''
    return ask(
        "Classify each review as Positive or Negative.\n"
        "Review: 'Loved the hands-on labs.' -> Positive\n"
        "Review: 'The audio kept cutting out.' -> Negative\n"
        "Review: 'Great mentor, but the slides were outdated.' -> "
    )


def chain_of_thought() -> str:
    '''Chain-of-thought: ask the model to reason step by step.'''
    return ask(
        "A team of 4 students must split 120 tasks. Two members take twice "
        "as many tasks as the other two. How many tasks does each member get? "
        "Think step by step."
    )


def role_prompt() -> str:
    '''Role prompting: set the persona before the task.'''
    return ask(
        "You are a friendly computer science tutor. Explain what an API is "
        "to a first-year student, using one real-life analogy."
    )


if __name__ == "__main__":
    print("Zero-shot:", zero_shot())
    print("Few-shot:", few_shot())
    print("Chain-of-thought:", chain_of_thought())
    print("Role prompt:", role_prompt())
