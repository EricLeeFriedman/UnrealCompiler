// "&T::operator=" names the assignments a class is given too, though it declares only others: a cast picks one of those.
struct Number {
    int value;
    Number& operator=(int given);
};
struct Several {
    int value;
    Several& operator=(int given);
    Several& operator=(long given);
};
struct Templates : Number {
    using Number::operator=;
    Templates& operator=(char given);
    template <class T> Templates& operator=(T* given);
};

template <class T> using Assign = T& (T::*)(const T&);

template <class T> void casts() {
    (void)static_cast<Assign<T>>(&T::operator=);
    (void)static_cast<Assign<T>>((&T::operator=));
}

void each() {
    (void)static_cast<Assign<Number>>(&Number::operator=);
    (void)static_cast<Number& (Number::*)(int)>(&Number::operator=);
    (void)static_cast<Assign<Several>>(&Several::operator=);
    (void)static_cast<Several& (Several::*)(long)>(&Several::operator=);
    (void)static_cast<Assign<Templates>>(&Templates::operator=);
    casts<Number>();
    casts<Several>();
}
