target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v26 = alloca [32 x i8], align 8
  %v27 = alloca [40 x i8], align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %t0 = call ptr @"??0Most@@QEAA@XZ"(ptr %v26, i32 1)
  %t1 = call ptr @"??0Beside@@QEAA@XZ"(ptr %v27, i32 1)
  store ptr null, ptr %m0, align 8
  %t2 = icmp eq ptr %v26, null
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load ptr, ptr %v26, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %v26, i64 %t6
  store ptr %t7, ptr %m0, align 8
  br label %L2
L2:
  %t8 = load ptr, ptr %m0, align 8
  store ptr %t8, ptr %v28, align 8
  store ptr null, ptr %m1, align 8
  %t9 = icmp eq ptr %v27, null
  br i1 %t9, label %L4, label %L3
L3:
  %t10 = load ptr, ptr %v27, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %v27, i64 %t13
  store ptr %t14, ptr %m1, align 8
  br label %L4
L4:
  %t15 = load ptr, ptr %m1, align 8
  store ptr %t15, ptr %v29, align 8
  store ptr null, ptr %m2, align 8
  %t16 = icmp eq ptr %v27, null
  br i1 %t16, label %L6, label %L5
L5:
  %t17 = load ptr, ptr %v27, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %v27, i64 %t20
  store ptr %t21, ptr %m2, align 8
  br label %L6
L6:
  %t22 = load ptr, ptr %m2, align 8
  store ptr %t22, ptr %v30, align 8
  %t23 = load ptr, ptr %v28, align 8
  %t24 = load ptr, ptr %t23, align 8
  %t25 = getelementptr inbounds ptr, ptr %t24, i64 0
  %t26 = load ptr, ptr %t25, align 8
  %t27 = call i32 %t26(ptr %t23)
  %t28 = load ptr, ptr %v28, align 8
  %t29 = load ptr, ptr %t28, align 8
  %t30 = getelementptr inbounds ptr, ptr %t29, i64 1
  %t31 = load ptr, ptr %t30, align 8
  %t32 = call i32 %t31(ptr %t28)
  %t33 = mul nsw i32 %t32, 2
  %t34 = add nsw i32 %t27, %t33
  %t35 = load ptr, ptr %v29, align 8
  %t36 = load ptr, ptr %t35, align 8
  %t37 = getelementptr inbounds ptr, ptr %t36, i64 0
  %t38 = load ptr, ptr %t37, align 8
  %t39 = call i32 %t38(ptr %t35)
  %t40 = mul nsw i32 %t39, 3
  %t41 = add nsw i32 %t34, %t40
  %t42 = load ptr, ptr %v29, align 8
  %t43 = load ptr, ptr %t42, align 8
  %t44 = getelementptr inbounds ptr, ptr %t43, i64 1
  %t45 = load ptr, ptr %t44, align 8
  %t46 = call i32 %t45(ptr %t42)
  %t47 = mul nsw i32 %t46, 4
  %t48 = add nsw i32 %t41, %t47
  %t49 = load ptr, ptr %v30, align 8
  %t50 = load ptr, ptr %t49, align 8
  %t51 = getelementptr inbounds i8, ptr %t50, i64 4
  %t52 = load i32, ptr %t51, align 4
  %t53 = sext i32 %t52 to i64
  %t54 = getelementptr inbounds i8, ptr %t49, i64 %t53
  %t55 = load ptr, ptr %t54, align 8
  %t56 = getelementptr inbounds ptr, ptr %t55, i64 1
  %t57 = load ptr, ptr %t56, align 8
  %t58 = call i32 %t57(ptr %t54)
  %t59 = mul nsw i32 %t58, 5
  %t60 = add nsw i32 %t48, %t59
  ret i32 %t60
}

define linkonce_odr dso_local ptr @"??0Most@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Most@@7B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Most@@7BMiddle@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_7Base@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 16
  %t3 = call ptr @"??0Middle@@QEAA@XZ"(ptr %t2, i32 0)
  br label %L2
L2:
  %t4 = load ptr, ptr %this, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %this, i64 %t7
  store ptr @"??_7Most@@6B@", ptr %t8, align 8
  ret ptr %this
}

$"??0Most@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Beside@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Beside@@7B0@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8Beside@@7BMiddle@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Base@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 24
  %t3 = call ptr @"??0Middle@@QEAA@XZ"(ptr %t2, i32 0)
  br label %L2
L2:
  %t4 = load ptr, ptr %this, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %this, i64 %t7
  store ptr @"??_7Beside@@6B@", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 3, ptr %t9, align 4
  ret ptr %this
}

$"??0Beside@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Middle@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Middle@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  br label %L2
L2:
  %t1 = load ptr, ptr %this, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %this, i64 %t4
  store ptr @"??_7Middle@@6B@", ptr %t5, align 8
  %t6 = getelementptr inbounds i8, ptr %this, i64 8
  %t7 = sext i32 2 to i64
  store i64 %t7, ptr %t6, align 8
  ret ptr %this
}

$"??0Middle@@QEAA@XZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Base@@UEAAHXZ", ptr @"?second@Base@@UEAAHXZ"], comdat, align 8

$"??_7Base@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?second@Middle@@WPPPPPPOI@EAAHXZ"(ptr %this) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 24
  %t1 = tail call i32 @"?second@Middle@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?second@Middle@@WPPPPPPOI@EAAHXZ" = comdat any

@"??_7Most@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Base@@UEAAHXZ", ptr @"?second@Middle@@WPPPPPPOI@EAAHXZ"], comdat, align 8

$"??_7Most@@6B@" = comdat any

@"??_7Beside@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Beside@@UEAAHXZ", ptr @"?second@Middle@@WPPPPPPOI@EAAHXZ"], comdat, align 8

$"??_7Beside@@6B@" = comdat any

@"??_7Middle@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?first@Base@@UEAAHXZ", ptr @"?second@Middle@@UEAAHXZ"], comdat, align 8

$"??_7Middle@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?first@Base@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 10
}

$"?first@Base@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?second@Base@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 12
}

$"?second@Base@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?second@Middle@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 20, %t3
  ret i32 %t4
}

$"?second@Middle@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?first@Beside@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 30, %t2
  ret i32 %t3
}

$"?first@Beside@@UEAAHXZ" = comdat any

$"??_8Most@@7B0@@" = comdat any

@"??_8Most@@7B0@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 8, i32 16], comdat, align 4

$"??_8Most@@7BMiddle@@@" = comdat any

@"??_8Most@@7BMiddle@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -8], comdat, align 4

$"??_8Beside@@7B0@@" = comdat any

@"??_8Beside@@7B0@@" = linkonce_odr dso_local unnamed_addr constant [3 x i32] [i32 0, i32 16, i32 24], comdat, align 4

$"??_8Beside@@7BMiddle@@@" = comdat any

@"??_8Beside@@7BMiddle@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 -8], comdat, align 4

$"??_8Middle@@7B@" = comdat any

@"??_8Middle@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

