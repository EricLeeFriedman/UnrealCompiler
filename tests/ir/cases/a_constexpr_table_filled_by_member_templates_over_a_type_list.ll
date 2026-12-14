target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?CT@@3UFConstructibleTypes@@B" = comdat any

@"?CT@@3UFConstructibleTypes@@B" = linkonce_odr dso_local constant <{ [16 x i8], ptr, ptr, ptr, [8 x i8], ptr, ptr, ptr, [8 x i8], ptr, ptr, ptr, [8 x i8], ptr, ptr, ptr, ptr }> <{ [16 x i8] c"\01\01\01\00\01\01\01\00\01\01\01\00\01\01\01\01", ptr @"??$Conv@HH@@YAXH@Z", ptr @"??$Conv@NH@@YAXH@Z", ptr @"??$Conv@_NH@@YAXH@Z", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??$Conv@HN@@YAXH@Z", ptr @"??$Conv@NN@@YAXH@Z", ptr @"??$Conv@_NN@@YAXH@Z", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??$Conv@H_N@@YAXH@Z", ptr @"??$Conv@N_N@@YAXH@Z", ptr @"??$Conv@_N_N@@YAXH@Z", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??$Conv@HUS@@@@YAXH@Z", ptr @"??$Conv@NUS@@@@YAXH@Z", ptr @"??$Conv@_NUS@@@@YAXH@Z", ptr @"??$Conv@US@@U1@@@YAXH@Z" }>, comdat, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v75 = alloca i32, align 4
  store i32 0, ptr %v75, align 4
  %t0 = load i32, ptr %v75, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v75, align 4
  %t2 = load i32, ptr %v75, align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr %v75, align 4
  %t4 = load i32, ptr %v75, align 4
  %t5 = add nsw i32 %t4, 1000
  store i32 %t5, ptr %v75, align 4
  %t6 = load i32, ptr %v75, align 4
  %t7 = getelementptr inbounds i8, ptr @"?CT@@3UFConstructibleTypes@@B", i64 16
  %t8 = sext i32 2 to i64
  %t9 = mul i64 %t8, 32
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load ptr, ptr %t13, align 8
  %t15 = icmp ne ptr %t14, null
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t6, %t17
  %t19 = getelementptr inbounds i8, ptr @"?CT@@3UFConstructibleTypes@@B", i64 16
  %t20 = sext i32 3 to i64
  %t21 = mul i64 %t20, 32
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load ptr, ptr %t25, align 8
  %t27 = icmp eq ptr %t26, null
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 %t28, 100000
  %t30 = add nsw i32 %t18, %t29
  ret i32 %t30
}

define linkonce_odr dso_local void @"??$Conv@HH@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@HH@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@NH@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@NH@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@_NH@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@_NH@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@HN@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@HN@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@NN@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@NN@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@_NN@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@_NN@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@H_N@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@H_N@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@N_N@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@N_N@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@_N_N@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@_N_N@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@HUS@@@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@HUS@@@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@NUS@@@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@NUS@@@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@_NUS@@@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@_NUS@@@@YAXH@Z" = comdat any

define linkonce_odr dso_local void @"??$Conv@US@@U1@@@YAXH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  ret void
}

$"??$Conv@US@@U1@@@YAXH@Z" = comdat any

