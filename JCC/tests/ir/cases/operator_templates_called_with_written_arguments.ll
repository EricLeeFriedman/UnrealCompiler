target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??G@YAHUB@@0@Z"(i32 %a0, i32 %a1) {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v30, align 4
  store i32 %a1, ptr %v31, align 4
  ret i32 77
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 1, ptr %v40, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v40, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v40, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??$?HUB@@@@YA?AUB@@U0@0@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %m2, align 4
  ret i32 2
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 5, ptr %v42, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v42, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??$?GUB@@@@YAHUB@@0@Z"(i32 %t1, i32 %t0)
  ret i32 %t2
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v44, i8 0, i64 4, i1 false)
  store i32 5, ptr %v44, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v44, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??G@YAHUB@@0@Z"(i32 %t1, i32 %t0)
  ret i32 %t2
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 4, i1 false)
  store i32 5, ptr %v46, align 4
  %t0 = trunc i32 3 to i16
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v46, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$?DUB@@F@@YAHUB@@F@Z"(i32 %t1, i16 %t0)
  ret i32 %t2
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 5, ptr %v48, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v48, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??$?DUB@@_J@@YAHUB@@_J@Z"(i32 %t0, i64 3)
  ret i32 %t1
}

define dso_local i32 @"?c_6@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v50, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v50, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??$?DUA@@U0@@@YAHUA@@0@Z"(i32 %t1, i32 %t0)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  store i32 0, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v52, align 4
  %t4 = load i32, ptr %v52, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v52, align 4
  %t8 = load i32, ptr %v52, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v52, align 4
  %t12 = load i32, ptr %v52, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v52, align 4
  %t16 = load i32, ptr %v52, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v52, align 4
  %t20 = load i32, ptr %v52, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?c_6@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v52, align 4
  %t24 = load i32, ptr %v52, align 4
  %t25 = and i32 %t24, 2147483647
  ret i32 %t25
}

define linkonce_odr dso_local i32 @"??$?HUB@@@@YA?AUB@@U0@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v21 = alloca [4 x i8], align 4
  %v22 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v21, align 4
  store i32 %a1, ptr %v22, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

$"??$?HUB@@@@YA?AUB@@U0@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?GUB@@@@YAHUB@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v26, align 4
  store i32 %a1, ptr %v27, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = sub nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$?GUB@@@@YAHUB@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?DUB@@F@@YAHUB@@F@Z"(i32 %a0, i16 %a1) comdat {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca i16, align 2
  store i32 %a0, ptr %v35, align 4
  store i16 %a1, ptr %v36, align 2
  %t0 = sext i32 10 to i64
  %t1 = mul i64 4, %t0
  %t2 = add i64 %t1, 2
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$?DUB@@F@@YAHUB@@F@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?DUB@@_J@@YAHUB@@_J@Z"(i32 %a0, i64 %a1) comdat {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca i64, align 8
  store i32 %a0, ptr %v35, align 4
  store i64 %a1, ptr %v36, align 8
  %t0 = sext i32 10 to i64
  %t1 = mul i64 4, %t0
  %t2 = add i64 %t1, 8
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$?DUB@@_J@@YAHUB@@_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?DUA@@U0@@@YAHUA@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v35 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v35, align 4
  store i32 %a1, ptr %v36, align 4
  %t0 = sext i32 10 to i64
  %t1 = mul i64 4, %t0
  %t2 = add i64 %t1, 4
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$?DUA@@U0@@@YAHUA@@0@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

