target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?hash@@3HA" = dso_local global i32 7, align 4

define dso_local void @"?use@@YAXPEBD@Z"(ptr %a0) {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr @"?hash@@3HA", align 4
  %t5 = mul nsw i32 %t4, 31
  %t6 = load ptr, ptr %v17, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = and i32 %t9, 16777215
  store i32 %t10, ptr @"?hash@@3HA", align 4
  br label %L3
L3:
  %t11 = load ptr, ptr %v17, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 1
  store ptr %t12, ptr %v17, align 8
  br label %L1
L4:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v88 = alloca [1 x i8], align 1
  %v89 = alloca i32, align 4
  %v90 = alloca [1 x i8], align 1
  %t0 = call ptr @"??$?0H@?$Volume@N$02@@QEAA@H@Z"(ptr %v88, i32 1)
  call void @"??$one@H@?$Volume@N$02@@QEAAXHN@Z"(ptr %v88, i32 1, double 0x4000000000000000)
  store i32 0, ptr %v89, align 4
  %t1 = call i32 @"??$of_class@H@?$Volume@N$02@@SAHPEAH@Z"(ptr %v89)
  call void @"??$nested@D@?$Volume@N$02@@QEAAXD@Z"(ptr %v88, i8 99)
  call void @"??$generic@J@?$Volume@N$02@@QEAAXJ@Z"(ptr %v88, i32 2)
  call void @"?in_a_generic_one@?$Volume@N$02@@QEAAXXZ"(ptr %v88)
  call void @"??$outside@H@?$Volume@N$02@@QEAAXH@Z"(ptr %v88, i32 1)
  call void @"??$number@$03@?$Volume@N$02@@QEAAXXZ"(ptr %v88)
  call void @"??$deep@H@Inner@?$Volume@N$02@@QEAAXH@Z"(ptr %v90, i32 1)
  %t2 = load i32, ptr @"?hash@@3HA", align 4
  ret i32 %t2
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  call void @"?use@@YAXPEBD@Z"(ptr @.str.0)
  ret void
}

define linkonce_odr dso_local ptr @"??$?0H@?$Volume@N$02@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"lambda.0"(ptr %m0)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??$?0H@?$Volume@N$02@@QEAA@H@Z" = comdat any

define internal double @"lambda.1"(ptr %closure, ptr %a0, i1 zeroext %a1) {
L0:
  %v60 = alloca ptr, align 8
  %v61 = alloca i8, align 1
  store ptr %a0, ptr %v60, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v61, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.1)
  ret double 0.0
}

define linkonce_odr dso_local void @"??$one@H@?$Volume@N$02@@QEAAXHN@Z"(ptr %this, i32 %a0, double %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  %v26 = alloca double, align 8
  %v59 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  store double %a1, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v59, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call double @"lambda.1"(ptr %v59, ptr %v62, i1 zeroext true)
  ret void
}

$"??$one@H@?$Volume@N$02@@QEAAXHN@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v30 = alloca ptr, align 8
  %v64 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v30, align 8
  store i32 %a0, ptr %v64, align 4
  call void @"?use@@YAXPEBD@Z"(ptr @.str.2)
  %t0 = load i32, ptr %v64, align 4
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$of_class@H@?$Volume@N$02@@SAHPEAH@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v30 = alloca ptr, align 8
  %v63 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  store ptr %t0, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v63, ptr align 8 %m0, i64 8, i1 false)
  %t1 = load ptr, ptr %v30, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = call i32 @"lambda.2"(ptr %v63, i32 %t2)
  ret i32 %t3
}

$"??$of_class@H@?$Volume@N$02@@SAHPEAH@Z" = comdat any

define internal void @"lambda.4"(ptr %closure, double %a0) {
L0:
  %v68 = alloca double, align 8
  store double %a0, ptr %v68, align 8
  call void @"?use@@YAXPEBD@Z"(ptr @.str.3)
  ret void
}

define internal void @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v66 = alloca i32, align 4
  %v67 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v66, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v67, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.4"(ptr %v67, double 0.0)
  ret void
}

define linkonce_odr dso_local void @"??$nested@D@?$Volume@N$02@@QEAAXD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v38 = alloca i8, align 1
  %v65 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v38, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v65, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.3"(ptr %v65, i32 1)
  ret void
}

$"??$nested@D@?$Volume@N$02@@QEAAXD@Z" = comdat any

define internal void @"lambda.6"(ptr %closure, i32 %a0, i8 %a1, ptr %a2) {
L0:
  %v70 = alloca i32, align 4
  %v71 = alloca [1 x i8], align 1
  %v72 = alloca ptr, align 8
  store i32 %a0, ptr %v70, align 4
  store i8 %a1, ptr %v71, align 1
  store ptr %a2, ptr %v72, align 8
  call void @"?use@@YAXPEBD@Z"(ptr @.str.4)
  ret void
}

define linkonce_odr dso_local void @"??$generic@J@?$Volume@N$02@@QEAAXJ@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v42 = alloca i32, align 4
  %v69 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v42, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v69, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = load i32, ptr %v42, align 4
  call void @"lambda.6"(ptr %v69, i32 %t1, i8 %t0, ptr null)
  ret void
}

$"??$generic@J@?$Volume@N$02@@QEAAXJ@Z" = comdat any

define internal void @"lambda.9"(ptr %closure, double %a0, i8 %a1) {
L0:
  %v76 = alloca double, align 8
  %v77 = alloca [1 x i8], align 1
  store double %a0, ptr %v76, align 8
  store i8 %a1, ptr %v77, align 1
  call void @"?use@@YAXPEBD@Z"(ptr @.str.5)
  ret void
}

define internal void @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v74 = alloca i32, align 4
  %v75 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v74, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v75, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  call void @"lambda.9"(ptr %v75, double 0.0, i8 %t0)
  ret void
}

define linkonce_odr dso_local void @"?in_a_generic_one@?$Volume@N$02@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v73 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v73, ptr align 1 %m0, i64 1, i1 false)
  call void @"lambda.8"(ptr %v73, i32 2)
  ret void
}

$"?in_a_generic_one@?$Volume@N$02@@QEAAXXZ" = comdat any

define internal void @"lambda.10"(ptr %closure, i32 %a0, double %a1) {
L0:
  %v85 = alloca i32, align 4
  %v86 = alloca double, align 8
  store i32 %a0, ptr %v85, align 4
  store double %a1, ptr %v86, align 8
  call void @"?use@@YAXPEBD@Z"(ptr @.str.6)
  ret void
}

define linkonce_odr dso_local void @"??$outside@H@?$Volume@N$02@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v82, align 4
  call void @"lambda.10"(ptr %m0, i32 0, double 0.0)
  ret void
}

$"??$outside@H@?$Volume@N$02@@QEAAXH@Z" = comdat any

define internal void @"lambda.11"(ptr %closure, double %a0) {
L0:
  %v78 = alloca double, align 8
  store double %a0, ptr %v78, align 8
  call void @"?use@@YAXPEBD@Z"(ptr @.str.7)
  ret void
}

define linkonce_odr dso_local void @"??$number@$03@?$Volume@N$02@@QEAAXXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"lambda.11"(ptr %m0, double 0.0)
  ret void
}

$"??$number@$03@?$Volume@N$02@@QEAAXXZ" = comdat any

define internal void @"lambda.12"(ptr %closure) {
L0:
  call void @"?use@@YAXPEBD@Z"(ptr @.str.8)
  ret void
}

define linkonce_odr dso_local void @"??$deep@H@Inner@?$Volume@N$02@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v56 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v56, align 4
  call void @"lambda.12"(ptr %m0)
  ret void
}

$"??$deep@H@Inner@?$Volume@N$02@@QEAAXH@Z" = comdat any

@.str.0 = private unnamed_addr constant [95 x i8] c"auto Volume<double, 3>::Volume(int)::(anonymous class)::operator()() const [T = double, d = 3]\00", align 1

@.str.1 = private unnamed_addr constant [117 x i8] c"auto Volume<double, 3>::one(int, double)::(anonymous class)::operator()(Box<T, d> &, bool) const [T = double, d = 3]\00", align 1

@.str.2 = private unnamed_addr constant [100 x i8] c"auto Volume<double, 3>::of_class(int *)::(anonymous class)::operator()(P) const [T = double, d = 3]\00", align 1

@.str.3 = private unnamed_addr constant [133 x i8] c"auto Volume<double, 3>::nested(char)::(anonymous class)::operator()(int)::(anonymous class)::operator()(T) const [T = double, d = 3]\00", align 1

@.str.4 = private unnamed_addr constant [142 x i8] c"auto Volume<double, 3>::generic(long)::(anonymous class)::operator()(auto, Box<double, 3>, double *) const [T = double, d = 3, x:auto = long]\00", align 1

@.str.5 = private unnamed_addr constant [161 x i8] c"auto Volume<double, 3>::in_a_generic_one()::(anonymous class)::operator()(long)::(anonymous class)::operator()(double, Box<double, 3>) const [T = double, d = 3]\00", align 1

@.str.6 = private unnamed_addr constant [100 x i8] c"auto Volume<double, 3>::outside(int)::(anonymous class)::operator()(P, T) const [T = double, d = 3]\00", align 1

@.str.7 = private unnamed_addr constant [93 x i8] c"auto Volume<double, 3>::number()::(anonymous class)::operator()(T) const [T = double, d = 3]\00", align 1

@.str.8 = private unnamed_addr constant [100 x i8] c"auto Volume<double, 3>::Inner::deep(int)::(anonymous class)::operator()() const [T = double, d = 3]\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

