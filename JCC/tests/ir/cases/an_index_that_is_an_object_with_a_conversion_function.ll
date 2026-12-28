target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Languages@Info@@2PAHA" = dso_local global [3 x i32] [i32 3, i32 5, i32 7], align 4

@"?Valid@Info@@2PA_NA" = dso_local global [3 x i8] [i8 1, i8 0, i8 1], align 1

@"?ForLevel@@3PAW4EPlatform@@A" = dso_local global [4 x i16] [i16 2, i16 1, i16 0, i16 1], align 2

define dso_local i16 @"?f1@@YA?AW4EPlatform@@ULevel@@@Z"(i32 %a0) {
L0:
  %v39 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = call i32 @"??BLevel@@QEBAHXZ"(ptr %v39)
  %t1 = icmp eq i32 %t0, 9
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = call i32 @"??BLevel@@QEBAHXZ"(ptr %v39)
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 2
  %t5 = getelementptr inbounds i8, ptr @"?ForLevel@@3PAW4EPlatform@@A", i64 %t4
  %t6 = load i16, ptr %t5, align 2
  br label %L3
L3:
  %t7 = phi i16 [ 3, %L1 ], [ %t6, %L2 ]
  ret i16 %t7
}

define dso_local i32 @"?f2@@YAHPEBHULevel@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v41, align 8
  store i32 %a1, ptr %v42, align 4
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call i32 @"??BLevel@@QEBAHXZ"(ptr %v42)
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v41, align 8
  %t7 = call i32 @"??BLevel@@QEBAHXZ"(ptr %v42)
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t5, %t11
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [2 x i8], align 2
  %m1 = alloca [2 x i8], align 2
  %m2 = alloca [2 x i8], align 2
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v45 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 12, i1 false)
  store i32 10, ptr %v45, align 4
  %t0 = getelementptr inbounds i8, ptr %v45, i64 4
  store i32 20, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 30, ptr %t1, align 4
  %t2 = call ptr @"??0StaticPlatform@@QEAA@W4EPlatform@@@Z"(ptr %m0, i16 0)
  %t3 = load i16, ptr %m0, align 2
  %t4 = call zeroext i1 @"?IsValid@Info@@SA_NUStaticPlatform@@@Z"(i16 %t3)
  %t5 = call ptr @"??0StaticPlatform@@QEAA@W4EPlatform@@@Z"(ptr %m1, i16 1)
  %t6 = load i16, ptr %m1, align 2
  %t7 = call zeroext i1 @"?IsValid@Info@@SA_NUStaticPlatform@@@Z"(i16 %t6)
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 2, %t8
  %t10 = zext i1 %t4 to i32
  %t11 = add nsw i32 %t10, %t9
  %t12 = call ptr @"??0StaticPlatform@@QEAA@W4EPlatform@@@Z"(ptr %m2, i16 2)
  %t13 = load i16, ptr %m2, align 2
  %t14 = call i32 @"?Language@Info@@SAHUStaticPlatform@@@Z"(i16 %t13)
  %t15 = mul nsw i32 10, %t14
  %t16 = add nsw i32 %t11, %t15
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 4, i1 false)
  store i32 0, ptr %m3, align 4
  %t17 = load i32, ptr %m3, align 4
  %t18 = call i16 @"?f1@@YA?AW4EPlatform@@ULevel@@@Z"(i32 %t17)
  %t19 = zext i16 %t18 to i32
  %t20 = mul nsw i32 100, %t19
  %t21 = add nsw i32 %t16, %t20
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 9, ptr %m4, align 4
  %t22 = load i32, ptr %m4, align 4
  %t23 = call i16 @"?f1@@YA?AW4EPlatform@@ULevel@@@Z"(i32 %t22)
  %t24 = zext i16 %t23 to i32
  %t25 = mul nsw i32 1000, %t24
  %t26 = add nsw i32 %t21, %t25
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 2, ptr %m5, align 4
  %t27 = load i32, ptr %m5, align 4
  %t28 = call i32 @"?f2@@YAHPEBHULevel@@@Z"(ptr %v45, i32 %t27)
  %t29 = add nsw i32 %t26, %t28
  ret i32 %t29
}

define linkonce_odr dso_local i32 @"??BLevel@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BLevel@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0StaticPlatform@@QEAA@W4EPlatform@@@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v19, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i16, ptr %v19, align 2
  store i16 %t2, ptr %t1, align 2
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0StaticPlatform@@QEAA@W4EPlatform@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsValid@Info@@SA_NUStaticPlatform@@@Z"(i16 %a0) comdat {
L0:
  %v32 = alloca [2 x i8], align 2
  store i16 %a0, ptr %v32, align 2
  %t0 = call i16 @"??BStaticPlatform@@QEBA?AW4EPlatform@@XZ"(ptr %v32)
  %t1 = zext i16 %t0 to i64
  %t2 = getelementptr inbounds i8, ptr @"?Valid@Info@@2PA_NA", i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = trunc i8 %t3 to i1
  ret i1 %t4
}

$"?IsValid@Info@@SA_NUStaticPlatform@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Language@Info@@SAHUStaticPlatform@@@Z"(i16 %a0) comdat {
L0:
  %v34 = alloca [2 x i8], align 2
  store i16 %a0, ptr %v34, align 2
  %t0 = call i16 @"??BStaticPlatform@@QEBA?AW4EPlatform@@XZ"(ptr %v34)
  %t1 = zext i16 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"?Languages@Info@@2PAHA", i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"?Language@Info@@SAHUStaticPlatform@@@Z" = comdat any

define linkonce_odr dso_local i16 @"??BStaticPlatform@@QEBA?AW4EPlatform@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  ret i16 %t1
}

$"??BStaticPlatform@@QEBA?AW4EPlatform@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

