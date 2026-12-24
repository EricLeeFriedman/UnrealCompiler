target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v72 = alloca [16 x i8], align 4
  %v73 = alloca [32 x i8], align 8
  %v74 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  %v76 = alloca [8 x i8], align 4
  store i32 1, ptr %v72, align 4
  %t0 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v72, i64 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v72, i64 12
  store i32 3, ptr %t2, align 4
  %t3 = call ptr @"??0Named@@QEAA@XZ"(ptr %v73, i32 1)
  %t4 = icmp eq ptr %v72, null
  %t5 = getelementptr inbounds i8, ptr %v72, i64 8
  %t6 = select i1 %t4, ptr null, ptr %t5
  store ptr %t6, ptr %v74, align 8
  %t7 = getelementptr inbounds i8, ptr %v73, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  store ptr %t12, ptr %v75, align 8
  %t13 = getelementptr inbounds i8, ptr %v72, i64 8
  store i32 7, ptr %t13, align 4
  store ptr null, ptr %m0, align 8
  %t14 = icmp eq ptr %v73, null
  br i1 %t14, label %L2, label %L1
L1:
  %t15 = getelementptr inbounds i8, ptr %v73, i64 8
  %t16 = load ptr, ptr %t15, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  %t19 = sext i32 %t18 to i64
  %t20 = getelementptr inbounds i8, ptr %t15, i64 %t19
  store ptr %t20, ptr %m0, align 8
  br label %L2
L2:
  %t21 = load ptr, ptr %m0, align 8
  store i32 8, ptr %t21, align 4
  store i32 1, ptr %v76, align 4
  %t22 = getelementptr inbounds i8, ptr %v76, i64 4
  store i32 2, ptr %t22, align 4
  %t23 = load ptr, ptr %v74, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 1000
  %t26 = load ptr, ptr %v75, align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t25, %t28
  %t30 = getelementptr inbounds i8, ptr %v72, i64 4
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 10
  %t33 = add nsw i32 %t29, %t32
  %t34 = call i32 @"??$chosen@URoot@@ULeft@@@@YAHPEAULeft@@@Z"(ptr %v76)
  %t35 = add nsw i32 %t33, %t34
  %t36 = call i32 @"??$chosen@UOther@@ULeft@@@@YAHPEAULeft@@@Z"(ptr %v76)
  %t37 = mul nsw i32 %t36, 3
  %t38 = add nsw i32 %t35, %t37
  br i1 true, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t39 = phi i32 [ 0, %L3 ], [ 100000, %L4 ]
  %t40 = add nsw i32 %t38, %t39
  ret i32 %t40
}

define linkonce_odr dso_local ptr @"??0Named@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8Named@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store i32 1, ptr %t1, align 4
  br label %L2
L2:
  store i32 1, ptr %this, align 4
  %t2 = getelementptr inbounds i8, ptr %this, i64 4
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 4, ptr %t3, align 4
  ret ptr %this
}

$"??0Named@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@URoot@@ULeft@@@@YAHPEAULeft@@@Z"(ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  ret i32 1
}

$"??$chosen@URoot@@ULeft@@@@YAHPEAULeft@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@UOther@@ULeft@@@@YAHPEAULeft@@@Z"(ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  ret i32 2
}

$"??$chosen@UOther@@ULeft@@@@YAHPEAULeft@@@Z" = comdat any

$"??_8Named@@7B@" = comdat any

@"??_8Named@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

