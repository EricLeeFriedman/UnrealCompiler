target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?pp@@YAXUP@@@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %v31, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v31, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t8, i32 %t5, ptr %t2)
  ret void
}

define dso_local void @"?show@@YAXAEBUC@@@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %v33, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t4, ptr %t2)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %m2 = alloca [24 x i8], align 8
  %m3 = alloca [24 x i8], align 8
  %m4 = alloca [24 x i8], align 8
  %m5 = alloca [24 x i8], align 8
  %m6 = alloca [24 x i8], align 8
  %v36 = alloca [24 x i8], align 8
  %v37 = alloca [2 x [24 x i8]], align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca [24 x i8], align 8
  %v40 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 24, i1 false)
  store i32 1, ptr %v36, align 4
  %t0 = getelementptr inbounds i8, ptr %v36, i64 4
  store i32 13, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v36, i64 8
  store ptr @.str.2, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v36, i64 16
  store i32 3, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v36, i64 24, i1 false)
  call void @"?pp@@YAXUP@@@Z"(ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 24, i1 false)
  store i32 2, ptr %m1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 15, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr @.str.3, ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %m1, i64 16
  store i32 6, ptr %t5, align 4
  call void @"?pp@@YAXUP@@@Z"(ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 24, i1 false)
  store i32 3, ptr %m2, align 4
  %t6 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 15, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %m2, i64 8
  store ptr @.str.4, ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %m2, i64 16
  store i32 15, ptr %t8, align 4
  call void @"?pp@@YAXUP@@@Z"(ptr %m2)
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 48, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 24, i1 false)
  store i32 4, ptr %v37, align 4
  %t9 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 15, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v37, i64 8
  store ptr @.str.5, ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %v37, i64 16
  store i32 33, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v37, i64 24
  call void @llvm.memset.p0.i64(ptr align 8 %t12, i8 0, i64 24, i1 false)
  store i32 5, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store i32 16, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %t12, i64 8
  store ptr @.str.6, ptr %t14, align 8
  %t15 = getelementptr inbounds i8, ptr %t12, i64 16
  store i32 7, ptr %t15, align 4
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 24
  %t18 = getelementptr inbounds i8, ptr %v37, i64 %t17
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %t18, i64 24, i1 false)
  call void @"?pp@@YAXUP@@@Z"(ptr %m3)
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 24
  %t21 = getelementptr inbounds i8, ptr %v37, i64 %t20
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %t21, i64 24, i1 false)
  call void @"?pp@@YAXUP@@@Z"(ptr %m4)
  %t22 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  call void @llvm.memset.p0.i64(ptr align 8 %t22, i8 0, i64 24, i1 false)
  store i32 6, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  store i32 17, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %t22, i64 8
  store ptr @.str.7, ptr %t24, align 8
  %t25 = getelementptr inbounds i8, ptr %t22, i64 16
  store i32 17, ptr %t25, align 4
  store ptr %t22, ptr %v38, align 8
  %t26 = load ptr, ptr %v38, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %t26, i64 24, i1 false)
  call void @"?pp@@YAXUP@@@Z"(ptr %m5)
  %t27 = load ptr, ptr %v38, align 8
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t27, i64 24)
  br label %L2
L2:
  %t29 = call ptr @"??0C@@QEAA@XZ"(ptr %v39)
  call void @"?show@@YAXAEBUC@@@Z"(ptr %v39)
  %t30 = call ptr @"??0C@@QEAA@H@Z"(ptr %m6, i32 2)
  call void @"?show@@YAXAEBUC@@@Z"(ptr %m6)
  store i32 8, ptr %v40, align 4
  %t31 = load i32, ptr %v40, align 4
  %t32 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t31)
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @.str.9, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 6, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @.str.10, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  %t4 = load i32, ptr %v25, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0C@@QEAA@H@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [12 x i8] c"P %u %u %s|\00", align 1

@.str.1 = private unnamed_addr constant [9 x i8] c"C %u %s|\00", align 1

@.str.2 = private unnamed_addr constant [22 x i8] c"int __cdecl run(void)\00", align 1

@.str.3 = private unnamed_addr constant [22 x i8] c"int __cdecl run(void)\00", align 1

@.str.4 = private unnamed_addr constant [22 x i8] c"int __cdecl run(void)\00", align 1

@.str.5 = private unnamed_addr constant [22 x i8] c"int __cdecl run(void)\00", align 1

@.str.6 = private unnamed_addr constant [22 x i8] c"int __cdecl run(void)\00", align 1

@.str.7 = private unnamed_addr constant [22 x i8] c"int __cdecl run(void)\00", align 1

@.str.8 = private unnamed_addr constant [6 x i8] c"D %u|\00", align 1

@.str.9 = private unnamed_addr constant [19 x i8] c"__cdecl C::C(void)\00", align 1

@.str.10 = private unnamed_addr constant [18 x i8] c"__cdecl C::C(int)\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

