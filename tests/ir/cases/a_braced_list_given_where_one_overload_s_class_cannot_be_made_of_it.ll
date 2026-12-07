target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [16 x i8], align 8
  %m14 = alloca [8 x i8], align 4
  %m15 = alloca [16 x i8], align 8
  %v89 = alloca i32, align 4
  %v90 = alloca i32, align 4
  %v91 = alloca ptr, align 8
  store i32 5, ptr %v89, align 4
  store i32 2, ptr %v90, align 4
  store ptr @.str.0, ptr %v91, align 8
  %t0 = load i32, ptr %v89, align 4
  %t1 = call ptr @"??0Arg@@QEAA@I@Z"(ptr %m2, i32 %t0)
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??0?$TArray@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = call i32 @"?Format@F@@SAHPEBDAEBU?$TArray@UArg@@@@@Z"(ptr @.str.1, ptr %m0)
  %t5 = call ptr @"??0Arg@@QEAA@H@Z"(ptr %m6, i32 1)
  %t6 = getelementptr inbounds i8, ptr %m6, i64 4
  %t7 = call ptr @"??0Arg@@QEAA@H@Z"(ptr %t6, i32 2)
  store ptr %m6, ptr %m5, align 8
  %t8 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 2, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t9 = call ptr @"??0?$TArray@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %m4, ptr %m7)
  %t10 = call i32 @"?Format@F@@SAHPEBDAEBU?$TArray@UArg@@@@@Z"(ptr @.str.2, ptr %m4)
  %t11 = mul nsw i32 %t10, 1000
  %t12 = add nsw i32 %t4, %t11
  %t13 = load i32, ptr %v90, align 4
  %t14 = call ptr @"??0Arg@@QEAA@H@Z"(ptr %m10, i32 %t13)
  store ptr %m10, ptr %m9, align 8
  %t15 = getelementptr inbounds i8, ptr %m9, i64 8
  store i64 1, ptr %t15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m11, ptr align 8 %m9, i64 16, i1 false)
  %t16 = call ptr @"??0?$TArray@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %m8, ptr %m11)
  %t17 = call i32 @"?Format@F@@SAHPEBDAEBU?$TArray@UArg@@@@@Z"(ptr @.str.3, ptr %m8)
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t12, %t18
  %t20 = load ptr, ptr %v91, align 8
  %t21 = call ptr @"??0Arg@@QEAA@PEBD@Z"(ptr %m14, ptr %t20)
  %t22 = getelementptr inbounds i8, ptr %m14, i64 4
  %t23 = load i32, ptr %v89, align 4
  %t24 = call ptr @"??0Arg@@QEAA@I@Z"(ptr %t22, i32 %t23)
  store ptr %m14, ptr %m13, align 8
  %t25 = getelementptr inbounds i8, ptr %m13, i64 8
  store i64 2, ptr %t25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m15, ptr align 8 %m13, i64 16, i1 false)
  %t26 = call ptr @"??0?$TArray@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %m12, ptr %m15)
  %t27 = call i32 @"?Format@F@@SAHPEBDAEBU?$TArray@UArg@@@@@Z"(ptr @.str.4, ptr %m12)
  %t28 = mul nsw i32 %t27, 100000
  %t29 = add nsw i32 %t19, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@I@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v51, align 4
  %t3 = add i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Arg@@QEAA@I@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TArray@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v78, align 8
  %t3 = call i64 @"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %v78, align 8
  %t7 = call ptr @"?begin@?$initializer_list@UArg@@@std@@QEBAPEBUArg@@XZ"(ptr %t6)
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t5, %t8
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0?$TArray@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Format@F@@SAHPEBDAEBU?$TArray@UArg@@@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %a0, ptr %v85, align 8
  store ptr %a1, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Format@F@@SAHPEBDAEBU?$TArray@UArg@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v49, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Arg@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Arg@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UArg@@@std@@QEBAPEBUArg@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UArg@@@std@@QEBAPEBUArg@@XZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"s\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"z\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"w\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

