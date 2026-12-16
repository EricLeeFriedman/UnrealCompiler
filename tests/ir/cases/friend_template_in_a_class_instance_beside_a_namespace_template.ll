target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [2 x i8], align 2
  %v38 = alloca [2 x i8], align 2
  call void @llvm.memset.p0.i64(ptr align 2 %v37, i8 0, i64 2, i1 false)
  store i16 97, ptr %v37, align 2
  call void @llvm.memset.p0.i64(ptr align 2 %v38, i8 0, i64 2, i1 false)
  %t0 = trunc i32 5 to i16
  store i16 %t0, ptr %v38, align 2
  %t1 = call i32 @"??$convert_to@H@@YAHAEBU?$Wrapped@_W@@@Z"(ptr %v37)
  %t2 = call i32 @"??$scaled@H@@YAHAEBU?$Wrapped@F@@H@Z"(ptr %v38, i32 3)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$convert_to@H@@YAHAEBU?$Wrapped@_W@@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = zext i16 %t1 to i32
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"??$convert_to@H@@YAHAEBU?$Wrapped@_W@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$scaled@H@@YAHAEBU?$Wrapped@F@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = sext i16 %t1 to i32
  %t3 = load i32, ptr %v21, align 4
  %t4 = mul nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$scaled@H@@YAHAEBU?$Wrapped@F@@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

