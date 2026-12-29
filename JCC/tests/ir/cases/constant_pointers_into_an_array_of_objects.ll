target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?e@@3QBUE@@B" = internal constant [48 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00", align 16

@"?t@@3QBUT@@B" = internal constant <{ ptr, [16 x i8], ptr, [16 x i8], ptr, [16 x i8] }> <{ ptr @"??_7S@@6B@", [16 x i8] c"\05\00\00\00\06\00\00\00\03\00\00\00\00\00\00\00", ptr @"??_7S@@6B@", [16 x i8] c"\05\00\00\00\06\00\00\00\03\00\00\00\00\00\00\00", ptr @"??_7S@@6B@", [16 x i8] c"\05\00\00\00\06\00\00\00\03\00\00\00\00\00\00\00" }>, align 16

@"?d@@3QBUD@@B" = internal constant <{ ptr, [16 x i8], ptr, [16 x i8], ptr, [16 x i8] }> <{ ptr @"??_7D@@6B@", [16 x i8] c"\07\00\00\00\00\00\00\00\01\00\00\00\09\00\00\00", ptr @"??_7D@@6B@", [16 x i8] c"\07\00\00\00\00\00\00\00\01\00\00\00\09\00\00\00", ptr @"??_7D@@6B@", [16 x i8] c"\07\00\00\00\00\00\00\00\01\00\00\00\09\00\00\00" }>, align 16

@"?h@@3QBUHeld@@B" = internal constant [56 x i8] c"\08\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\08\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00\01\00\00\00\02\00\00\00\03\00\00\00", align 16

@"?several@@3QBQEBUB@@B" = internal constant <{ ptr, ptr, ptr }> <{ ptr getelementptr (i8, ptr @"?e@@3QBUE@@B", i64 4), ptr getelementptr (i8, ptr @"?e@@3QBUE@@B", i64 20), ptr getelementptr (i8, ptr @"?e@@3QBUE@@B", i64 36) }>, align 16

@"?both@@3UBoth@@B" = internal constant <{ ptr, ptr }> <{ ptr getelementptr (i8, ptr @"?e@@3QBUE@@B", i64 20), ptr getelementptr (i8, ptr @"?e@@3QBUE@@B", i64 4) }>, align 8

define dso_local ptr @"?get@@YAPEBUB@@H@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v62 = alloca i32, align 4
  store i32 %a0, ptr %v62, align 4
  %t0 = load i32, ptr %v62, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr getelementptr inbounds (i8, ptr @"?e@@3QBUE@@B", i64 20), ptr %m0, align 8
  br label %L3
L2:
  %t2 = load i32, ptr %v62, align 4
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L4, label %L5
L4:
  %t4 = icmp eq ptr getelementptr inbounds (i8, ptr @"?e@@3QBUE@@B", i64 32), null
  %t5 = getelementptr inbounds i8, ptr getelementptr inbounds (i8, ptr @"?e@@3QBUE@@B", i64 32), i64 4
  %t6 = select i1 %t4, ptr null, ptr %t5
  store ptr %t6, ptr %m1, align 8
  br label %L6
L5:
  %t7 = load i32, ptr %v62, align 4
  %t8 = sub nsw i32 %t7, 2
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr @"?several@@3QBQEBUB@@B", i64 %t10
  br label %L6
L6:
  %t12 = phi ptr [ %m1, %L4 ], [ %t11, %L5 ]
  br label %L3
L3:
  %t13 = phi ptr [ %m0, %L1 ], [ %t12, %L6 ]
  %t14 = load ptr, ptr %t13, align 8
  ret ptr %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  store i32 0, ptr %v65, align 4
  store i32 0, ptr %v66, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v66, align 4
  %t1 = icmp slt i32 %t0, 5
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v65, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = load i32, ptr %v66, align 4
  %t5 = call ptr @"?get@@YAPEBUB@@H@Z"(i32 %t4)
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  store i32 %t7, ptr %v65, align 4
  br label %L3
L3:
  %t8 = load i32, ptr %v66, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v66, align 4
  br label %L1
L4:
  %t10 = load i32, ptr %v65, align 4
  %t11 = mul nsw i32 %t10, 7
  %t12 = load ptr, ptr @"?both@@3UBoth@@B", align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = getelementptr inbounds i8, ptr @"?both@@3UBoth@@B", i64 8
  %t16 = load ptr, ptr %t15, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 3, %t17
  %t19 = add nsw i32 %t14, %t18
  store i32 %t19, ptr %v65, align 4
  %t20 = load i32, ptr %v65, align 4
  %t21 = mul nsw i32 %t20, 7
  %t22 = load i32, ptr getelementptr inbounds (i8, ptr @"?t@@3QBUT@@B", i64 32), align 4
  %t23 = add nsw i32 %t21, %t22
  %t24 = getelementptr inbounds i8, ptr getelementptr inbounds (i8, ptr @"?t@@3QBUT@@B", i64 48), i64 12
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 3, %t25
  %t27 = add nsw i32 %t23, %t26
  store i32 %t27, ptr %v65, align 4
  %t28 = load i32, ptr %v65, align 4
  %t29 = mul nsw i32 %t28, 7
  %t30 = load i32, ptr getelementptr inbounds (i8, ptr @"?d@@3QBUD@@B", i64 40), align 4
  %t31 = add nsw i32 %t29, %t30
  %t32 = load ptr, ptr getelementptr inbounds (i8, ptr @"?d@@3QBUD@@B", i64 48), align 8
  %t33 = getelementptr inbounds ptr, ptr %t32, i64 0
  %t34 = load ptr, ptr %t33, align 8
  %t35 = call i32 %t34(ptr getelementptr inbounds (i8, ptr @"?d@@3QBUD@@B", i64 48))
  %t36 = mul nsw i32 3, %t35
  %t37 = add nsw i32 %t31, %t36
  %t38 = load i32, ptr getelementptr inbounds (i8, ptr @"?h@@3QBUHeld@@B", i64 48), align 4
  %t39 = mul nsw i32 5, %t38
  %t40 = add nsw i32 %t37, %t39
  store i32 %t40, ptr %v65, align 4
  %t41 = load i32, ptr %v65, align 4
  ret i32 %t41
}

@"??_7S@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@S@@UEBAHXZ"], comdat, align 8

$"??_7S@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@D@@UEBAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@S@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@S@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@D@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 20
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?f@D@@UEBAHXZ" = comdat any

