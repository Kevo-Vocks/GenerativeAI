
impl RightsAdvisor.start {
    print("👩‍💻 User Scenario:", self.user_input);

    # Adjust prompt based on mode
    if self.mode == "genz" {
        # Add civic engagement / protest context
        full_prompt = "You are an AI assistant helping Kenyan youth (Gen Z) understand their constitutional rights in civic engagement. Given the following scenario, provide guidance according to the Constitution of Kenya and human rights law: " + self.user_input;
    } else {
        # Normal human rights mode
        full_prompt = "Given the following scenario, provide guidance according to the Constitution of Kenya and human rights law: " + self.user_input;
    }

    response = ask_model(full_prompt);
    print("🤖 Human Rights Advice:", response);
    disengage;
}
