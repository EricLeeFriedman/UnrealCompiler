target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?name@@YAPEBDXZ"() {
L0:
  ret ptr @.str.0
}

define dso_local i32 @"?count@@YAHAEBUS@@@Z"(ptr %a0) {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %t0 = call ptr @"?name@@YAPEBDXZ"()
  %t1 = call ptr @"??0S@@QEAA@PEBD@Z"(ptr %m0, ptr %t0)
  store ptr %m0, ptr %v22, align 8
  %t2 = call ptr @"??0S@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.1)
  store ptr %m1, ptr %v23, align 8
  %t3 = load ptr, ptr %v22, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load ptr, ptr %v23, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t6, %t9
  %t11 = call ptr @"??0S@@QEAA@PEBD@Z"(ptr %m2, ptr @.str.2)
  %t12 = call i32 @"?count@@YAHAEBUS@@@Z"(ptr %m2)
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t10, %t13
  call void @"??1S@@QEAA@XZ"(ptr %m2)
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %v15, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = icmp ne i8 %t10, 0
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %t13, align 4
  br label %L1
L3:
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0S@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.2 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

