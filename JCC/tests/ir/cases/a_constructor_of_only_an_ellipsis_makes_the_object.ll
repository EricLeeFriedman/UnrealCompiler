target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = internal global i32 0, align 4

define internal void @"lambda.0"(ptr %closure) {
L0:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [4 x i8], align 4
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca [4 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca ptr, align 8
  %v55 = alloca [4 x i8], align 4
  %v56 = alloca i32, align 4
  %t0 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %v45, i32 1)
  %t1 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %v46, i32 2)
  %t2 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %v47, i32 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t3 = load i8, ptr %m1, align 1
  %t4 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %v48, i8 %t3)
  %t5 = call ptr (ptr, ...) @"??0Moved@@QEAA@ZZ"(ptr %v49, i32 1)
  %t6 = call ptr (ptr, ...) @"??0Plain@@QEAA@ZZ"(ptr %v50, ptr null)
  %t7 = call ptr (ptr, ...) @"??0Plain@@QEAA@ZZ"(ptr %v51, i32 5)
  %t8 = call ptr @"??0?$Of@UPlain@@@@QEAA@XZ"(ptr %v52)
  %t9 = call ptr @"??0Holds@@QEAA@XZ"(ptr %v53)
  %t10 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t11 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %t10, i32 7)
  store ptr %t10, ptr %v54, align 8
  %t12 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %v55, i32 8)
  %t13 = load i32, ptr %v45, align 4
  %t14 = load i32, ptr %v46, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr %v47, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = load i32, ptr %v48, align 4
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i32, ptr %v49, align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = load i32, ptr %v50, align 4
  %t23 = add nsw i32 %t21, %t22
  %t24 = load i32, ptr %v51, align 4
  %t25 = add nsw i32 %t23, %t24
  %t26 = load i32, ptr %v52, align 4
  %t27 = add nsw i32 %t25, %t26
  %t28 = load i32, ptr %v53, align 4
  %t29 = add nsw i32 %t27, %t28
  %t30 = getelementptr inbounds i8, ptr %v53, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = add nsw i32 %t29, %t31
  %t33 = load ptr, ptr %v54, align 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t32, %t34
  %t36 = load i32, ptr %v55, align 4
  %t37 = add nsw i32 %t35, %t36
  %t38 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %m2, i32 1)
  %t39 = call i32 @"?take@@YAHUAny@@@Z"(ptr %m2)
  %t40 = add nsw i32 %t37, %t39
  %t41 = call ptr (ptr, ...) @"??0Plain@@QEAA@ZZ"(ptr %m3, double 0x4004000000000000)
  %t42 = call i32 @"?look@@YAHAEBUPlain@@@Z"(ptr %m3)
  %t43 = add nsw i32 %t40, %t42
  store i32 %t43, ptr %v56, align 4
  %t44 = load ptr, ptr %v54, align 8
  %t45 = icmp ne ptr %t44, null
  br i1 %t45, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t44, i64 4)
  br label %L2
L2:
  %t46 = load i32, ptr %v56, align 4
  %t47 = mul nsw i32 %t46, 1000
  %t48 = load i32, ptr @"?made@@3HA", align 4
  %t49 = add nsw i32 %t47, %t48
  ret i32 %t49
}

define linkonce_odr dso_local ptr @"??0Any@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Any@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0Moved@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Moved@@QEAA@ZZ" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@ZZ"(ptr %this, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Plain@@QEAA@ZZ" = comdat any

define internal void @"lambda.1"(ptr %closure) {
L0:
  ret void
}

define linkonce_odr dso_local ptr @"??0?$Of@UPlain@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %m0, i64 1, i1 false)
  %t1 = load i8, ptr %m1, align 1
  %t2 = call ptr (ptr, ...) @"??0Plain@@QEAA@ZZ"(ptr %t0, i8 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Of@UPlain@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Holds@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr (ptr, ...) @"??0Plain@@QEAA@ZZ"(ptr %t1, i32 4)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr (ptr, ...) @"??0Any@@QEAA@ZZ"(ptr %t3, ptr @.str.0)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Holds@@QEAA@XZ" = comdat any

define internal i32 @"?take@@YAHUAny@@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"?look@@YAHAEBUPlain@@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

