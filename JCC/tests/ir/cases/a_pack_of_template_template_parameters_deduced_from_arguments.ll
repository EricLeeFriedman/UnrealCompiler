target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$count@US@@$01@@YAHU?$S@$01@@@Z"(i8 %t0)
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 1, i1 false)
  %t2 = load i8, ptr %m1, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  %t3 = load i32, ptr %m2, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m3, i8 0, i64 1, i1 false)
  %t4 = load i8, ptr %m3, align 1
  %t5 = call i32 @"??$count@US@@UR@@U1@$02@@YAHU?$S@$02@@U?$R@$02@@0@Z"(i8 %t4, i32 %t3, i8 %t2)
  %t6 = add nsw i32 %t1, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$count@US@@$01@@YAHU?$S@$01@@@Z"(i8 %a0) comdat {
L0:
  %v29 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v29, align 1
  %t0 = sext i32 100 to i64
  %t1 = mul i64 1, %t0
  %t2 = sext i32 2 to i64
  %t3 = add i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$count@US@@$01@@YAHU?$S@$01@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@US@@UR@@U1@$02@@YAHU?$S@$02@@U?$R@$02@@0@Z"(i8 %a0, i32 %a1, i8 %a2) comdat {
L0:
  %v29 = alloca [1 x i8], align 1
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v29, align 1
  store i32 %a1, ptr %v30, align 4
  store i8 %a2, ptr %v31, align 1
  %t0 = sext i32 100 to i64
  %t1 = mul i64 3, %t0
  %t2 = sext i32 3 to i64
  %t3 = add i64 %t1, %t2
  %t4 = trunc i64 %t3 to i32
  ret i32 %t4
}

$"??$count@US@@UR@@U1@$02@@YAHU?$S@$02@@U?$R@$02@@0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

