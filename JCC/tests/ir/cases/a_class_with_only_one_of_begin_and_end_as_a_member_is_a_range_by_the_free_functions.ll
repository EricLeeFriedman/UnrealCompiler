target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?begin@n0@@YAPEAHAEAUT@1@@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

define dso_local ptr @"?end@n0@@YAPEAHAEAUT@1@@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = sext i32 3 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  ret ptr %t4
}

define dso_local ptr @"?begin@n0@@YAPEAHAEAUU@1@@Z"(ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  ret ptr %t0
}

define dso_local ptr @"?end@n0@@YAPEAHAEAUU@1@@Z"(ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v50 = alloca [16 x i8], align 4
  %v51 = alloca [12 x i8], align 4
  %v52 = alloca [8 x i8], align 4
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v50, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  store i32 1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 3, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 12, i1 false)
  store i32 4, ptr %v51, align 4
  %t3 = getelementptr inbounds i8, ptr %v51, i64 4
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v51, i64 8
  store i32 6, ptr %t4, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 8, i1 false)
  store i32 7, ptr %v52, align 4
  %t5 = getelementptr inbounds i8, ptr %v52, i64 4
  store i32 8, ptr %t5, align 4
  store i32 0, ptr %v53, align 4
  %t6 = call ptr @"?begin@n0@@YAPEAHAEAUT@1@@Z"(ptr %v50)
  store ptr %t6, ptr %m0, align 8
  %t7 = call ptr @"?end@n0@@YAPEAHAEAUT@1@@Z"(ptr %v50)
  store ptr %t7, ptr %m1, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = load ptr, ptr %m1, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m0, align 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %v54, align 4
  %t13 = load i32, ptr %v53, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = load i32, ptr %v54, align 4
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v53, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = call ptr @"?begin@n0@@YAPEAHAEAUU@1@@Z"(ptr %v51)
  store ptr %t19, ptr %m2, align 8
  %t20 = call ptr @"?end@n0@@YAPEAHAEAUU@1@@Z"(ptr %v51)
  store ptr %t20, ptr %m3, align 8
  br label %L5
L5:
  %t21 = load ptr, ptr %m2, align 8
  %t22 = load ptr, ptr %m3, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L6, label %L8
L6:
  %t24 = load ptr, ptr %m2, align 8
  %t25 = load i32, ptr %t24, align 4
  store i32 %t25, ptr %v55, align 4
  %t26 = load i32, ptr %v53, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = load i32, ptr %v55, align 4
  %t29 = add nsw i32 %t27, %t28
  store i32 %t29, ptr %v53, align 4
  br label %L7
L7:
  %t30 = load ptr, ptr %m2, align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 4
  store ptr %t31, ptr %m2, align 8
  br label %L5
L8:
  %t32 = call ptr @"??$begin@H@n@n0@@YAPEAHAEAU?$V@H@01@@Z"(ptr %v52)
  store ptr %t32, ptr %m4, align 8
  %t33 = call ptr @"??$end@H@n@n0@@YAPEAHAEAU?$V@H@01@@Z"(ptr %v52)
  store ptr %t33, ptr %m5, align 8
  br label %L9
L9:
  %t34 = load ptr, ptr %m4, align 8
  %t35 = load ptr, ptr %m5, align 8
  %t36 = icmp ne ptr %t34, %t35
  br i1 %t36, label %L10, label %L12
L10:
  %t37 = load ptr, ptr %m4, align 8
  %t38 = load i32, ptr %t37, align 4
  store i32 %t38, ptr %v56, align 4
  %t39 = load i32, ptr %v53, align 4
  %t40 = mul nsw i32 %t39, 10
  %t41 = load i32, ptr %v56, align 4
  %t42 = add nsw i32 %t40, %t41
  store i32 %t42, ptr %v53, align 4
  br label %L11
L11:
  %t43 = load ptr, ptr %m4, align 8
  %t44 = getelementptr inbounds i8, ptr %t43, i64 4
  store ptr %t44, ptr %m4, align 8
  br label %L9
L12:
  %t45 = load i32, ptr %v53, align 4
  %t46 = call i32 @"??$sum@UT@n0@@@n0@@YAHAEAUT@0@@Z"(ptr %v50)
  %t47 = add nsw i32 %t45, %t46
  %t48 = call i32 @"??$sum@UU@n0@@@n0@@YAHAEAUU@0@@Z"(ptr %v51)
  %t49 = add nsw i32 %t47, %t48
  %t50 = call i32 @"??$sum@U?$V@H@n@n0@@@n0@@YAHAEAU?$V@H@n@0@@Z"(ptr %v52)
  %t51 = add nsw i32 %t49, %t50
  ret i32 %t51
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca i32, align 4
  store i32 7, ptr %v58, align 4
  %t0 = load i32, ptr %v58, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v58, align 4
  %t4 = load i32, ptr %v58, align 4
  ret i32 %t4
}

define linkonce_odr dso_local ptr @"??$begin@H@n@n0@@YAPEAHAEAU?$V@H@01@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  ret ptr %t0
}

$"??$begin@H@n@n0@@YAPEAHAEAU?$V@H@01@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$end@H@n@n0@@YAPEAHAEAU?$V@H@01@@Z"(ptr %a0) comdat {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??$end@H@n@n0@@YAPEAHAEAU?$V@H@01@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@UT@n0@@@n0@@YAHAEAUT@0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v44 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store ptr %a0, ptr %v44, align 8
  store i32 0, ptr %v47, align 4
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"?begin@n0@@YAPEAHAEAUT@1@@Z"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@n0@@YAPEAHAEAUT@1@@Z"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v48, align 4
  %t8 = load i32, ptr %v47, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v48, align 4
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v47, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v47, align 4
  ret i32 %t14
}

$"??$sum@UT@n0@@@n0@@YAHAEAUT@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@UU@n0@@@n0@@YAHAEAUU@0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v44 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store ptr %a0, ptr %v44, align 8
  store i32 0, ptr %v47, align 4
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"?begin@n0@@YAPEAHAEAUU@1@@Z"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"?end@n0@@YAPEAHAEAUU@1@@Z"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v48, align 4
  %t8 = load i32, ptr %v47, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v48, align 4
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v47, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v47, align 4
  ret i32 %t14
}

$"??$sum@UU@n0@@@n0@@YAHAEAUU@0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@U?$V@H@n@n0@@@n0@@YAHAEAU?$V@H@n@0@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v44 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store ptr %a0, ptr %v44, align 8
  store i32 0, ptr %v47, align 4
  %t0 = load ptr, ptr %v44, align 8
  %t1 = call ptr @"??$begin@H@n@n0@@YAPEAHAEAU?$V@H@01@@Z"(ptr %t0)
  store ptr %t1, ptr %m0, align 8
  %t2 = call ptr @"??$end@H@n@n0@@YAPEAHAEAU?$V@H@01@@Z"(ptr %t0)
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v48, align 4
  %t8 = load i32, ptr %v47, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load i32, ptr %v48, align 4
  %t11 = add nsw i32 %t9, %t10
  store i32 %t11, ptr %v47, align 4
  br label %L3
L3:
  %t12 = load ptr, ptr %m0, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 4
  store ptr %t13, ptr %m0, align 8
  br label %L1
L4:
  %t14 = load i32, ptr %v47, align 4
  ret i32 %t14
}

$"??$sum@U?$V@H@n@n0@@@n0@@YAHAEAU?$V@H@n@0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

