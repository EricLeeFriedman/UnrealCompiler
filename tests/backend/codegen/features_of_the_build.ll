; A function that says nothing of the processor's features has those of every build, SSE4.2 and popcnt. One that names its own has only those.
; (popcnt; pshufb)
; bytes 1: f3480fb8c9
; bytes 1: 660f3800
target triple = "x86_64-pc-windows-msvc"
declare i64 @llvm.ctpop.i64(i64)
define i64 @build(i64 %x) noinline {
  %n = call i64 @llvm.ctpop.i64(i64 %x)
  ret i64 %n
}
define i64 @oldest(i64 %x) noinline "target-features"="+sse2" {
  %n = call i64 @llvm.ctpop.i64(i64 %x)
  ret i64 %n
}
define <16 x i8> @turned(<16 x i8> %x) noinline {
  %y = shufflevector <16 x i8> %x, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  ret <16 x i8> %y
}
define <16 x i8> @turned_oldest(<16 x i8> %x) noinline #0 {
  %y = shufflevector <16 x i8> %x, <16 x i8> poison, <16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  ret <16 x i8> %y
}
define i32 @main() {
  %a = call i64 @build(i64 -4)
  %b = call i64 @oldest(i64 -4)
  %v = call <16 x i8> @turned(<16 x i8> <i8 0, i8 1, i8 2, i8 3, i8 4, i8 5, i8 6, i8 7, i8 8, i8 9, i8 10, i8 11, i8 12, i8 13, i8 14, i8 15>)
  %w = call <16 x i8> @turned_oldest(<16 x i8> %v)
  %l = extractelement <16 x i8> %w, i32 5
  %f = extractelement <16 x i8> %v, i32 5
  %l64 = zext i8 %l to i64
  %f64 = zext i8 %f to i64
  %s = add i64 %a, %b
  %t = add i64 %l64, %f64
  %u = add i64 %s, %t
  %c = icmp eq i64 %u, 139
  %e = select i1 %c, i32 0, i32 1
  ret i32 %e
}
attributes #0 = { noinline "target-features"="+sse2" }
