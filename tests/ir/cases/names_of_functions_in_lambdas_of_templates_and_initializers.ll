target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?total@@3HA" = internal global i32 0, align 4

@"?gl@n@@3V<lambda_1>@0?A0x74C3D617@1@A" = internal global [1 x i8] zeroinitializer, align 1

define internal void @"lambda.0"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.0)
  ret void
}

define internal void @"lambda.1"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.1)
  ret void
}

define internal void @"lambda.2"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.2)
  ret void
}

define internal void @"lambda.3"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.3)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  %v48 = alloca [8 x i8], align 8
  %v49 = alloca [4 x i8], align 4
  call void @"?m@?$B@H@@QEAAXH@Z"(ptr %m0, i32 1)
  %t0 = load i8, ptr %m2, align 1
  call void @"?m@?$B@US@@@@QEAAXUS@@@Z"(ptr %m1, i8 %t0)
  call void @"?s@?$B@H@@SAXXZ"()
  call void @"??$ft@H@@YAXH@Z"(i32 1)
  %t1 = load i8, ptr %m3, align 1
  call void @"??$ft@US@@@@YAXUS@@@Z"(i8 %t1)
  store ptr @"lambda.0.invoke", ptr %v48, align 8
  %t2 = load ptr, ptr %v48, align 8
  call void %t2()
  call void @llvm.memset.p0.i64(ptr align 8 %m5, i8 0, i64 8, i1 false)
  store ptr @"lambda.1.invoke", ptr %m5, align 8
  %t3 = load ptr, ptr %m5, align 8
  call void %t3()
  call void @"lambda.2"(ptr @"?gl@n@@3V<lambda_1>@0?A0x74C3D617@1@A")
  %t4 = call ptr @"??0K@n@@QEAA@XZ"(ptr %v49)
  call void @"?d@@YAXP6AXXZ@Z"(ptr @"lambda.3.invoke")
  %t5 = load i32, ptr @"?total@@3HA", align 4
  %t6 = load i32, ptr %v49, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.4)
  ret void
}

define internal void @"lambda.6"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.5)
  ret void
}

define internal void @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  call void @"lambda.6"(ptr %m0)
  ret void
}

define linkonce_odr dso_local void @"?m@?$B@H@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v21, align 4
  call void @"lambda.4"(ptr %m0)
  call void @"lambda.5"(ptr %m1, i32 0)
  ret void
}

$"?m@?$B@H@@QEAAXH@Z" = comdat any

define internal void @"lambda.7"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.6)
  ret void
}

define internal void @"lambda.9"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.7)
  ret void
}

define internal void @"lambda.8"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v24 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v24, align 1
  call void @"lambda.9"(ptr %m0)
  ret void
}

define linkonce_odr dso_local void @"?m@?$B@US@@@@QEAAXUS@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v21 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v21, align 1
  call void @"lambda.7"(ptr %m0)
  %t0 = load i8, ptr %m2, align 1
  call void @"lambda.8"(ptr %m1, i8 %t0)
  ret void
}

$"?m@?$B@US@@@@QEAAXUS@@@Z" = comdat any

define internal void @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  call void @"?add@@YAXPEBD@Z"(ptr @.str.8)
  ret void
}

define linkonce_odr dso_local void @"?s@?$B@H@@SAXXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v25, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.11"(ptr %v25, i32 1)
  ret void
}

$"?s@?$B@H@@SAXXZ" = comdat any

define internal void @"lambda.12"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.9)
  ret void
}

define linkonce_odr dso_local void @"??$ft@H@@YAXH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  call void @"lambda.12"(ptr %m0)
  ret void
}

$"??$ft@H@@YAXH@Z" = comdat any

define internal void @"lambda.13"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.10)
  ret void
}

define linkonce_odr dso_local void @"??$ft@US@@@@YAXUS@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v28 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v28, align 1
  call void @"lambda.13"(ptr %m0)
  ret void
}

$"??$ft@US@@@@YAXUS@@@Z" = comdat any

define internal void @"?add@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v12 = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %a0, ptr %v12, align 8
  store i32 0, ptr %v14, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v14, align 4
  %t4 = mul i32 %t3, 31
  %t5 = load ptr, ptr %v12, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v12, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr %v14, align 4
  br label %L1
L3:
  %t10 = load i32, ptr @"?total@@3HA", align 4
  %t11 = mul nsw i32 %t10, 7
  %t12 = load i32, ptr %v14, align 4
  %t13 = urem i32 %t12, 100000
  %t14 = add nsw i32 %t11, %t13
  store i32 %t14, ptr @"?total@@3HA", align 4
  ret void
}

define internal i32 @"lambda.14"(ptr %closure) {
L0:
  call void @"?add@@YAXPEBD@Z"(ptr @.str.11)
  ret i32 1
}

define linkonce_odr dso_local ptr @"??0K@n@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"lambda.14"(ptr %m0)
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0K@n@@QEAA@XZ" = comdat any

define internal void @"?d@@YAXP6AXXZ@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v45, align 8
  call void %t0()
  ret void
}

@.str.0 = private unnamed_addr constant [33 x i8] c"G::(anonymous class)::operator()\00", align 1

@.str.1 = private unnamed_addr constant [38 x i8] c"H<int>::(anonymous class)::operator()\00", align 1

@.str.2 = private unnamed_addr constant [33 x i8] c"n::(anonymous class)::operator()\00", align 1

@.str.3 = private unnamed_addr constant [30 x i8] c"(anonymous class)::operator()\00", align 1

@.str.4 = private unnamed_addr constant [46 x i8] c"B<int>::m(int)::(anonymous class)::operator()\00", align 1

@.str.5 = private unnamed_addr constant [82 x i8] c"B<int>::m(int)::(anonymous class)::operator()(int)::(anonymous class)::operator()\00", align 1

@.str.6 = private unnamed_addr constant [56 x i8] c"B<struct S>::m(struct S)::(anonymous class)::operator()\00", align 1

@.str.7 = private unnamed_addr constant [97 x i8] c"B<struct S>::m(struct S)::(anonymous class)::operator()(struct S)::(anonymous class)::operator()\00", align 1

@.str.8 = private unnamed_addr constant [43 x i8] c"B<int>::s()::(anonymous class)::operator()\00", align 1

@.str.9 = private unnamed_addr constant [39 x i8] c"ft(int)::(anonymous class)::operator()\00", align 1

@.str.10 = private unnamed_addr constant [44 x i8] c"ft(struct S)::(anonymous class)::operator()\00", align 1

@.str.11 = private unnamed_addr constant [36 x i8] c"n::K::(anonymous class)::operator()\00", align 1

define internal void @"lambda.0.invoke"() {
L0:
  call void @"lambda.0"(ptr null)
  ret void
}

define internal void @"lambda.1.invoke"() {
L0:
  call void @"lambda.1"(ptr null)
  ret void
}

define internal void @"lambda.3.invoke"() {
L0:
  call void @"lambda.3"(ptr null)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

