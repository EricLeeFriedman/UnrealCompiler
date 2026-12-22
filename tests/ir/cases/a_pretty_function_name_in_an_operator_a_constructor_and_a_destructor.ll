target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"??0C@N@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"?length@@YAHPEBD@Z"(ptr @.str.0)
  %t3 = load i32, ptr @"?total@@3HA", align 4
  %t4 = add nsw i32 %t3, %t2
  store i32 %t4, ptr @"?total@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

define dso_local void @"??1C@N@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?length@@YAHPEBD@Z"(ptr @.str.1)
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"?total@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?total@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local i32 @"??HC@N@@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = call i32 @"?length@@YAHPEBD@Z"(ptr @.str.2)
  ret i32 %t0
}

define dso_local i32 @"??AC@N@@QEBAHH@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  %t0 = call i32 @"?length@@YAHPEBD@Z"(ptr @.str.3)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca [1 x i8], align 1
  store i32 0, ptr %v31, align 4
  %t0 = call ptr @"??0C@N@@QEAA@XZ"(ptr %v32)
  %t1 = call i32 @"??HC@N@@QEBAHH@Z"(ptr %v32, i32 1)
  %t2 = mul nsw i32 %t1, 100
  %t3 = call i32 @"??AC@N@@QEBAHH@Z"(ptr %v32, i32 1)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v31, align 4
  call void @"??1C@N@@QEAA@XZ"(ptr %v32)
  %t5 = load i32, ptr %v31, align 4
  %t6 = load i32, ptr @"?total@@3HA", align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal i32 @"?length@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  %v13 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 0, ptr %v13, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %v13, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v13, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v13, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v13, align 4
  ret i32 %t9
}

@.str.0 = private unnamed_addr constant [10 x i8] c"N::C::C()\00", align 1

@.str.1 = private unnamed_addr constant [11 x i8] c"N::C::~C()\00", align 1

@.str.2 = private unnamed_addr constant [31 x i8] c"int N::C::operator+(int) const\00", align 1

@.str.3 = private unnamed_addr constant [32 x i8] c"int N::C::operator[](int) const\00", align 1

