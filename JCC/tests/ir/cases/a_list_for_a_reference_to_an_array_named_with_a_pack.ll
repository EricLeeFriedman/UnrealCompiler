target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [12 x i8], align 4
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [1 x i8], align 1
  %m10 = alloca [12 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %v70 = alloca ptr, align 8
  %v71 = alloca i64, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t0, align 4
  store ptr %m0, ptr %v70, align 8
  %t1 = load ptr, ptr %v70, align 8
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v70, align 8
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t6, %t12
  %t14 = load ptr, ptr %v70, align 8
  %t15 = sext i32 2 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t13, %t18
  %t20 = sext i32 %t19 to i64
  store i64 %t20, ptr %v71, align 8
  %t21 = load i64, ptr %v71, align 8
  %t22 = sext i32 31 to i64
  %t23 = mul i64 %t21, %t22
  %t24 = call i64 @"??$all@$$V@@YA_KXZ"()
  %t25 = add i64 %t23, %t24
  store i64 %t25, ptr %v71, align 8
  %t26 = load i64, ptr %v71, align 8
  %t27 = sext i32 31 to i64
  %t28 = mul i64 %t26, %t27
  store i32 3, ptr %m1, align 4
  %t29 = call i64 @"??$all@H@@YA_KAEBH@Z"(ptr %m1)
  %t30 = add i64 %t28, %t29
  store i64 %t30, ptr %v71, align 8
  %t31 = load i64, ptr %v71, align 8
  %t32 = sext i32 31 to i64
  %t33 = mul i64 %t31, %t32
  store i32 4, ptr %m2, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 12, i1 false)
  store i32 1, ptr %m3, align 4
  %t34 = getelementptr inbounds i8, ptr %m3, i64 4
  store i32 2, ptr %t34, align 4
  %t35 = getelementptr inbounds i8, ptr %m3, i64 8
  store i32 3, ptr %t35, align 4
  store i32 3, ptr %m4, align 4
  %t36 = call i64 @"??$all@HUWide@@H@@YA_KAEBHAEBUWide@@0@Z"(ptr %m4, ptr %m3, ptr %m2)
  %t37 = add i64 %t33, %t36
  store i64 %t37, ptr %v71, align 8
  %t38 = load i64, ptr %v71, align 8
  %t39 = sext i32 31 to i64
  %t40 = mul i64 %t38, %t39
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 12, i1 false)
  store i32 4, ptr %m5, align 4
  %t41 = getelementptr inbounds i8, ptr %m5, i64 4
  store i32 5, ptr %t41, align 4
  %t42 = getelementptr inbounds i8, ptr %m5, i64 8
  store i32 6, ptr %t42, align 4
  %t43 = call i64 @"??$moved@UWide@@H@@YA_KUWide@@H@Z"(ptr %m5, i32 2)
  %t44 = add i64 %t40, %t43
  store i64 %t44, ptr %v71, align 8
  %t45 = load i64, ptr %v71, align 8
  %t46 = sext i32 31 to i64
  %t47 = mul i64 %t45, %t46
  %t48 = load i8, ptr %m7, align 1
  %t49 = call ptr @"??0?$Thrown@$01$$V@@QEAA@AEAY01$$CBDUBreak@0@H@Z"(ptr %m6, ptr @.str.0, i8 %t48, i32 5)
  %t50 = load i64, ptr %m6, align 8
  %t51 = add i64 %t47, %t50
  store i64 %t51, ptr %v71, align 8
  %t52 = load i64, ptr %v71, align 8
  %t53 = sext i32 31 to i64
  %t54 = mul i64 %t52, %t53
  %t55 = load i8, ptr %m9, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %m10, i8 0, i64 12, i1 false)
  store i32 2, ptr %m10, align 4
  %t56 = getelementptr inbounds i8, ptr %m10, i64 4
  store i32 2, ptr %t56, align 4
  %t57 = getelementptr inbounds i8, ptr %m10, i64 8
  store i32 2, ptr %t57, align 4
  store i32 1, ptr %m11, align 4
  %t58 = call ptr @"??0?$Thrown@$02HUWide@@@@QEAA@AEAY02$$CBDAEBHAEBUWide@@UBreak@0@H@Z"(ptr %m8, ptr @.str.1, ptr %m11, ptr %m10, i8 %t55, i32 5)
  %t59 = load i64, ptr %m8, align 8
  %t60 = add i64 %t54, %t59
  store i64 %t60, ptr %v71, align 8
  %t61 = load i64, ptr %v71, align 8
  %t62 = trunc i64 %t61 to i32
  ret i32 %t62
}

define internal i64 @"??$all@$$V@@YA_KXZ"() alwaysinline {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = sext i32 1 to i64
  %t1 = add i64 0, %t0
  %t2 = trunc i64 %t1 to i32
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t3 = call i64 @"?sum@@YA_KPEB_KH@Z"(ptr %m0, i32 %t2)
  ret i64 %t3
}

define internal i64 @"??$all@H@@YA_KAEBH@Z"(ptr %a0) alwaysinline {
L0:
  %m0 = alloca [16 x i8], align 8
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = sext i32 1 to i64
  %t1 = add i64 1, %t0
  %t2 = trunc i64 %t1 to i32
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t3 = load ptr, ptr %v73, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i64 @"?get@?$Unveil@H@@SA_KH@Z"(i32 %t4)
  store i64 %t5, ptr %m0, align 8
  %t6 = call i64 @"?sum@@YA_KPEB_KH@Z"(ptr %m0, i32 %t2)
  ret i64 %t6
}

define internal i64 @"??$all@HUWide@@H@@YA_KAEBHAEBUWide@@0@Z"(ptr %a0, ptr %a1, ptr %a2) alwaysinline {
L0:
  %m0 = alloca [32 x i8], align 8
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v75 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  store ptr %a1, ptr %v74, align 8
  store ptr %a2, ptr %v75, align 8
  %t0 = sext i32 1 to i64
  %t1 = add i64 3, %t0
  %t2 = trunc i64 %t1 to i32
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 32, i1 false)
  %t3 = load ptr, ptr %v73, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = call i64 @"?get@?$Unveil@H@@SA_KH@Z"(i32 %t4)
  store i64 %t5, ptr %m0, align 8
  %t6 = getelementptr inbounds i8, ptr %m0, i64 8
  %t7 = load ptr, ptr %v74, align 8
  %t8 = call i64 @"?get@?$Unveil@UWide@@@@SA_KAEBUWide@@@Z"(ptr %t7)
  store i64 %t8, ptr %t6, align 8
  %t9 = getelementptr inbounds i8, ptr %m0, i64 16
  %t10 = load ptr, ptr %v75, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = call i64 @"?get@?$Unveil@H@@SA_KH@Z"(i32 %t11)
  store i64 %t12, ptr %t9, align 8
  %t13 = call i64 @"?sum@@YA_KPEB_KH@Z"(ptr %m0, i32 %t2)
  ret i64 %t13
}

define internal i64 @"??$moved@UWide@@H@@YA_KUWide@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %v73 = alloca ptr, align 8
  %v74 = alloca i32, align 4
  store ptr %a0, ptr %v73, align 8
  store i32 %a1, ptr %v74, align 4
  %t0 = sext i32 1 to i64
  %t1 = add i64 2, %t0
  %t2 = trunc i64 %t1 to i32
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t3 = load ptr, ptr %v73, align 8
  call void @"?get@?$Unveil@UWide@@@@SA?AUKept@1@$$QEAUWide@@@Z"(ptr sret([12 x i8]) align 4 %m1, ptr %t3)
  %t4 = call i64 @"??BKept@?$Unveil@UWide@@@@QEBA_KXZ"(ptr %m1)
  store i64 %t4, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  %t6 = load i32, ptr %v74, align 4
  %t7 = call i64 @"?get@?$Unveil@H@@SA_KH@Z"(i32 %t6)
  store i64 %t7, ptr %t5, align 8
  %t8 = call i64 @"?sum@@YA_KPEB_KH@Z"(ptr %m0, i32 %t2)
  ret i64 %t8
}

define linkonce_odr dso_local ptr @"??0?$Thrown@$01$$V@@QEAA@AEAY01$$CBDUBreak@0@H@Z"(ptr %this, ptr %a0, i8 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v59 = alloca [1 x i8], align 1
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  store i8 %a1, ptr %v59, align 1
  store i32 %a2, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v60, align 4
  %t3 = load ptr, ptr %v57, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t2, %t7
  %t9 = sext i32 %t8 to i64
  store i64 %t9, ptr %t1, align 8
  %t10 = sext i32 1 to i64
  %t11 = add i64 0, %t10
  %t12 = trunc i64 %t11 to i32
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t13 = call i64 @"?sum@@YA_KPEB_KH@Z"(ptr %m0, i32 %t12)
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load i64, ptr %t14, align 8
  %t16 = add i64 %t15, %t13
  store i64 %t16, ptr %t14, align 8
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??0?$Thrown@$01$$V@@QEAA@AEAY01$$CBDUBreak@0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Thrown@$02HUWide@@@@QEAA@AEAY02$$CBDAEBHAEBUWide@@UBreak@0@H@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2, i8 %a3, i32 %a4) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  %v59 = alloca [1 x i8], align 1
  %v60 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  store ptr %a1, ptr %v73, align 8
  store ptr %a2, ptr %v74, align 8
  store i8 %a3, ptr %v59, align 1
  store i32 %a4, ptr %v60, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v60, align 4
  %t3 = load ptr, ptr %v57, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t2, %t7
  %t9 = sext i32 %t8 to i64
  store i64 %t9, ptr %t1, align 8
  %t10 = sext i32 1 to i64
  %t11 = add i64 2, %t10
  %t12 = trunc i64 %t11 to i32
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 24, i1 false)
  %t13 = load ptr, ptr %v73, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = call i64 @"?get@?$Unveil@H@@SA_KH@Z"(i32 %t14)
  store i64 %t15, ptr %m0, align 8
  %t16 = getelementptr inbounds i8, ptr %m0, i64 8
  %t17 = load ptr, ptr %v74, align 8
  %t18 = call i64 @"?get@?$Unveil@UWide@@@@SA_KAEBUWide@@@Z"(ptr %t17)
  store i64 %t18, ptr %t16, align 8
  %t19 = call i64 @"?sum@@YA_KPEB_KH@Z"(ptr %m0, i32 %t12)
  %t20 = load ptr, ptr %this.addr, align 8
  %t21 = load i64, ptr %t20, align 8
  %t22 = add i64 %t21, %t19
  store i64 %t22, ptr %t20, align 8
  %t23 = load ptr, ptr %this.addr, align 8
  ret ptr %t23
}

$"??0?$Thrown@$02HUWide@@@@QEAA@AEAY02$$CBDAEBHAEBUWide@@UBreak@0@H@Z" = comdat any

define internal i64 @"?sum@@YA_KPEB_KH@Z"(ptr %a0, i32 %a1) {
L0:
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v39 = alloca i64, align 8
  %v40 = alloca i32, align 4
  store ptr %a0, ptr %v36, align 8
  store i32 %a1, ptr %v37, align 4
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v39, align 8
  store i32 0, ptr %v40, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v40, align 4
  %t2 = load i32, ptr %v37, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i64, ptr %v39, align 8
  %t5 = sext i32 7 to i64
  %t6 = mul i64 %t4, %t5
  %t7 = load ptr, ptr %v36, align 8
  %t8 = load i32, ptr %v40, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 8
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = load i64, ptr %t11, align 8
  %t13 = add i64 %t6, %t12
  store i64 %t13, ptr %v39, align 8
  br label %L3
L3:
  %t14 = load i32, ptr %v40, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v40, align 4
  br label %L1
L4:
  %t16 = load i64, ptr %v39, align 8
  ret i64 %t16
}

define linkonce_odr dso_local i64 @"?get@?$Unveil@H@@SA_KH@Z"(i32 %a0) comdat {
L0:
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = sext i32 %t0 to i64
  ret i64 %t1
}

$"?get@?$Unveil@H@@SA_KH@Z" = comdat any

define linkonce_odr dso_local i64 @"?get@?$Unveil@UWide@@@@SA_KAEBUWide@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v28, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v28, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t5, %t8
  %t10 = sext i32 %t9 to i64
  ret i64 %t10
}

$"?get@?$Unveil@UWide@@@@SA_KAEBUWide@@@Z" = comdat any

define linkonce_odr dso_local void @"?get@?$Unveil@UWide@@@@SA?AUKept@1@$$QEAUWide@@@Z"(ptr sret([12 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  %t0 = load ptr, ptr %v30, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %t0, i64 12, i1 false)
  ret void
}

$"?get@?$Unveil@UWide@@@@SA?AUKept@1@$$QEAUWide@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??BKept@?$Unveil@UWide@@@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t5, %t8
  %t10 = sext i32 %t9 to i64
  ret i64 %t10
}

$"??BKept@?$Unveil@UWide@@@@QEBA_KXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"yy\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

