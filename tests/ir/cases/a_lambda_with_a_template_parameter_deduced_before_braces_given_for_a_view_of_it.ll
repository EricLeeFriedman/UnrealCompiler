target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, ptr %a0, ptr %a1, ptr %a2, i32 %a3) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  store ptr %a2, ptr %v44, align 8
  store i32 %a3, ptr %v45, align 4
  %t0 = load ptr, ptr %v43, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v45, align 4
  %t6 = icmp eq i32 %t5, 1
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t8 = add nsw i32 %t4, %t7
  %t9 = load ptr, ptr %v42, align 8
  %t10 = load i16, ptr %t9, align 2
  %t11 = load ptr, ptr %v44, align 8
  %t12 = load i16, ptr %t11, align 2
  %t13 = zext i16 %t10 to i32
  %t14 = zext i16 %t12 to i32
  %t15 = icmp eq i32 %t13, %t14
  br i1 %t15, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t16 = phi i32 [ 100, %L4 ], [ 0, %L5 ]
  %t17 = add nsw i32 %t8, %t16
  ret i32 %t17
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %v40 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v40, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"??0?$View@_W@@QEAA@PEB_W@Z"(ptr %m3, ptr @.str.1)
  %t1 = getelementptr inbounds i8, ptr %m3, i64 8
  %t2 = call ptr @"??0?$View@_W@@QEAA@PEB_W@Z"(ptr %t1, ptr @.str.2)
  store ptr %m3, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 2, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m2, i64 16, i1 false)
  %t4 = call ptr @"??0?$ArrayView@U?$View@_W@@@@QEAA@V?$initializer_list@U?$View@_W@@@std@@@Z"(ptr %m1, ptr %m4)
  %t5 = call i32 @"lambda.1"(ptr %v40, ptr @.str.0, ptr %m1, ptr @.str.3, i32 0)
  %t6 = call ptr @"??0?$View@_W@@QEAA@PEB_W@Z"(ptr %m7, ptr @.str.5)
  store ptr %m7, ptr %m6, align 8
  %t7 = getelementptr inbounds i8, ptr %m6, i64 8
  store i64 1, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m6, i64 16, i1 false)
  %t8 = call ptr @"??0?$ArrayView@U?$View@_W@@@@QEAA@V?$initializer_list@U?$View@_W@@@std@@@Z"(ptr %m5, ptr %m8)
  %t9 = call i32 @"lambda.1"(ptr %v40, ptr @.str.4, ptr %m5, ptr @.str.6, i32 1)
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0?$View@_W@@QEAA@PEB_W@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$View@_W@@QEAA@PEB_W@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$ArrayView@U?$View@_W@@@@QEAA@V?$initializer_list@U?$View@_W@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = call ptr @"?begin@?$initializer_list@U?$View@_W@@@std@@QEBAPEBU?$View@_W@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v34, align 8
  %t6 = call i64 @"?size@?$initializer_list@U?$View@_W@@@std@@QEBA_KXZ"(ptr %t5)
  store i64 %t6, ptr %t4, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$ArrayView@U?$View@_W@@@@QEAA@V?$initializer_list@U?$View@_W@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@U?$View@_W@@@std@@QEBAPEBU?$View@_W@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@U?$View@_W@@@std@@QEBAPEBU?$View@_W@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@U?$View@_W@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@U?$View@_W@@@std@@QEBA_KXZ" = comdat any

@.str.0 = private unnamed_addr constant [3 x i16] [i16 65, i16 98, i16 0], align 2

@.str.1 = private unnamed_addr constant [2 x i16] [i16 65, i16 0], align 2

@.str.2 = private unnamed_addr constant [2 x i16] [i16 66, i16 0], align 2

@.str.3 = private unnamed_addr constant [2 x i16] [i16 65, i16 0], align 2

@.str.4 = private unnamed_addr constant [3 x i16] [i16 65, i16 98, i16 0], align 2

@.str.5 = private unnamed_addr constant [2 x i16] [i16 97, i16 0], align 2

@.str.6 = private unnamed_addr constant [2 x i16] [i16 120, i16 0], align 2

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

