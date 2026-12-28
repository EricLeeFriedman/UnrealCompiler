target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?ff@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v29 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v29, ptr align 8 @.const.0, i64 8, i1 false)
  %t0 = call i32 @"??$hh@Uj@?1??ff@@YAHXZ@@@YAHXZ"()
  %t1 = load ptr, ptr %v29, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @.str.1, ptr %m0, align 8
  %t2 = load ptr, ptr %m0, align 8
  %t3 = icmp eq ptr %t1, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  store ptr @.str.2, ptr %m1, align 8
  %t6 = call ptr @"?mm@j@?1??ff@@YAHXZ@QEAAPEBDXZ"(ptr %m1)
  %t7 = sext i32 0 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$f@$00@@YAHXZ"()
  %t1 = call i32 @"?ff@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 2
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??$f2@$00@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 3
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$f3@H@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 4
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i32 @"??$hh@Uj@?1??ff@@YAHXZ@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v20 = alloca [8 x i8], align 8
  store ptr @.str.3, ptr %v20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v20, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$len@Uj@?1??ff@@YAHXZ@@@YAHUj@?1??ff@@YAHXZ@@Z"(i64 %t0)
  ret i32 %t1
}

$"??$hh@Uj@?1??ff@@YAHXZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?mm@j@?1??ff@@YAHXZ@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 1 to i64
  %t1 = getelementptr inbounds i8, ptr @.str.4, i64 %t0
  ret ptr %t1
}

$"?mm@j@?1??ff@@YAHXZ@QEAAPEBDXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$00@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v24 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v24, ptr align 8 @.const.1, i64 8, i1 false)
  %t0 = call i32 @"??$hh@Uj@?1???$f@$00@@YAHXZ@@@YAHXZ"()
  %t1 = load ptr, ptr %v24, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  store ptr @.str.6, ptr %m0, align 8
  %t2 = load ptr, ptr %m0, align 8
  %t3 = icmp eq ptr %t1, %t2
  %t4 = zext i1 %t3 to i32
  %t5 = add nsw i32 %t0, %t4
  ret i32 %t5
}

$"??$f@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f2@$00@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v37 = alloca ptr, align 8
  store ptr @.str.7, ptr %v37, align 8
  %t0 = call i32 @"??$hh@Uj@?1???$f2@$00@@YAHXZ@@@YAHXZ"()
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @.str.7, ptr %m0, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr @"?dd@?1???$f2@$00@@YAHXZ@4QBDB", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp eq ptr @"?dd@?1???$f2@$00@@YAHXZ@4QBDB", %t3
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t0, %t5
  ret i32 %t6
}

$"??$f2@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f3@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v47 = alloca ptr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v47, ptr align 8 @.const.4, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?a@?1???$f3@H@@YAHXZ@4QBHB", i64 %t1
  store ptr %t2, ptr %m0, align 8
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load i32, ptr %t3, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?a@?1???$f3@H@@YAHXZ@4QBHB", i64 %t6
  store ptr %t7, ptr %m1, align 8
  %t8 = load ptr, ptr %m1, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"?a@?1???$f3@H@@YAHXZ@4QBHB", i64 %t10
  %t12 = icmp eq ptr %t8, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t4, %t13
  ret i32 %t14
}

$"??$f3@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$len@Uj@?1??ff@@YAHXZ@@@YAHUj@?1??ff@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store i64 %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  store ptr %t0, ptr %v15, align 8
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t1 = load ptr, ptr %v15, align 8
  %t2 = load i32, ptr %v16, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = icmp ne i8 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v16, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v16, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v16, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = load ptr, ptr %v15, align 8
  %t12 = sext i32 0 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = add nsw i32 %t10, %t15
  ret i32 %t16
}

$"??$len@Uj@?1??ff@@YAHXZ@@@YAHUj@?1??ff@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$hh@Uj@?1???$f@$00@@YAHXZ@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v20 = alloca [8 x i8], align 8
  store ptr @.str.9, ptr %v20, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v20, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$len@Uj@?1???$f@$00@@YAHXZ@@@YAHUj@?1???$f@$00@@YAHXZ@@Z"(i64 %t0)
  ret i32 %t1
}

$"??$hh@Uj@?1???$f@$00@@YAHXZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$hh@Uj@?1???$f2@$00@@YAHXZ@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v20 = alloca [16 x i8], align 8
  store ptr @.str.7, ptr %v20, align 8
  %t0 = getelementptr inbounds i8, ptr %v20, i64 8
  store ptr @"static.38.2", ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v20, i64 16, i1 false)
  %t1 = call i32 @"??$len@Uj@?1???$f2@$00@@YAHXZ@@@YAHUj@?1???$f2@$00@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t1
}

$"??$hh@Uj@?1???$f2@$00@@YAHXZ@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$len@Uj@?1???$f@$00@@YAHXZ@@@YAHUj@?1???$f@$00@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v12 = alloca [8 x i8], align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store i64 %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  store ptr %t0, ptr %v15, align 8
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t1 = load ptr, ptr %v15, align 8
  %t2 = load i32, ptr %v16, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = icmp ne i8 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v16, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v16, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v16, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = load ptr, ptr %v15, align 8
  %t12 = sext i32 0 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = add nsw i32 %t10, %t15
  ret i32 %t16
}

$"??$len@Uj@?1???$f@$00@@YAHXZ@@@YAHUj@?1???$f@$00@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$len@Uj@?1???$f2@$00@@YAHXZ@@@YAHUj@?1???$f2@$00@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v15, align 8
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %v15, align 8
  %t3 = load i32, ptr %v16, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = icmp ne i8 %t6, 0
  br i1 %t7, label %L2, label %L3
L2:
  %t8 = load i32, ptr %v16, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v16, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v16, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = load ptr, ptr %v15, align 8
  %t13 = sext i32 0 to i64
  %t14 = getelementptr inbounds i8, ptr %t12, i64 %t13
  %t15 = load i8, ptr %t14, align 1
  %t16 = sext i8 %t15 to i32
  %t17 = add nsw i32 %t11, %t16
  ret i32 %t17
}

$"??$len@Uj@?1???$f2@$00@@YAHXZ@@@YAHUj@?1???$f2@$00@@YAHXZ@@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ff\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"ff\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"ff\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"ff\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"ff\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.7 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.8 = private unnamed_addr constant [6 x i8] c"world\00", align 1

@.str.9 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.const.0 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.0 }>, align 8

@.const.1 = private unnamed_addr constant <{ ptr }> <{ ptr @.str.5 }>, align 8

$"?dd@?1???$f2@$00@@YAHXZ@4QBDB" = comdat any

@"?dd@?1???$f2@$00@@YAHXZ@4QBDB" = linkonce_odr dso_local constant [6 x i8] c"world\00", comdat, align 1

$"?a@?1???$f3@H@@YAHXZ@4QBHB" = comdat any

@"?a@?1???$f3@H@@YAHXZ@4QBHB" = linkonce_odr dso_local constant [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", comdat, align 4

@.const.4 = private unnamed_addr constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"?a@?1???$f3@H@@YAHXZ@4QBHB", i64 4) }>, align 8

@"static.38.2" = internal constant [6 x i8] c"world\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

