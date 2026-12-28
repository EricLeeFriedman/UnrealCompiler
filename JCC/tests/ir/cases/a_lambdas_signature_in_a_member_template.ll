target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?same@@YAHPEBD0@Z"(ptr %a0, ptr %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L4, label %L5
L4:
  %t4 = load ptr, ptr %v11, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = load ptr, ptr %v12, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t5 to i32
  %t9 = sext i8 %t7 to i32
  %t10 = icmp eq i32 %t8, %t9
  br label %L5
L5:
  %t11 = phi i1 [ false, %L1 ], [ %t10, %L4 ]
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = load ptr, ptr %v11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 1
  store ptr %t13, ptr %v11, align 8
  %t14 = load ptr, ptr %v12, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 1
  store ptr %t15, ptr %v12, align 8
  br label %L1
L3:
  %t16 = load ptr, ptr %v11, align 8
  %t17 = load i8, ptr %t16, align 1
  %t18 = load ptr, ptr %v12, align 8
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t17 to i32
  %t21 = sext i8 %t19 to i32
  %t22 = icmp eq i32 %t20, %t21
  %t23 = zext i1 %t22 to i32
  ret i32 %t23
}

define dso_local i32 @"?length@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v14 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 0, ptr %v16, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %v16, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v16, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v16, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v16, align 4
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v50 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$split@$00N@?$Cache@UTraits@@@@QEAAHNI@Z"(ptr %v50, double 0x4000000000000000, i32 1)
  %t1 = call ptr @"??$name@$02@?$Cache@UTraits@@@@SAPEBDXZ"()
  %t2 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t1, ptr @.str.0)
  %t3 = mul nsw i32 %t2, 1000000
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define internal ptr @"lambda.0"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %a0, ptr %v42, align 8
  store i32 %a1, ptr %v43, align 4
  ret ptr @.str.1
}

define internal ptr @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  ret ptr @.str.2
}

define internal ptr @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v45 = alloca i32, align 4
  %v46 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v45, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v46, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call ptr @"lambda.3"(ptr %v46, ptr null)
  ret ptr %t0
}

define linkonce_odr dso_local i32 @"??$split@$00N@?$Cache@UTraits@@@@QEAAHNI@Z"(ptr %this, double %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v34 = alloca double, align 8
  %v35 = alloca i32, align 4
  %v41 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  %v48 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v34, align 8
  store i32 %a1, ptr %v35, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v44, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 8, i1 false)
  %t0 = call ptr @"lambda.0"(ptr %v41, ptr %v48, i32 1)
  %t1 = call i32 @"?length@@YAHPEBD@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 1000
  %t3 = load i32, ptr %v35, align 4
  %t4 = call ptr @"lambda.2"(ptr %v44, i32 %t3)
  %t5 = call i32 @"?length@@YAHPEBD@Z"(ptr %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"??$split@$00N@?$Cache@UTraits@@@@QEAAHNI@Z" = comdat any

define internal ptr @"lambda.4"(ptr %closure) {
L0:
  ret ptr @.str.3
}

define linkonce_odr dso_local ptr @"??$name@$02@?$Cache@UTraits@@@@SAPEBDXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"lambda.4"(ptr %m0)
  ret ptr %t0
}

$"??$name@$02@?$Cache@UTraits@@@@SAPEBDXZ" = comdat any

@.str.0 = private unnamed_addr constant [96 x i8] c"auto __cdecl Cache<Traits>::name(void)::(anonymous class)::operator()(void) const [Tr = Traits]\00", align 1

@.str.1 = private unnamed_addr constant [131 x i8] c"auto __cdecl Cache<Traits>::split(double, unsigned int)::(anonymous class)::operator()(Region<surface> &, int) const [Tr = Traits]\00", align 1

@.str.2 = private unnamed_addr constant [163 x i8] c"auto __cdecl Cache<Traits>::split(double, unsigned int)::(anonymous class)::operator()(unsigned int)::(anonymous class)::operator()(surface *) const [Tr = Traits]\00", align 1

@.str.3 = private unnamed_addr constant [92 x i8] c"auto __cdecl Cache<Traits>::name()::(anonymous class)::operator()(void) const [Tr = Traits]\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

