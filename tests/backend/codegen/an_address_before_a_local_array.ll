; An address some bytes before the start of a local array, as LLVM -O2 makes one for "a[i - 7]", and only used with what brings
; it back into the array. The array is the first in the frame, so that the address is before the frame's own variables.
target triple = "x86_64-pc-windows-msvc"

@picked = global i64 7
@seen = global [4 x double] [double 1.0, double 2.0, double 4.0, double 8.0]

define double @back(ptr %other, i1 %which, i64 %i) noinline {
  %a = alloca [8 x double], align 16
  %before = getelementptr i8, ptr %a, i64 -56
  %first = load volatile double, ptr @seen
  store double 3.0, ptr %a, align 16
  %from = select i1 %which, ptr %before, ptr %other
  %at = getelementptr double, ptr %from, i64 %i
  %v = load double, ptr %at, align 8
  %sum = fadd double %v, %first
  ret double %sum
}

define i64 @distance(i64 %x, i1 %which) noinline {
  %a = alloca [4 x i64], align 16
  store volatile i64 %x, ptr %a, align 16
  %before8 = getelementptr i8, ptr %a, i64 -8
  %before16 = getelementptr i8, ptr %a, i64 -16
  %b = select i1 %which, ptr %before8, ptr %before16
  %from = ptrtoint ptr %b to i64
  %to = ptrtoint ptr %a to i64
  %d = sub i64 %to, %from
  ret i64 %d
}

define i32 @main() {
  %i = load volatile i64, ptr @picked
  %v = call double @back(ptr @seen, i1 true, i64 %i)
  %w = call double @back(ptr @seen, i1 false, i64 2)
  %d8 = call i64 @distance(i64 1, i1 true)
  %d16 = call i64 @distance(i64 1, i1 false)
  %ok1 = fcmp oeq double %v, 4.0
  %ok2 = fcmp oeq double %w, 5.0
  %ok3 = icmp eq i64 %d8, 8
  %ok4 = icmp eq i64 %d16, 16
  %a1 = and i1 %ok1, %ok2
  %a2 = and i1 %ok3, %ok4
  %all = and i1 %a1, %a2
  %r = select i1 %all, i32 0, i32 1
  ret i32 %r
}
