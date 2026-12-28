target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?take@@YAXAEBU?$initializer_list@UG@@@std@@@Z"(ptr %a0) {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = call i32 (ptr, ...) @"printf"(ptr @.str.0)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %t0 = call ptr @"??0G@@QEAA@H@Z"(ptr %m1, i32 8)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = call ptr @"??0G@@QEAA@H@Z"(ptr %t1, i32 9)
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t4, ptr %t3, align 8
  store ptr %m0, ptr %v33, align 8
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.1)
  call void @"??1G@@QEAA@XZ"(ptr %t1)
  call void @"??1G@@QEAA@XZ"(ptr %m1)
  %t6 = call ptr @"??0G@@QEAA@H@Z"(ptr %m3, i32 3)
  store ptr %m3, ptr %m2, align 8
  %t7 = getelementptr inbounds i8, ptr %m2, i64 8
  %t8 = getelementptr inbounds i8, ptr %m3, i64 4
  store ptr %t8, ptr %t7, align 8
  store ptr %m2, ptr %v34, align 8
  %t9 = call i32 (ptr, ...) @"printf"(ptr @.str.2)
  call void @"??1G@@QEAA@XZ"(ptr %m3)
  %t10 = call ptr @"??0G@@QEAA@H@Z"(ptr %m5, i32 4)
  store ptr %m5, ptr %m4, align 8
  %t11 = getelementptr inbounds i8, ptr %m4, i64 8
  %t12 = getelementptr inbounds i8, ptr %m5, i64 4
  store ptr %t12, ptr %t11, align 8
  store ptr %m4, ptr %v35, align 8
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.3)
  call void @"??1G@@QEAA@XZ"(ptr %m5)
  %t14 = call ptr @"??0G@@QEAA@H@Z"(ptr %m7, i32 6)
  store ptr %m7, ptr %m6, align 8
  %t15 = getelementptr inbounds i8, ptr %m6, i64 8
  %t16 = getelementptr inbounds i8, ptr %m7, i64 4
  store ptr %t16, ptr %t15, align 8
  call void @"?take@@YAXAEBU?$initializer_list@UG@@@std@@@Z"(ptr %m6)
  call void @"??1G@@QEAA@XZ"(ptr %m7)
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.4)
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0G@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr %v16, align 4
  %t4 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0G@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1G@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1G@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"t \00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"a | \00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"c | \00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"d | \00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"f | \00", align 1

@.str.5 = private unnamed_addr constant [5 x i8] c"G%d \00", align 1

@.str.6 = private unnamed_addr constant [5 x i8] c"~%d \00", align 1

declare dso_local i32 @"printf"(ptr, ...)

