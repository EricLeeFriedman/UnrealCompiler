target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [8 x i8], align 4
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [16 x i8], align 8
  %v73 = alloca [4 x i8], align 4
  %v74 = alloca [2 x i8], align 1
  %v75 = alloca [4 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 4, i1 false)
  store i32 0, ptr %v73, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v74, ptr align 1 @.str.0, i64 2, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v75, i8 0, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v75, ptr align 1 @.str.1, i64 3, i1 false)
  %t0 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.2)
  %t1 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m4, ptr @.str.3)
  %t2 = call ptr @"??0Attr@@QEAA@AEBUStr@@H@Z"(ptr %m3, ptr %m4, i32 1)
  store ptr %m3, ptr %m2, align 8
  %t3 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 1, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m2, i64 16, i1 false)
  %t4 = call ptr @"??0?$Arr@UAttr@@@@QEAA@V?$initializer_list@UAttr@@@std@@@Z"(ptr %m1, ptr %m5)
  %t5 = call i32 @"?Rec@Tel@@QEAAHAEBUStr@@AEBU?$Arr@UAttr@@@@@Z"(ptr %v73, ptr %m0, ptr %m1)
  %t6 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m6, ptr @.str.4)
  %t7 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m10, ptr @.str.5)
  %t8 = call ptr @"??0Attr@@QEAA@AEBUStr@@H@Z"(ptr %m9, ptr %m10, i32 2)
  %t9 = getelementptr inbounds i8, ptr %m9, i64 4
  %t10 = call ptr @"??0Str@@QEAA@PEBD@Z"(ptr %m11, ptr @.str.6)
  %t11 = call ptr @"??0Attr@@QEAA@AEBUStr@@N@Z"(ptr %t9, ptr %m11, double 0x4008000000000000)
  store ptr %m9, ptr %m8, align 8
  %t12 = getelementptr inbounds i8, ptr %m8, i64 8
  store i64 2, ptr %t12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m12, ptr align 8 %m8, i64 16, i1 false)
  %t13 = call ptr @"??0?$Arr@UAttr@@@@QEAA@V?$initializer_list@UAttr@@@std@@@Z"(ptr %m7, ptr %m12)
  %t14 = call i32 @"?Rec@Tel@@QEAAHAEBUStr@@AEBU?$Arr@UAttr@@@@@Z"(ptr %v73, ptr %m6, ptr %m7)
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t5, %t15
  %t17 = sext i32 0 to i64
  %t18 = getelementptr inbounds i8, ptr %v74, i64 %t17
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t19 to i32
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t16, %t21
  %t23 = sext i32 1 to i64
  %t24 = getelementptr inbounds i8, ptr %v75, i64 %t23
  %t25 = load i8, ptr %t24, align 1
  %t26 = sext i8 %t25 to i32
  %t27 = mul nsw i32 %t26, 100000
  %t28 = add nsw i32 %t22, %t27
  ret i32 %t28
}

define linkonce_odr dso_local ptr @"??0Str@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Str@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Attr@@QEAA@AEBUStr@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  store i32 %a1, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v48, align 4
  %t3 = load ptr, ptr %v47, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Attr@@QEAA@AEBUStr@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@UAttr@@@@QEAA@V?$initializer_list@UAttr@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %v59, align 8
  %t3 = call ptr @"?begin@?$initializer_list@UAttr@@@std@@QEBAPEBUAttr@@XZ"(ptr %t2)
  store ptr %t3, ptr %m0, align 8
  %t4 = call ptr @"?end@?$initializer_list@UAttr@@@std@@QEBAPEBUAttr@@XZ"(ptr %t2)
  store ptr %t4, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load ptr, ptr %m1, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %m0, align 8
  store ptr %t8, ptr %v61, align 8
  %t9 = load ptr, ptr %v61, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, %t10
  store i32 %t13, ptr %t11, align 4
  br label %L3
L3:
  %t14 = load ptr, ptr %m0, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store ptr %t15, ptr %m0, align 8
  br label %L1
L4:
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0?$Arr@UAttr@@@@QEAA@V?$initializer_list@UAttr@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Rec@Tel@@QEAAHAEBUStr@@AEBU?$Arr@UAttr@@@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v65, align 8
  store ptr %a1, ptr %v66, align 8
  %t0 = load ptr, ptr %v66, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?Rec@Tel@@QEAAHAEBUStr@@AEBU?$Arr@UAttr@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Attr@@QEAA@AEBUStr@@N@Z"(ptr %this, ptr %a0, double %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  store double %a1, ptr %v51, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v51, align 8
  %t3 = fptosi double %t2 to i32
  %t4 = mul nsw i32 %t3, 2
  %t5 = load ptr, ptr %v50, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t4, %t7
  store i32 %t8, ptr %t1, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Attr@@QEAA@AEBUStr@@N@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UAttr@@@std@@QEBAPEBUAttr@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UAttr@@@std@@QEBAPEBUAttr@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@UAttr@@@std@@QEBAPEBUAttr@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@UAttr@@@std@@QEBAPEBUAttr@@XZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c".\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.3 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.4 = private unnamed_addr constant [2 x i8] c"y\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"A\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"B\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

