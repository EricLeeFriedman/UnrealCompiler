target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [48 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [12 x i8], align 4
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [24 x i8], align 8
  %m13 = alloca [8 x i8], align 8
  %m14 = alloca [8 x i8], align 8
  %v44 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca double, align 8
  store i32 0, ptr %v44, align 4
  store ptr @.str.0, ptr %m1, align 8
  store i32 16, ptr %m2, align 4
  %t0 = call ptr @"??0?$pr@PEBDH@@QEAA@AEBQEBDAEBH@Z"(ptr %m0, ptr %m1, ptr %m2)
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr @.str.1, ptr %m3, align 8
  store i32 5, ptr %m4, align 4
  %t2 = call ptr @"??0?$pr@PEBDH@@QEAA@AEBQEBDAEBH@Z"(ptr %t1, ptr %m3, ptr %m4)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 32
  store ptr @.str.2, ptr %m5, align 8
  store i32 1, ptr %m6, align 4
  %t4 = call ptr @"??0?$pr@PEBDH@@QEAA@AEBQEBDAEBH@Z"(ptr %t3, ptr %m5, ptr %m6)
  store ptr %m0, ptr %m7, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 48
  store ptr %t5, ptr %m8, align 8
  br label %L1
L1:
  %t6 = load ptr, ptr %m7, align 8
  %t7 = load ptr, ptr %m8, align 8
  %t8 = icmp ne ptr %t6, %t7
  br i1 %t8, label %L2, label %L4
L2:
  %t9 = load ptr, ptr %m7, align 8
  store ptr %t9, ptr %v45, align 8
  %t10 = load ptr, ptr %v45, align 8
  store ptr %t10, ptr %v46, align 8
  %t11 = load ptr, ptr %v45, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  store ptr %t12, ptr %v47, align 8
  %t13 = load i32, ptr %v44, align 4
  %t14 = mul nsw i32 %t13, 7
  %t15 = load ptr, ptr %v47, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = load ptr, ptr %v46, align 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = sext i32 0 to i64
  %t20 = getelementptr inbounds i8, ptr %t18, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t21 to i32
  %t23 = mul nsw i32 %t16, %t22
  %t24 = add nsw i32 %t14, %t23
  store i32 %t24, ptr %v44, align 4
  br label %L3
L3:
  %t25 = load ptr, ptr %m7, align 8
  %t26 = getelementptr inbounds i8, ptr %t25, i64 16
  store ptr %t26, ptr %m7, align 8
  br label %L1
L4:
  %t27 = call ptr @"??0V@@QEAA@H@Z"(ptr %m9, i32 3)
  %t28 = getelementptr inbounds i8, ptr %m9, i64 4
  %t29 = call ptr @"??0V@@QEAA@H@Z"(ptr %t28, i32 4)
  %t30 = getelementptr inbounds i8, ptr %m9, i64 8
  %t31 = call ptr @"??0V@@QEAA@H@Z"(ptr %t30, i32 5)
  store ptr %m9, ptr %m10, align 8
  %t32 = getelementptr inbounds i8, ptr %m9, i64 12
  store ptr %t32, ptr %m11, align 8
  br label %L5
L5:
  %t33 = load ptr, ptr %m10, align 8
  %t34 = load ptr, ptr %m11, align 8
  %t35 = icmp ne ptr %t33, %t34
  br i1 %t35, label %L6, label %L8
L6:
  %t36 = load ptr, ptr %m10, align 8
  store ptr %t36, ptr %v48, align 8
  %t37 = load i32, ptr %v44, align 4
  %t38 = mul nsw i32 %t37, 3
  %t39 = load ptr, ptr %v48, align 8
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t38, %t40
  store i32 %t41, ptr %v44, align 4
  br label %L7
L7:
  %t42 = load ptr, ptr %m10, align 8
  %t43 = getelementptr inbounds i8, ptr %t42, i64 4
  store ptr %t43, ptr %m10, align 8
  br label %L5
L8:
  call void @"??1V@@QEAA@XZ"(ptr %t30)
  call void @"??1V@@QEAA@XZ"(ptr %t28)
  call void @"??1V@@QEAA@XZ"(ptr %m9)
  %t44 = sitofp i32 1 to double
  store double %t44, ptr %m12, align 8
  %t45 = getelementptr inbounds i8, ptr %m12, i64 8
  store double 0x4004000000000000, ptr %t45, align 8
  %t46 = getelementptr inbounds i8, ptr %m12, i64 16
  store double 0x400A000000000000, ptr %t46, align 8
  store ptr %m12, ptr %m13, align 8
  %t47 = getelementptr inbounds i8, ptr %m12, i64 24
  store ptr %t47, ptr %m14, align 8
  br label %L9
L9:
  %t48 = load ptr, ptr %m13, align 8
  %t49 = load ptr, ptr %m14, align 8
  %t50 = icmp ne ptr %t48, %t49
  br i1 %t50, label %L10, label %L12
L10:
  %t51 = load ptr, ptr %m13, align 8
  %t52 = load double, ptr %t51, align 8
  store double %t52, ptr %v49, align 8
  %t53 = load double, ptr %v49, align 8
  %t54 = sitofp i32 4 to double
  %t55 = fmul double %t53, %t54
  %t56 = fptosi double %t55 to i32
  %t57 = load i32, ptr %v44, align 4
  %t58 = add nsw i32 %t57, %t56
  store i32 %t58, ptr %v44, align 4
  br label %L11
L11:
  %t59 = load ptr, ptr %m13, align 8
  %t60 = getelementptr inbounds i8, ptr %t59, i64 8
  store ptr %t60, ptr %m13, align 8
  br label %L9
L12:
  %t61 = load i32, ptr %v44, align 4
  ret i32 %t61
}

define linkonce_odr dso_local ptr @"??0?$pr@PEBDH@@QEAA@AEBQEBDAEBH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v29, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$pr@PEBDH@@QEAA@AEBQEBDAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0V@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t0, align 4
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1V@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"yyy\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"zz\00", align 1

