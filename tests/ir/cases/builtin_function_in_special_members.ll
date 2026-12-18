target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ct@@3PEBDEB" = dso_local global ptr null, align 8

@"?dt@@3PEBDEB" = dso_local global ptr null, align 8

@"?cv@@3PEBDEB" = dso_local global ptr null, align 8

@"?op@@3PEBDEB" = dso_local global ptr null, align 8

define dso_local ptr @"??0KLASS@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @.str.0, ptr @"?ct@@3PEBDEB", align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local void @"??1KLASS@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @.str.1, ptr @"?dt@@3PEBDEB", align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"??BKLASS@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @.str.2, ptr @"?cv@@3PEBDEB", align 8
  ret i32 0
}

define dso_local ptr @"??YKLASS@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  store ptr @.str.3, ptr @"?op@@3PEBDEB", align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca i32, align 4
  %t0 = call ptr @"??0KLASS@@QEAA@XZ"(ptr %v31)
  %t1 = call i32 @"??BKLASS@@QEAAHXZ"(ptr %v31)
  store i32 %t1, ptr %v32, align 4
  %t2 = load i32, ptr %v32, align 4
  %t3 = call ptr @"??YKLASS@@QEAAAEAU0@H@Z"(ptr %v31, i32 %t2)
  call void @"??1KLASS@@QEAA@XZ"(ptr %v31)
  %t4 = load ptr, ptr @"?ct@@3PEBDEB", align 8
  %t5 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t4, ptr @.str.4)
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load ptr, ptr @"?dt@@3PEBDEB", align 8
  %t8 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t7, ptr @.str.5)
  %t9 = icmp ne i32 %t8, 0
  br label %L2
L2:
  %t10 = phi i1 [ false, %L0 ], [ %t9, %L1 ]
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = load ptr, ptr @"?cv@@3PEBDEB", align 8
  %t12 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t11, ptr @.str.6)
  %t13 = icmp ne i32 %t12, 0
  br label %L4
L4:
  %t14 = phi i1 [ false, %L2 ], [ %t13, %L3 ]
  br i1 %t14, label %L5, label %L6
L5:
  %t15 = load ptr, ptr @"?op@@3PEBDEB", align 8
  %t16 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t15, ptr @.str.7)
  %t17 = icmp ne i32 %t16, 0
  br label %L6
L6:
  %t18 = phi i1 [ false, %L4 ], [ %t17, %L5 ]
  br i1 %t18, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t19 = phi i32 [ 7, %L7 ], [ 1, %L8 ]
  ret i32 %t19
}

define internal i32 @"?same@@YAHPEBD0@Z"(ptr %a0, ptr %a1) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L4, label %L5
L4:
  %t3 = load ptr, ptr %v27, align 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = load ptr, ptr %v28, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t4 to i32
  %t8 = sext i8 %t6 to i32
  %t9 = icmp eq i32 %t7, %t8
  br label %L5
L5:
  %t10 = phi i1 [ false, %L1 ], [ %t9, %L4 ]
  br i1 %t10, label %L2, label %L3
L2:
  %t11 = load ptr, ptr %v27, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 1
  store ptr %t12, ptr %v27, align 8
  %t13 = load ptr, ptr %v28, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 1
  store ptr %t14, ptr %v28, align 8
  br label %L1
L3:
  %t15 = load ptr, ptr %v27, align 8
  %t16 = load i8, ptr %t15, align 1
  %t17 = load ptr, ptr %v28, align 8
  %t18 = load i8, ptr %t17, align 1
  %t19 = sext i8 %t16 to i32
  %t20 = sext i8 %t18 to i32
  %t21 = icmp eq i32 %t19, %t20
  %t22 = zext i1 %t21 to i32
  ret i32 %t22
}

@.str.0 = private unnamed_addr constant [6 x i8] c"KLASS\00", align 1

@.str.1 = private unnamed_addr constant [7 x i8] c"~KLASS\00", align 1

@.str.2 = private unnamed_addr constant [13 x i8] c"operator int\00", align 1

@.str.3 = private unnamed_addr constant [11 x i8] c"operator+=\00", align 1

@.str.4 = private unnamed_addr constant [6 x i8] c"KLASS\00", align 1

@.str.5 = private unnamed_addr constant [7 x i8] c"~KLASS\00", align 1

@.str.6 = private unnamed_addr constant [13 x i8] c"operator int\00", align 1

@.str.7 = private unnamed_addr constant [11 x i8] c"operator+=\00", align 1

