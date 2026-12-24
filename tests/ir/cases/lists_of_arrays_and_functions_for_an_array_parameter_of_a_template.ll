target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ar@n0@@3PAHA" = dso_local global [3 x i32] zeroinitializer, align 4

define dso_local i32 @"?fn@n0@@YAHH@Z"(i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca i32, align 4
  store i32 7, ptr %v36, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v36, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v36, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v36, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v36, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v36, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v36, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v36, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v36, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v36, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v36, align 4
  %t15 = load i32, ptr %v36, align 4
  %t16 = and i32 %t15, 2147483647
  ret i32 %t16
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  store ptr @"?ar@n0@@3PAHA", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr @"?ar@n0@@3PAHA", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr @"?ar@n0@@3PAHA", ptr %t1, align 8
  %t2 = call i32 @"??$ag@PEAH$02@n0@@YAHAEAY02QEAH@Z"(ptr %m0)
  %t3 = mul nsw i32 %t2, 100
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 16, i1 false)
  store ptr @"?ar@n0@@3PAHA", ptr %m1, align 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr @"?ar@n0@@3PAHA", ptr %t4, align 8
  %t5 = call i32 @"??$ah@PEAH@n0@@YAHAEAY01QEAH@Z"(ptr %m1)
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v33, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.0, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr @.str.1, ptr %t0, align 8
  %t1 = call i32 @"??$ag@PEBD$01@n0@@YAHAEAY01QEBD@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.2, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr @.str.3, ptr %t0, align 8
  %t1 = call i32 @"??$ag@PEBD$01@n0@@YAHAEAY01QEBD@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @"?fn@n0@@YAHH@Z", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr @"?fn@n0@@YAHH@Z", ptr %t0, align 8
  %t1 = call i32 @"??$ag@P6AHH@Z$01@n0@@YAHAEAY01Q6AHH@Z@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @"?fn@n0@@YAHH@Z", ptr %m0, align 8
  %t0 = call i32 @"??$ag@P6AHH@Z$00@n0@@YAHAEAY00Q6AHH@Z@Z"(ptr %m0)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$ag@PEAH$02@n0@@YAHAEAY02QEAH@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 8
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$ag@PEAH$02@n0@@YAHAEAY02QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ah@PEAH@n0@@YAHAEAY01QEAH@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$ah@PEAH@n0@@YAHAEAY01QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ag@PEBD$01@n0@@YAHAEAY01QEBD@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 8
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$ag@PEBD$01@n0@@YAHAEAY01QEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ag@P6AHH@Z$01@n0@@YAHAEAY01Q6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 8
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$ag@P6AHH@Z$01@n0@@YAHAEAY01Q6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ag@P6AHH@Z$00@n0@@YAHAEAY00Q6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = mul nsw i32 1, 10
  %t1 = sext i32 %t0 to i64
  %t2 = add i64 %t1, 8
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

$"??$ag@P6AHH@Z$00@n0@@YAHAEAY00Q6AHH@Z@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"cd\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"cde\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

