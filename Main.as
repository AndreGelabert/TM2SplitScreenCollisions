// --- PERSISTENCE (Native Openplanet Settings) ---

[Setting name="Enable Collisions by default"]

bool g_enabled = false;

[Setting name="Show Window"]

bool g_windowOpen = false;

// Handle to track the current rules object in memory
CTrackManiaRaceRules@ g_lastRulesHandle = null;

void RenderMenu() {
    // Añadimos color naranja (\$F90), el icono de carretera (Icons::Road) y reseteamos el formato (\$z)
    if (UI::MenuItem("\\$F90" + Icons::Slideshare + "\\$z SplitScreen Collisions Enabler", "", g_windowOpen)) {
        g_windowOpen =!g_windowOpen;
    }
}

void Render() {
    if (!g_windowOpen) return;

    // Añadimos el icono de engranaje (Icons::Cog) directamente al título de la ventana
    UI::Begin(Icons::Cog + " SplitScreen Collisions Control", g_windowOpen, UI::WindowFlags::AlwaysAutoResize);
    
    UI::Text("Collisions Configuration");
    g_enabled = UI::Checkbox("Enable", g_enabled);

    UI::Separator();

    auto app = cast<CTrackMania>(GetApp());
    if (app!is null && app.PlaygroundScript!is null) {
        UI::Text("Engine status: CONNECTED");
        
        auto rules = cast<CTrackManiaRaceRules>(app.PlaygroundScript);
        if (rules!is null) {
            UI::Text("Actual physical state: " + (rules.EnableCollisions? "Solid" : "Ghost"));
        }
    } else {
        UI::Text("Engine status: Waiting track...");
    }

    UI::Separator();
    UI::TextDisabled("Collisions will be enabled automatically");
    UI::TextDisabled("when loading or restarting the track.");

    UI::End();
}

/**
 * EFFICIENCY OPTIMIZATION:
 * We compare object handles (@). This is the fastest way to know
 * if the game changed the "Playground" (Restart or new map).
 */
void Update(float dt) {
    auto app = cast<CTrackMania>(GetApp());
    if (app is null) return;

    // Try to get current rules
    auto currentRules = cast<CTrackManiaRaceRules>(app.PlaygroundScript);

    // If not in a race, clear the handle and exit
    if (currentRules is null) {
        @g_lastRulesHandle = null;
        return;
    }

    // ACTIVATION LOGIC:

    // We compare if the handle is DIFFERENT from the last one we processed

    // OR if the internal value doesn't match the user's setting.

    if (@currentRules != @g_lastRulesHandle || currentRules.EnableCollisions != g_enabled) {

        

        // Apply change

        currentRules.EnableCollisions = g_enabled;

        

        // Store the handle to avoid re-processing every frame

        @g_lastRulesHandle = @currentRules;

    }

}