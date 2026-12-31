target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?config@@3UConfig@@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?config_at@@3PEAUConfig@@EA" = dso_local global <{ ptr }> <{ ptr @"?config@@3UConfig@@A" }>, align 8

@"?all_ones@@3UAllOnes@@B" = internal constant [1 x i8] c"\00", align 1

@"?versions@@3QBUVersion@@B" = internal constant [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?one_version@@3UVersion@@B" = internal constant [4 x i8] c"\04\00\00\00", align 4

define dso_local i32 @"?as_int@@YAHAEBN@Z"(ptr %a0) {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?by_value@@YAHN@Z"(double %a0) {
L0:
  %v34 = alloca double, align 8
  store double %a0, ptr %v34, align 8
  %t0 = load double, ptr %v34, align 8
  %t1 = fptosi double %t0 to i32
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v40, align 4
  %t0 = call i32 @"?as_int@@YAHAEBN@Z"(ptr @"?max@?$Range@$01$0DC@@@2NB")
  %t1 = call i32 @"?as_int@@YAHAEBN@Z"(ptr @"?low@?$Range@$01$0DC@@@2NB")
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v40, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i32 @"?limits@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v36 = alloca i32, align 4
  %v39 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v36, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v39, ptr align 1 %m0, i64 1, i1 false)
  %t0 = sitofp i32 7 to double
  store double %t0, ptr @"?set@?$Range@$01$0DC@@@2NA", align 8
  %t1 = load i32, ptr %v36, align 4
  %t2 = call i32 @"lambda.0"(ptr %v39, i32 %t1)
  %t3 = load ptr, ptr @"?config_at@@3PEAUConfig@@EA", align 8
  %t4 = call i32 @"?as_int@@YAHAEBN@Z"(ptr @"?max@?$Range@$01$0DC@@@2NB")
  %t5 = add nsw i32 %t2, %t4
  %t6 = load double, ptr @"?low@?$Range@$01$0DC@@@2NB", align 8
  %t7 = call i32 @"?by_value@@YAHN@Z"(double %t6)
  %t8 = add nsw i32 %t5, %t7
  %t9 = load double, ptr @"?set@?$Range@$01$0DC@@@2NA", align 8
  %t10 = call i32 @"?by_value@@YAHN@Z"(double %t9)
  %t11 = add nsw i32 %t8, %t10
  %t12 = load double, ptr @"static.38.0", align 8
  %t13 = fptosi double %t12 to i32
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define dso_local i32 @"?labels@@YAH_KI@Z"(i64 %a0, i32 %a1) {
L0:
  %v47 = alloca i64, align 8
  %v48 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i64 %a0, ptr %v47, align 8
  store i32 %a1, ptr %v48, align 4
  store i32 0, ptr %v50, align 4
  %t0 = load i64, ptr %v47, align 8
  switch i64 %t0, label %L1 [
    i64 0, label %L2
    i64 18446744073709551615, label %L3
  ]
L2:
  store i32 1, ptr %v50, align 4
  br label %L1
L3:
  store i32 2, ptr %v50, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v48, align 4
  switch i32 %t1, label %L6 [
    i32 4294967295, label %L5
  ]
L5:
  %t2 = load i32, ptr %v50, align 4
  %t3 = add nsw i32 %t2, 10
  ret i32 %t3
L6:
  %t4 = load i32, ptr %v50, align 4
  ret i32 %t4
L4:
  unreachable
}

define dso_local i32 @"?format@?$Text@UVersion@@@@SAHH@Z"(i32 %a0) {
L0:
  %v71 = alloca i32, align 4
  store i32 %a0, ptr %v71, align 4
  %t0 = load i32, ptr %v71, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?format@?$Text@$$BY02$$CBUVersion@@@@SAHH@Z"(i32 %a0) {
L0:
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v73, align 4
  %t0 = load i32, ptr %v73, align 4
  %t1 = add nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?variant@@YAHAEBUName@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v99 = alloca ptr, align 8
  %v100 = alloca i32, align 4
  store ptr %a0, ptr %v99, align 8
  store i32 %a1, ptr %v100, align 4
  %t0 = load ptr, ptr %v99, align 8
  %t1 = load i32, ptr %v100, align 4
  %t2 = call ptr @"??0Pair@@QEAA@AEBUName@@H@Z"(ptr %m1, ptr %t0, i32 %t1)
  %t3 = call ptr @"??0Variant@@QEAA@AEBUPair@@@Z"(ptr %m0, ptr %m1)
  %t4 = load i32, ptr %m0, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = call i32 @"?limits@@YAHH@Z"(i32 1)
  %t1 = add nsw i32 50, 2
  %t2 = add nsw i32 %t1, 1
  %t3 = add nsw i32 %t2, 50
  %t4 = add nsw i32 %t3, 2
  %t5 = add nsw i32 %t4, 7
  %t6 = add nsw i32 %t5, 2
  %t7 = icmp ne i32 %t0, %t6
  br i1 %t7, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t8 = xor i32 0, -1
  %t9 = xor i64 0, -1
  %t10 = call i32 @"?labels@@YAH_KI@Z"(i64 %t9, i32 %t8)
  %t11 = icmp ne i32 %t10, 12
  br i1 %t11, label %L4, label %L3
L3:
  %t12 = sext i32 0 to i64
  %t13 = call i32 @"?labels@@YAH_KI@Z"(i64 %t12, i32 3)
  %t14 = icmp ne i32 %t13, 1
  br label %L4
L4:
  %t15 = phi i1 [ true, %L2 ], [ %t14, %L3 ]
  br i1 %t15, label %L6, label %L5
L5:
  %t16 = xor i32 0, -1
  %t17 = sext i32 5 to i64
  %t18 = call i32 @"?labels@@YAH_KI@Z"(i64 %t17, i32 %t16)
  %t19 = icmp ne i32 %t18, 10
  br label %L6
L6:
  %t20 = phi i1 [ true, %L4 ], [ %t19, %L5 ]
  br i1 %t20, label %L7, label %L8
L7:
  ret i32 2
L8:
  %t21 = call i32 @"?format@?$Text@UVersion@@@@SAHH@Z"(i32 1)
  %t22 = icmp ne i32 %t21, 2
  br i1 %t22, label %L10, label %L9
L9:
  %t23 = call i32 @"?format@?$Text@$$BY02$$CBUVersion@@@@SAHH@Z"(i32 1)
  %t24 = icmp ne i32 %t23, 3
  br label %L10
L10:
  %t25 = phi i1 [ true, %L8 ], [ %t24, %L9 ]
  br i1 %t25, label %L11, label %L12
L11:
  ret i32 3
L12:
  %t26 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.0)
  %t27 = call i32 @"?variant@@YAHAEBUName@@H@Z"(ptr %m0, i32 2)
  %t28 = sext i8 97 to i32
  %t29 = add nsw i32 %t28, 2
  %t30 = icmp ne i32 %t27, %t29
  br i1 %t30, label %L13, label %L14
L13:
  ret i32 4
L14:
  ret i32 0
}

define linkonce_odr dso_local ptr @"??0Pair@@QEAA@AEBUName@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v83 = alloca ptr, align 8
  %v84 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v83, align 8
  store i32 %a1, ptr %v84, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v83, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = load i32, ptr %v84, align 4
  %t8 = sext i8 %t6 to i32
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Pair@@QEAA@AEBUName@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Variant@@QEAA@AEBUPair@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v96 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v96, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v96, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Variant@@QEAA@AEBUPair@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Name@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v78 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v78, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Name@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@"static.38.0" = internal constant double 0x4000000000000000, align 8

$"?max@?$Range@$01$0DC@@@2NB" = comdat any

@"?max@?$Range@$01$0DC@@@2NB" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00I@", comdat, align 8

$"?low@?$Range@$01$0DC@@@2NB" = comdat any

@"?low@?$Range@$01$0DC@@@2NB" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\00@", comdat, align 8

$"?set@?$Range@$01$0DC@@@2NA" = comdat any

@"?set@?$Range@$01$0DC@@@2NA" = linkonce_odr dso_local global [8 x i8] c"\00\00\00\00\00\00I@", comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

