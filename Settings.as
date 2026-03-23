// Configuraciones expuestas al usuario en el menú de Openplanet (F3 -> Settings)

bool g_enabled = false;

// Variable de estado oculta. Guarda en el disco duro si dejaste la ventana abierta o cerrada,
// pero sin generar opciones innecesarias en el menú de ajustes para el usuario.

bool g_windowOpen = false;