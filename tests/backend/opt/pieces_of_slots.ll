; Slots read as another type than was stored, copied in pieces, set by memset, and one that has to stay
; because it is read across the border of what was stored.
; count 1: = alloca
target triple = "x86_64-pc-windows-msvc"
@from = global [3 x i64] [i64 1, i64 2, i64 3]
@to = global [3 x i64] zeroinitializer

define i32 @main() {
  %f = alloca float
  %copy = alloca [24 x i8]
  %set = alloca { i32, i16, i8 }
  %flag = alloca i8
  %cross = alloca i64
  store float 1.0, ptr %f
  %bits = load i32, ptr %f
  %x1 = icmp eq i32 %bits, 1065353216
  call void @llvm.memcpy.p0.p0.i64(ptr %copy, ptr @from, i64 24, i1 false)
  %mid = getelementptr i8, ptr %copy, i64 8
  store i32 20, ptr %mid
  call void @llvm.memcpy.p0.p0.i64(ptr @to, ptr %copy, i64 24, i1 false)
  %p = getelementptr i8, ptr @to, i64 8
  %two = load i64, ptr %p
  %x2 = icmp eq i64 %two, 20
  call void @llvm.memset.p0.i64(ptr %set, i8 1, i64 8, i1 false)
  %h = getelementptr i8, ptr %set, i64 4
  %half = load i16, ptr %h
  %x3 = icmp eq i16 %half, 257
  store i1 true, ptr %flag
  %byte = load i8, ptr %flag
  %x4 = icmp eq i8 %byte, 1
  store i64 72623859790382856, ptr %cross
  %q = getelementptr i8, ptr %cross, i64 2
  %four = load i32, ptr %q
  %x5 = icmp eq i32 %four, 50595078
  %a = and i1 %x1, %x2
  %b = and i1 %x3, %x4
  %c = and i1 %a, %b
  %d = and i1 %c, %x5
  %r = select i1 %d, i32 0, i32 1
  ret i32 %r
}
declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)
