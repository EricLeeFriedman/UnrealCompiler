// A parameter written with GNU's vector_size attribute is a vector: a vector argument fits it.
typedef int v2si __attribute__((vector_size(8)));
int plain(int __attribute__((vector_size(8))) v) { return v[0]; }
template <typename T>
T sized(T __attribute__((vector_size(2 * sizeof(T)))) v) { return v[0]; }
int use(v2si v) { return plain(v) + sized<int>(v) + sized(v); }
