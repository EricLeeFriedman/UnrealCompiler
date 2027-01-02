class Editor;
struct S { Editor* e; };
void a(S& s) { s.e->GetTree(); }  // error
void b() { Editor::Make(); }  // error
