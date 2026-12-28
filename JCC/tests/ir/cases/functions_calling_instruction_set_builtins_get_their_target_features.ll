target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local <4 x i32> @"?Rounds@@YA?AT?$__vector@H$03@__clang@@T12@0@Z"(<4 x i32> %a0, <4 x i32> %a1) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+sha" {
L0:
  %v13 = alloca <4 x i32>, align 16
  %v14 = alloca <4 x i32>, align 16
  store <4 x i32> %a0, ptr %v13, align 1
  store <4 x i32> %a1, ptr %v14, align 1
  %t0 = load <4 x i32>, ptr %v13, align 1
  %t1 = load <4 x i32>, ptr %v14, align 1
  %t2 = call <4 x i32> @llvm.x86.sha1rnds4(<4 x i32> %t0, <4 x i32> %t1, i8 1)
  ret <4 x i32> %t2
}

define dso_local <2 x i64> @"?KeyAssist@@YA?AT__m128i@@T1@@Z"(<2 x i64> %a0) "target-features"="+cmov,+crc32,+cx16,+cx8,+fxsr,+mmx,+popcnt,+sse,+sse2,+sse3,+sse4.1,+sse4.2,+ssse3,+x87,+aes" {
L0:
  %v16 = alloca <2 x i64>, align 16
  store <2 x i64> %a0, ptr %v16, align 1
  %t0 = load <2 x i64>, ptr %v16, align 1
  %t1 = call <2 x i64> @llvm.x86.aesni.aeskeygenassist(<2 x i64> %t0, i8 1)
  ret <2 x i64> %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  ret i32 0
}

declare <4 x i32> @llvm.x86.sha1rnds4(<4 x i32>, <4 x i32>, i8)

declare <2 x i64> @llvm.x86.aesni.aeskeygenassist(<2 x i64>, i8)

