target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v34 = alloca [16 x i8], align 8
  %v35 = alloca [16 x i8], align 8
  %v36 = alloca [16 x i8], align 8
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca [16 x i8], align 8
  %v39 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0View@@QEAA@PEBDH@Z"(ptr %v34, ptr @.str.0, i32 5)
  %t1 = call ptr @"??0View@@QEAA@XZ"(ptr %v35)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v35, ptr align 8 %v34, i64 16, i1 false)
  %t2 = call ptr @"??0View@@QEAA@XZ"(ptr %v36)
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 16, i1 false)
  store ptr @.str.1, ptr %v37, align 8
  %t3 = getelementptr inbounds i8, ptr %v37, i64 8
  store i32 2, ptr %t3, align 4
  %t4 = call ptr @"??$?4UText@@@View@@QEAAAEAU0@AEBUText@@@Z"(ptr %v36, ptr %v37)
  call void @"?chop_inline@View@@QEAAXH@Z"(ptr %v34, i32 2)
  %t5 = call ptr @"??0View@@QEAA@XZ"(ptr %v38)
  call void @"?chop@View@@QEBA?AU1@H@Z"(ptr %v34, ptr sret([16 x i8]) align 8 %m0, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v38, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0View@@QEAA@XZ"(ptr %v39)
  %t7 = call ptr @"??4View@@QEAAAEAU0@PEBD@Z"(ptr %v39, ptr @.str.2)
  %t8 = getelementptr inbounds i8, ptr %v35, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v36, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t9, %t12
  %t14 = getelementptr inbounds i8, ptr %v34, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add nsw i32 %t13, %t16
  %t18 = load ptr, ptr %v34, align 8
  %t19 = sext i32 0 to i64
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t21 to i32
  %t23 = add nsw i32 %t17, %t22
  %t24 = getelementptr inbounds i8, ptr %v38, i64 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 100000
  %t27 = add nsw i32 %t23, %t26
  %t28 = getelementptr inbounds i8, ptr %v39, i64 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 1000
  %t31 = add nsw i32 %t27, %t30
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??0View@@QEAA@PEBDH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v21, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0View@@QEAA@PEBDH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0View@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0View@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?4UText@@@View@@QEAAAEAU0@AEBUText@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %t2, align 8
  %t3 = load ptr, ptr %v24, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 100
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  store i32 %t6, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??$?4UText@@@View@@QEAAAEAU0@AEBUText@@@Z" = comdat any

define linkonce_odr dso_local void @"?chop_inline@View@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v31, align 4
  call void @"?chop@View@@QEBA?AU1@H@Z"(ptr %t0, ptr sret([16 x i8]) align 8 %m0, i32 %t1)
  %t2 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t2, ptr align 8 %m0, i64 16, i1 false)
  ret void
}

$"?chop_inline@View@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?chop@View@@QEBA?AU1@H@Z"(ptr %this, ptr sret([16 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v29, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v29, align 4
  %t9 = sub nsw i32 %t7, %t8
  %t10 = call ptr @"??0View@@QEAA@PEBDH@Z"(ptr %ret, ptr %t4, i32 %t9)
  ret void
}

$"?chop@View@@QEBA?AU1@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??4View@@QEAAAEAU0@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1000, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4View@@QEAAAEAU0@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"zz\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

