target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\80", comdat, align 1

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [1 x i8], align 1
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [8 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [1 x i8], align 1
  %m13 = alloca [8 x i8], align 8
  %m14 = alloca [8 x i8], align 8
  %v96 = alloca [8 x i8], align 8
  %v97 = alloca i32, align 4
  %t0 = call ptr @"??0?$BasicView@D@@QEAA@PEBD@Z"(ptr %v96, ptr @.str.0)
  store i32 0, ptr %v97, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v96, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call ptr @"??0?$BasicView@D@@QEAA@PEBD@Z"(ptr %m2, ptr @.str.1)
  %t3 = load i64, ptr %m2, align 8
  %t4 = call i8 @"??$?__MD@@YA?AUstrong_ordering@std@@U?$BasicView@D@@0@Z"(i64 %t1, i64 %t3)
  store i8 %t4, ptr %m0, align 1
  %t5 = load i8, ptr %m0, align 1
  %t6 = call zeroext i1 @"??Mstd@@YA_NUstrong_ordering@0@H@Z"(i8 %t5, i32 0)
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load i32, ptr %v97, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v97, align 4
  br label %L2
L2:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %v96, i64 8, i1 false)
  %t9 = load i64, ptr %m4, align 8
  %t10 = call ptr @"??0?$BasicView@D@@QEAA@PEBD@Z"(ptr %m5, ptr @.str.2)
  %t11 = load i64, ptr %m5, align 8
  %t12 = call i8 @"??$?__MD@@YA?AUstrong_ordering@std@@U?$BasicView@D@@0@Z"(i64 %t9, i64 %t11)
  store i8 %t12, ptr %m3, align 1
  %t13 = load i8, ptr %m3, align 1
  %t14 = sub i8 0, %t13
  store i8 %t14, ptr %m3, align 1
  %t15 = load i8, ptr %m3, align 1
  %t16 = call zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %t15, i32 0)
  br i1 %t16, label %L3, label %L4
L3:
  %t17 = load i32, ptr %v97, align 4
  %t18 = add nsw i32 %t17, 2
  store i32 %t18, ptr %v97, align 4
  br label %L4
L4:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %v96, i64 8, i1 false)
  %t19 = load i64, ptr %m7, align 8
  %t20 = call ptr @"??0?$BasicView@D@@QEAA@PEBD@Z"(ptr %m8, ptr @.str.3)
  %t21 = load i64, ptr %m8, align 8
  %t22 = call i8 @"??$?__MD@@YA?AUstrong_ordering@std@@U?$BasicView@D@@0@Z"(i64 %t19, i64 %t21)
  store i8 %t22, ptr %m6, align 1
  %t23 = load i8, ptr %m6, align 1
  %t24 = sub i8 0, %t23
  store i8 %t24, ptr %m6, align 1
  %t25 = load i8, ptr %m6, align 1
  %t26 = call zeroext i1 @"??Mstd@@YA_NUstrong_ordering@0@H@Z"(i8 %t25, i32 0)
  br i1 %t26, label %L5, label %L6
L5:
  %t27 = load i32, ptr %v97, align 4
  %t28 = add nsw i32 %t27, 4
  store i32 %t28, ptr %v97, align 4
  br label %L6
L6:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %v96, i64 8, i1 false)
  %t29 = load i64, ptr %m10, align 8
  %t30 = call ptr @"??0?$BasicView@D@@QEAA@PEBD@Z"(ptr %m11, ptr @.str.4)
  %t31 = load i64, ptr %m11, align 8
  %t32 = call i8 @"??$?__MD@@YA?AUstrong_ordering@std@@U?$BasicView@D@@0@Z"(i64 %t29, i64 %t31)
  store i8 %t32, ptr %m9, align 1
  %t33 = load i8, ptr %m9, align 1
  %t34 = sub i8 0, %t33
  store i8 %t34, ptr %m9, align 1
  %t35 = load i8, ptr %m9, align 1
  %t36 = call zeroext i1 @"??8std@@YA_NUstrong_ordering@0@H@Z"(i8 %t35, i32 0)
  br i1 %t36, label %L7, label %L8
L7:
  %t37 = load i32, ptr %v97, align 4
  %t38 = add nsw i32 %t37, 8
  store i32 %t38, ptr %v97, align 4
  br label %L8
L8:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m13, ptr align 8 %v96, i64 8, i1 false)
  %t39 = load i64, ptr %m13, align 8
  %t40 = call ptr @"??0?$BasicView@D@@QEAA@PEBD@Z"(ptr %m14, ptr @.str.5)
  %t41 = load i64, ptr %m14, align 8
  %t42 = call i8 @"??$?__MD@@YA?AUstrong_ordering@std@@U?$BasicView@D@@0@Z"(i64 %t39, i64 %t41)
  store i8 %t42, ptr %m12, align 1
  %t43 = load i8, ptr %m12, align 1
  %t44 = sub i8 0, %t43
  store i8 %t44, ptr %m12, align 1
  %t45 = load i8, ptr %m12, align 1
  %t46 = call zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %t45, i32 0)
  br i1 %t46, label %L9, label %L10
L9:
  %t47 = load i32, ptr %v97, align 4
  %t48 = add nsw i32 %t47, 16
  store i32 %t48, ptr %v97, align 4
  br label %L10
L10:
  %t49 = load i32, ptr %v97, align 4
  ret i32 %t49
}

define linkonce_odr dso_local ptr @"??0?$BasicView@D@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v85, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v85, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$BasicView@D@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local i8 @"??$?__MD@@YA?AUstrong_ordering@std@@U?$BasicView@D@@0@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v88 = alloca [8 x i8], align 8
  %v89 = alloca [8 x i8], align 8
  %v92 = alloca ptr, align 8
  %v93 = alloca ptr, align 8
  store i64 %a0, ptr %v88, align 8
  store i64 %a1, ptr %v89, align 8
  %t0 = load ptr, ptr %v88, align 8
  store ptr %t0, ptr %v92, align 8
  %t1 = load ptr, ptr %v89, align 8
  store ptr %t1, ptr %v93, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %v92, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = icmp ne i8 %t3, 0
  br i1 %t4, label %L4, label %L5
L4:
  %t5 = load ptr, ptr %v92, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = load ptr, ptr %v93, align 8
  %t8 = load i8, ptr %t7, align 1
  %t9 = sext i8 %t6 to i32
  %t10 = sext i8 %t8 to i32
  %t11 = icmp eq i32 %t9, %t10
  br label %L5
L5:
  %t12 = phi i1 [ false, %L1 ], [ %t11, %L4 ]
  br i1 %t12, label %L2, label %L3
L2:
  %t13 = load ptr, ptr %v92, align 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 1
  store ptr %t14, ptr %v92, align 8
  %t15 = load ptr, ptr %v93, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 1
  store ptr %t16, ptr %v93, align 8
  br label %L1
L3:
  %t17 = load ptr, ptr %v92, align 8
  %t18 = load i8, ptr %t17, align 1
  %t19 = load ptr, ptr %v93, align 8
  %t20 = load i8, ptr %t19, align 1
  %t21 = sext i8 %t18 to i32
  %t22 = sext i8 %t20 to i32
  %t23 = icmp slt i32 %t21, %t22
  br i1 %t23, label %L6, label %L7
L6:
  br label %L8
L7:
  %t24 = load ptr, ptr %v92, align 8
  %t25 = load i8, ptr %t24, align 1
  %t26 = load ptr, ptr %v93, align 8
  %t27 = load i8, ptr %t26, align 1
  %t28 = sext i8 %t25 to i32
  %t29 = sext i8 %t27 to i32
  %t30 = icmp sgt i32 %t28, %t29
  br i1 %t30, label %L9, label %L10
L9:
  br label %L11
L10:
  br label %L11
L11:
  %t31 = phi ptr [ @"?greater@strong_ordering@std@@2U12@B", %L9 ], [ @"?equal@strong_ordering@std@@2U12@B", %L10 ]
  br label %L8
L8:
  %t32 = phi ptr [ @"?less@strong_ordering@std@@2U12@B", %L6 ], [ %t31, %L11 ]
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t32, i64 1, i1 false)
  %t33 = load i8, ptr %m0, align 1
  ret i8 %t33
}

$"??$?__MD@@YA?AUstrong_ordering@std@@U?$BasicView@D@@0@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??Mstd@@YA_NUstrong_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v55 = alloca [1 x i8], align 1
  %v56 = alloca i32, align 4
  store i8 %a0, ptr %v55, align 1
  store i32 %a1, ptr %v56, align 4
  %t0 = load i8, ptr %v55, align 1
  %t1 = sub nsw i32 0, 1
  %t2 = sext i8 %t0 to i32
  %t3 = icmp eq i32 %t2, %t1
  ret i1 %t3
}

$"??Mstd@@YA_NUstrong_ordering@0@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??Ostd@@YA_NUstrong_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v58 = alloca [1 x i8], align 1
  %v59 = alloca i32, align 4
  store i8 %a0, ptr %v58, align 1
  store i32 %a1, ptr %v59, align 4
  %t0 = load i8, ptr %v58, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = icmp eq i32 %t1, 1
  ret i1 %t2
}

$"??Ostd@@YA_NUstrong_ordering@0@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8std@@YA_NUstrong_ordering@0@H@Z"(i8 %a0, i32 %a1) comdat {
L0:
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca i32, align 4
  store i8 %a0, ptr %v52, align 1
  store i32 %a1, ptr %v53, align 4
  %t0 = load i8, ptr %v52, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = icmp eq i32 %t1, 0
  ret i1 %t2
}

$"??8std@@YA_NUstrong_ordering@0@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"abd\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"abd\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"abb\00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"abz\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

