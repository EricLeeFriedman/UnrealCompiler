target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = trunc i64 8 to i32
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = trunc i64 1 to i32
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = trunc i64 1 to i32
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = trunc i64 8 to i32
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = trunc i64 1 to i32
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = trunc i64 8 to i32
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = trunc i64 1 to i32
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = trunc i64 8 to i32
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = trunc i64 1 to i32
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = trunc i64 8 to i32
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = trunc i64 4 to i32
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = trunc i64 8 to i32
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = trunc i64 1 to i32
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i64 @"??$H@H@@YA?A_PH@Z"(i32 1)
  %t14 = trunc i64 %t13 to i32
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i64 @"??$H@_J@@YA?A_P_J@Z"(i64 1)
  %t16 = trunc i64 %t15 to i32
  call void @"?told@@YAXH@Z"(i32 %t16)
  %t17 = call i64 @"??$I@H@@YA?A_PH@Z"(i32 1)
  %t18 = trunc i64 %t17 to i32
  call void @"?told@@YAXH@Z"(i32 %t18)
  %t19 = call i64 @"??$I@_J@@YA?A_P_J@Z"(i64 1)
  %t20 = trunc i64 %t19 to i32
  call void @"?told@@YAXH@Z"(i32 %t20)
  %t21 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t21)
  %t22 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t22)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v75 = alloca i32, align 4
  store i32 %a0, ptr %v75, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v75, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i64 @"??$H@H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v56 = alloca i32, align 4
  %v59 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v56, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v59, ptr align 1 %m0, i64 1, i1 false)
  ret i64 1
}

$"??$H@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$H@_J@@YA?A_P_J@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v56 = alloca i64, align 8
  %v59 = alloca [1 x i8], align 1
  store i64 %a0, ptr %v56, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v59, ptr align 1 %m0, i64 1, i1 false)
  ret i64 8
}

$"??$H@_J@@YA?A_P_J@Z" = comdat any

define linkonce_odr dso_local i64 @"??$I@H@@YA?A_PH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v63 = alloca i32, align 4
  %v66 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v63, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v66, ptr align 1 %m0, i64 1, i1 false)
  ret i64 8
}

$"??$I@H@@YA?A_PH@Z" = comdat any

define linkonce_odr dso_local i64 @"??$I@_J@@YA?A_P_J@Z"(i64 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v63 = alloca i64, align 8
  %v66 = alloca [1 x i8], align 1
  store i64 %a0, ptr %v63, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v66, ptr align 1 %m0, i64 1, i1 false)
  ret i64 1
}

$"??$I@_J@@YA?A_P_J@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

