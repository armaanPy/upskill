from dotenv import load_dotenv
from anthropic import Anthropic
from anthropic.types import TextBlock, MessageParam
from typing import TypedDict, List, Optional
import time

load_dotenv()

# Use MessageParam from anthropic.types instead.
# class Message(TypedDict):
#     role: str
#     content: str

class ClaudeAPI:

    class NoTextInResponseException(ValueError):
        """Raises an error when no text is returned from the API response."""
    
    class AnthropicAPIUnreachableException(RuntimeError):
        """Raises an error when the Anthropic API cannot be reached."""

    def __init__(self, model="claude-haiku-4-5", system=None, temperature=0.40) -> None:
        self.client : Anthropic = Anthropic()
        self.model : str = model
        self.system : str | None = system
        self.temperature : float = temperature
        self.messages : List[MessageParam] = []

    def ask(self, text) -> None:
        user_message : MessageParam = {"role": "user", "content": text}
        self.messages.append(user_message)

    def response(self, text) -> None:
        assistant_message : MessageParam = {"role": "assistant", "content": text}
        self.messages.append(assistant_message)

    def chat(self) -> str:
        # Retry transient overloads (HTTP 529).
        max_attempts = 5
        for attempt in range(max_attempts):
            try:
                """
                Create a dict of params with all the fields, excluding system.
                If system exists (i.e. it was called in when the object was initialised), append it to params
                """
                params = {
                    "model": self.model,
                    "max_tokens": 1000,
                    "messages": self.messages,
                    "temperature": self.temperature
                }

                if self.system:
                    params["system"] = self.system

                with self.client.messages.stream(**params) as stream:
                    full : list[str] = []
                    for text in stream.text_stream:
                        print(text, end="", flush=True)
                        full.append(text)
                    print() # Newline after streaming
                    return "".join(full)

                # message = self.client.messages.create(**params)

                # for block in message.content:
                #     if isinstance(block, TextBlock):
                #         return block.text

                raise self.NoTextInResponseException(f"No text found in the message content. Please retry.")

            except Exception as exc:
                status_code = getattr(exc, "status_code", None)
                if status_code != 529 or attempt == max_attempts - 1:
                    raise
                sleep_seconds = 2 ** attempt
                time.sleep(sleep_seconds)

        raise self.AnthropicAPIUnreachableException(f"Anthropic API is unreachable at this moment. Please retry later.")


    def clear_messages(self):
        self.messages.clear()
