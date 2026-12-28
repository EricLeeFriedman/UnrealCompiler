target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v23 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr @"??$f@$00$01@@YA?AU?$R@$00@@U?$R@$01@@@Z", ptr %v23, align 8
  store ptr @"??$f@$00$02@@YA?AU?$R@$00@@U?$R@$02@@@Z", ptr %v25, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 1, %t0
  %t2 = add i64 %t1, 1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define linkonce_odr dso_local i8 @"??$f@$00$01@@YA?AU?$R@$00@@U?$R@$01@@@Z"(i16 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca [2 x i8], align 1
  store i16 %a0, ptr %v18, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$f@$00$01@@YA?AU?$R@$00@@U?$R@$01@@@Z" = comdat any

define linkonce_odr dso_local i8 @"??$f@$00$02@@YA?AU?$R@$00@@U?$R@$02@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

$"??$f@$00$02@@YA?AU?$R@$00@@U?$R@$02@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

