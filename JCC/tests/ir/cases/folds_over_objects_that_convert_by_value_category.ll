target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 2, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 1, ptr %m1, align 4
  %t1 = load i32, ptr %m1, align 4
  %t2 = call i32 @"??$made@UTwo@@U1@@@YAHUTwo@@0@Z"(i32 %t1, i32 %t0)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 2, ptr %m2, align 4
  %t3 = load i32, ptr %m2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 1, ptr %m3, align 4
  %t4 = load i32, ptr %m3, align 4
  %t5 = call i32 @"??$moved@UTwo@@U1@@@YAHUTwo@@0@Z"(i32 %t4, i32 %t3)
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 2, ptr %m4, align 4
  %t6 = load i32, ptr %m4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 1, ptr %m5, align 4
  %t7 = load i32, ptr %m5, align 4
  %t8 = call i32 @"??$named@UTwo@@U1@@@YAHUTwo@@0@Z"(i32 %t7, i32 %t6)
  %t9 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t8, i32 %t5, i32 %t2)
  call void @llvm.memset.p0.i64(ptr align 4 %m6, i8 0, i64 4, i1 false)
  store i32 70, ptr %m6, align 4
  %t10 = load i32, ptr %m6, align 4
  %t11 = call i32 @"??$compared@UTwo@@@@YAHUTwo@@@Z"(i32 %t10)
  %t12 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t11)
  ret i32 0
}

define linkonce_odr dso_local i32 @"??$made@UTwo@@U1@@@YAHUTwo@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v36, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v37, i64 4, i1 false)
  %t0 = call i32 @"??BTwo@@QEHAAHXZ"(ptr %m1)
  %t1 = add nsw i32 %t0, 0
  %t2 = call i32 @"??BTwo@@QEHAAHXZ"(ptr %m0)
  %t3 = add nsw i32 %t2, %t1
  ret i32 %t3
}

$"??$made@UTwo@@U1@@@YAHUTwo@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$moved@UTwo@@U1@@@YAHUTwo@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = call i32 @"??BTwo@@QEHAAHXZ"(ptr %v36)
  %t1 = add nsw i32 0, %t0
  %t2 = call i32 @"??BTwo@@QEHAAHXZ"(ptr %v37)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$moved@UTwo@@U1@@@YAHUTwo@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$named@UTwo@@U1@@@YAHUTwo@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = call i32 @"??BTwo@@QEGBAHXZ"(ptr %v36)
  %t1 = add nsw i32 0, %t0
  %t2 = call i32 @"??BTwo@@QEGBAHXZ"(ptr %v37)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$named@UTwo@@U1@@@YAHUTwo@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$compared@UTwo@@@@YAHUTwo@@@Z"(i32 %a0) comdat {
L0:
  %v36 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = call i32 @"??BTwo@@QEGBAHXZ"(ptr %v36)
  %t1 = icmp slt i32 %t0, 50
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = call i32 @"??BTwo@@QEHAAHXZ"(ptr %v36)
  %t5 = icmp slt i32 %t4, 50
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"??$compared@UTwo@@@@YAHUTwo@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??BTwo@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

$"??BTwo@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BTwo@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BTwo@@QEGBAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [10 x i8] c"%d %d %d\0A\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

