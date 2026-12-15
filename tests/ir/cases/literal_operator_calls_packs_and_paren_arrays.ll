target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?greeting@@3PADA" = dso_local global [6 x i8] c"hello\00", align 1

define dso_local i32 @"??__K_length@@YAHPEBD_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v13 = alloca ptr, align 8
  %v14 = alloca i64, align 8
  store ptr %a0, ptr %v13, align 8
  store i64 %a1, ptr %v14, align 8
  %t0 = load i64, ptr %v14, align 8
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"?three@@YAHHMN@Z"(i32 %a0, float %a1, double %a2) {
L0:
  %v38 = alloca i32, align 4
  %v39 = alloca float, align 4
  %v40 = alloca double, align 8
  store i32 %a0, ptr %v38, align 4
  store float %a1, ptr %v39, align 4
  store double %a2, ptr %v40, align 8
  ret i32 3
}

define dso_local i32 @"?one@@YAHI@Z"(i32 %a0) {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  %v57 = alloca [1 x i8], align 1
  %t0 = call i32 @"??__K_first@@YAHPEBD@Z"(ptr @.str.1)
  %t1 = sext i8 120 to i32
  %t2 = icmp eq i32 %t0, %t1
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %v55, align 4
  %t4 = sext i32 3 to i64
  %t5 = call i32 @"??__K_length@@YAHPEBD_K@Z"(ptr @.str.2, i64 %t4)
  %t6 = icmp eq i32 %t5, 3
  %t7 = zext i1 %t6 to i32
  %t8 = mul nsw i32 %t7, 2
  %t9 = load i32, ptr %v55, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v55, align 4
  store i32 0, ptr %v56, align 4
  %t11 = call i32 @"??$which@H@@YAHAEAH@Z"(ptr %v56)
  %t12 = icmp eq i32 %t11, 1
  br i1 %t12, label %L1, label %L2
L1:
  store i32 5, ptr %m0, align 4
  %t13 = call i32 @"??$which@H@@YAH$$QEAH@Z"(ptr %m0)
  %t14 = icmp eq i32 %t13, 2
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 %t16, 4
  %t18 = load i32, ptr %v55, align 4
  %t19 = add nsw i32 %t18, %t17
  store i32 %t19, ptr %v55, align 4
  %t20 = load i8, ptr %m1, align 1
  %t21 = call i32 @"??$count@HMN@@YAHU?$tuple@HMN@@@Z"(i8 %t20)
  %t22 = icmp eq i32 %t21, 3
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 8
  %t25 = load i32, ptr %v55, align 4
  %t26 = add nsw i32 %t25, %t24
  store i32 %t26, ptr %v55, align 4
  %t27 = call i32 @"??$arity@HHMN@@YAHP6AHHMN@Z@Z"(ptr @"?three@@YAHHMN@Z")
  %t28 = icmp eq i32 %t27, 3
  %t29 = zext i1 %t28 to i32
  %t30 = mul nsw i32 %t29, 16
  %t31 = load i32, ptr %v55, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v55, align 4
  %t33 = call ptr @"??0?$Holder@HI@@QEAA@P6AHI@Z@Z"(ptr %v57, ptr @"?one@@YAHI@Z")
  %t34 = call i32 @"?size@?$Holder@HI@@QEAAHXZ"(ptr %v57)
  %t35 = icmp eq i32 %t34, 1
  %t36 = zext i1 %t35 to i32
  %t37 = mul nsw i32 %t36, 32
  %t38 = load i32, ptr %v55, align 4
  %t39 = add nsw i32 %t38, %t37
  store i32 %t39, ptr %v55, align 4
  %t40 = sext i32 6 to i64
  %t41 = icmp eq i64 6, %t40
  br i1 %t41, label %L3, label %L4
L3:
  %t42 = sext i32 4 to i64
  %t43 = getelementptr inbounds i8, ptr @"?greeting@@3PADA", i64 %t42
  %t44 = load i8, ptr %t43, align 1
  %t45 = sext i8 %t44 to i32
  %t46 = sext i8 111 to i32
  %t47 = icmp eq i32 %t45, %t46
  br label %L4
L4:
  %t48 = phi i1 [ false, %L2 ], [ %t47, %L3 ]
  %t49 = zext i1 %t48 to i32
  %t50 = mul nsw i32 %t49, 64
  %t51 = load i32, ptr %v55, align 4
  %t52 = add nsw i32 %t51, %t50
  store i32 %t52, ptr %v55, align 4
  %t53 = load i32, ptr %v55, align 4
  ret i32 %t53
}

define linkonce_odr dso_local i32 @"??__K_first@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

$"??__K_first@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$which@H@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v17 = alloca ptr, align 8
  store ptr %a0, ptr %v17, align 8
  ret i32 1
}

$"??$which@H@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$which@H@@YAH$$QEAH@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret i32 2
}

$"??$which@H@@YAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@HMN@@YAHU?$tuple@HMN@@@Z"(i8 %a0) comdat {
L0:
  %v29 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v29, align 1
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"??$count@HMN@@YAHU?$tuple@HMN@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$arity@HHMN@@YAHP6AHHMN@Z@Z"(ptr %a0) comdat {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"??$arity@HHMN@@YAHP6AHHMN@Z@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Holder@HI@@QEAA@P6AHI@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Holder@HI@@QEAA@P6AHI@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Holder@HI@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

$"?size@?$Holder@HI@@QEAAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

