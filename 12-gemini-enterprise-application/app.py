# Create Your First Gemini Enterprise Application — app skeleton.
#
# The Gemini Enterprise idea, recreated as code:
#   1. Unified search — search a local document set for relevant passages.
#   2. Researcher agent — Gemini expands the query into sub-questions.
#   3. Summarizer agent — Gemini turns the retrieved passages into an answer.
#
# Requires: pip install google-generativeai
# Auth: set GEMINI_API_KEY as an environment variable — never commit a key.


import os

import google.generativeai as genai

genai.configure(api_key=os.environ["GEMINI_API_KEY"])

MODEL = "gemini-2.0-flash"

# A tiny stand-in document set (in Gemini Enterprise this is your
# connected enterprise data).
DOCUMENTS = [
    "The campus hackathon runs on 18 October 2027 and has a prize pool of six lakh rupees.",
    "Teams of 2 to 4 students may register; cross-college teams are allowed.",
    "The offline finals are a 24-hour build at Anna University, Chennai.",
]


def unified_search(query: str, documents: list) -> list:
    '''Keyword search over the document set (stand-in for enterprise search).'''
    query_words = set(query.lower().split())
    scored = []
    for doc in documents:
        score = len(query_words & set(doc.lower().split()))
        if score:
            scored.append((score, doc))
    scored.sort(reverse=True)
    return [doc for _, doc in scored]


def researcher_agent(query: str) -> list:
    '''Gemini expands one question into sub-questions (deep-research style).'''
    model = genai.GenerativeModel(MODEL)
    prompt = (
        "Break this research question into 3 short sub-questions, one per line.\n"
        f"Question: {query}"
    )
    return model.generate_content(prompt).text.splitlines()


def summarizer_agent(query: str, passages: list) -> str:
    '''Gemini answers from the retrieved passages only.'''
    model = genai.GenerativeModel(MODEL)
    context = "\n".join(f"- {p}" for p in passages)
    prompt = (
        "Answer the question using ONLY the context below. "
        "If the context does not contain the answer, say so.\n"
        f"Question: {query}\nContext:\n{context}"
    )
    return model.generate_content(prompt).text


if __name__ == "__main__":
    question = "When is the campus hackathon and what is the prize pool?"
    print("Sub-questions (researcher agent):")
    for sub in researcher_agent(question):
        print(" -", sub)
    passages = unified_search(question, DOCUMENTS)
    print("\nAnswer (summarizer agent):")
    print(summarizer_agent(question, passages))
