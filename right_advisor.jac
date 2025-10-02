import from  byllm.llm {Model}

# Scale-agnostic LLM model
glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

def ask_model(prompt: str) -> str by llm();

walker RightsAdvisor {
    has user_input: str;
    has mode: str = "normal";  # "normal" or "genz"
    can start with `root entry;
}

with entry:__main__ {
    # Normal human rights scenarios
    root spawn RightsAdvisor("I was denied admission to a school because of my gender. What should I do?");
    root spawn RightsAdvisor("My employer refuses to pay me overtime. Which rights apply?");
    # Gen Z Civic Scenario Mode
    root spawn RightsAdvisor("Can we protest against school fees in front of the county offices?", "genz");
    root spawn RightsAdvisor("Police are dispersing a peaceful demonstration with tear gas. What are our rights?", "genz");
    root spawn RightsAdvisor("Can my school punish me for participating in a civic demonstration?", "genz");
}
