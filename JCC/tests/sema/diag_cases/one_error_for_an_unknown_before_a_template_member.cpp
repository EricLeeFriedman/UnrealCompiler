struct IFace {};
void a(int x) { Missing::Get()->Find<IFace>(x); }  // error
