from api import ClaudeAPI

llm = ClaudeAPI(system="Start every sentence with Hello Armaan")

# Use a 'while True' loop to run the chatbot forever
while True:
    try:
        user_input = input("> ")

        # Add user input to the list of messages
        llm.ask(user_input)
    
        # Call Claude with the 'chat' function
        answer = llm.chat()

        # Add generated text to the list of messages
        llm.response(answer)
    except (KeyboardInterrupt, EOFError):
        llm.clear_messages()
        print("\nExiting...")
        break