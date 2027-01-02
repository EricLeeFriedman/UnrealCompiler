target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_scopes@@3HA" = dso_local global i32 873702, align 4

@"?g_temporaries@@3HA" = dso_local global i32 793158, align 4

@"?g_by_base@@3HA" = dso_local global i32 440, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?g_scopes@@3HA", align 4
  %t1 = call i32 @"?scopes@@YAHXZ"()
  %t2 = icmp ne i32 %t0, %t1
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load i32, ptr @"?g_temporaries@@3HA", align 4
  %t4 = call i32 @"?temporaries@@YAHXZ"()
  %t5 = icmp ne i32 %t3, %t4
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t7 = load i32, ptr @"?g_by_base@@3HA", align 4
  %t8 = call i32 @"?by_base@@YAHXZ"()
  %t9 = icmp ne i32 %t7, %t8
  br i1 %t9, label %L6, label %L5
L5:
  %t10 = call i32 @"?rows@@YAHXZ"()
  %t11 = icmp ne i32 %t10, 2516
  br label %L6
L6:
  %t12 = phi i1 [ true, %L4 ], [ %t11, %L5 ]
  br i1 %t12, label %L8, label %L7
L7:
  %t13 = call i32 @"?links@@YAHXZ"()
  %t14 = icmp ne i32 %t13, 4321
  br label %L8
L8:
  %t15 = phi i1 [ true, %L6 ], [ %t14, %L7 ]
  br i1 %t15, label %L9, label %L10
L9:
  ret i32 2
L10:
  ret i32 0
}

define linkonce_odr dso_local i32 @"?scopes@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v45 = alloca [164 x i8], align 4
  %v46 = alloca [64 x i8], align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca [16 x i8], align 8
  %v50 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 160, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v45, i64 160
  store i32 0, ptr %t0, align 4
  %t1 = call ptr @"??0Whole@@QEAA@PEAULog@@@Z"(ptr %v46, ptr %v45)
  %t2 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %m0, ptr %v45, i32 7)
  store ptr %m0, ptr %v47, align 8
  %t3 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v46)
  %t4 = call i32 @"?by_value@@YAHUPart@@@Z"(ptr %m1)
  store i32 0, ptr %v48, align 4
  br label %L1
L1:
  %t5 = load i32, ptr %v48, align 4
  %t6 = icmp slt i32 %t5, 3
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load i32, ptr %v48, align 4
  %t8 = add nsw i32 30, %t7
  %t9 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %v49, ptr %v45, i32 %t8)
  %t10 = load i32, ptr %v48, align 4
  %t11 = icmp eq i32 %t10, 1
  br i1 %t11, label %L5, label %L6
L5:
  call void @"??1Part@@QEAA@XZ"(ptr %v49)
  br label %L4
L6:
  call void @"??1Part@@QEAA@XZ"(ptr %v49)
  br label %L3
L3:
  %t12 = load i32, ptr %v48, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v48, align 4
  br label %L1
L4:
  call void @"?made@@YA?AUPart@@PEAULog@@@Z"(ptr sret([16 x i8]) align 8 %v50, ptr %v45)
  %t14 = load ptr, ptr %v47, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 8
  %t16 = load i32, ptr %t15, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %v45, i32 %t16)
  call void @"??1Part@@QEAA@XZ"(ptr %v50)
  call void @"??1Part@@QEAA@XZ"(ptr %m0)
  call void @"??1Whole@@QEAA@XZ"(ptr %v46)
  %t17 = call i32 @"?sum@Log@@QEBAHXZ"(ptr %v45)
  ret i32 %t17
}

$"?scopes@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?temporaries@@YAHXZ"() comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  store i8 0, ptr %m4, align 1
  %v52 = alloca [164 x i8], align 4
  %v53 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 160, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v52, i64 160
  store i32 0, ptr %t0, align 4
  %t1 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %m0, ptr %v52, i32 1)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %m1, ptr %v52, i32 2)
  %t5 = call i32 @"?by_value@@YAHUPart@@@Z"(ptr %m1)
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %m2, ptr %v52, i32 3)
  %t8 = getelementptr inbounds i8, ptr %m2, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t9, 2
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %m3, ptr %v52, i32 4)
  store i8 1, ptr %m4, align 1
  %t12 = getelementptr inbounds i8, ptr %m3, i64 8
  %t13 = load i32, ptr %t12, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t14 = phi i32 [ %t13, %L1 ], [ 0, %L2 ]
  %t15 = add nsw i32 %t6, %t14
  store i32 %t15, ptr %v53, align 4
  %t16 = load i8, ptr %m4, align 1
  %t17 = icmp ne i8 %t16, 0
  br i1 %t17, label %L4, label %L5
L4:
  call void @"??1Part@@QEAA@XZ"(ptr %m3)
  store i8 0, ptr %m4, align 1
  br label %L5
L5:
  call void @"??1Part@@QEAA@XZ"(ptr %m2)
  call void @"??1Part@@QEAA@XZ"(ptr %m0)
  %t18 = load i32, ptr %v53, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %v52, i32 %t18)
  %t19 = call i32 @"?sum@Log@@QEBAHXZ"(ptr %v52)
  ret i32 %t19
}

$"?temporaries@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?by_base@@YAHXZ"() comdat {
L0:
  %v77 = alloca i32, align 4
  %v78 = alloca [8 x i8], align 8
  %v79 = alloca [8 x i8], align 8
  %v80 = alloca ptr, align 8
  store i32 0, ptr %v77, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t1 = call ptr @"??0Shape@@QEAA@PEAH@Z"(ptr %t0, ptr %v77)
  store ptr @"??_7Square@@6B@", ptr %t0, align 8
  %t2 = call ptr @"??0?$Owned@UShape@@@@QEAA@PEAUShape@@@Z"(ptr %v78, ptr %t0)
  %t3 = call ptr @"??0?$Owned@UShape@@@@QEAA@$$QEAU0@@Z"(ptr %v79, ptr %v78)
  %t4 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t5 = call ptr @"??0Shape@@QEAA@PEAH@Z"(ptr %t4, ptr %v77)
  store ptr %t4, ptr %v80, align 8
  %t6 = load ptr, ptr %v80, align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load ptr, ptr %t6, align 8
  %t9 = getelementptr inbounds ptr, ptr %t8, i64 1
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call ptr %t10(ptr %t6, i32 1)
  br label %L2
L2:
  %t12 = load i32, ptr %v77, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = load ptr, ptr %v79, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = getelementptr inbounds ptr, ptr %t15, i64 0
  %t17 = load ptr, ptr %t16, align 8
  %t18 = call i32 %t17(ptr %t14)
  %t19 = add nsw i32 %t13, %t18
  store i32 %t19, ptr %v77, align 4
  call void @"??1?$Owned@UShape@@@@QEAA@XZ"(ptr %v79)
  call void @"??1?$Owned@UShape@@@@QEAA@XZ"(ptr %v78)
  %t20 = load i32, ptr %v77, align 4
  ret i32 %t20
}

$"?by_base@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?rows@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v101 = alloca [16 x i8], align 8
  %v102 = alloca i32, align 4
  %v103 = alloca [16 x i8], align 8
  %v104 = alloca [16 x i8], align 8
  %v105 = alloca ptr, align 8
  %v106 = alloca i32, align 4
  %t0 = call ptr @"??0?$Row@H@@QEAA@XZ"(ptr %v101)
  store i32 0, ptr %v102, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v102, align 4
  %t2 = icmp slt i32 %t1, 5
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v102, align 4
  %t4 = load i32, ptr %v102, align 4
  %t5 = mul nsw i32 %t3, %t4
  store i32 %t5, ptr %m0, align 4
  call void @"?push@?$Row@H@@QEAAXAEBH@Z"(ptr %v101, ptr %m0)
  br label %L3
L3:
  %t6 = load i32, ptr %v102, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v102, align 4
  br label %L1
L4:
  %t8 = call ptr @"??0?$Row@H@@QEAA@AEBU0@@Z"(ptr %v103, ptr %v101)
  %t9 = call ptr @"??0?$Row@UPair@@@@QEAA@XZ"(ptr %v104)
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t10 = load ptr, ptr %v103, align 8
  %t11 = sext i32 4 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %m1, align 4
  %t15 = getelementptr inbounds i8, ptr %m1, i64 4
  %t16 = getelementptr inbounds i8, ptr %v103, i64 8
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %t15, align 4
  call void @"?push@?$Row@UPair@@@@QEAAXAEBUPair@@@Z"(ptr %v104, ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  store i32 1, ptr %m2, align 4
  %t18 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 2, ptr %t18, align 4
  call void @"?push@?$Row@UPair@@@@QEAAXAEBUPair@@@Z"(ptr %v104, ptr %m2)
  %t19 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  store ptr %t19, ptr %v105, align 8
  %t20 = load ptr, ptr %v104, align 8
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr %t20, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = load ptr, ptr %v104, align 8
  %t26 = sext i32 0 to i64
  %t27 = mul i64 %t26, 8
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t30, 100
  %t32 = add nsw i32 %t24, %t31
  %t33 = load ptr, ptr %v104, align 8
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = getelementptr inbounds i8, ptr %t36, i64 4
  %t38 = load i32, ptr %t37, align 4
  %t39 = mul nsw i32 %t38, 1000
  %t40 = add nsw i32 %t32, %t39
  %t41 = load ptr, ptr %v105, align 8
  store i32 %t40, ptr %t41, align 4
  %t42 = load ptr, ptr %v105, align 8
  %t43 = load i32, ptr %t42, align 4
  store i32 %t43, ptr %v106, align 4
  %t44 = load ptr, ptr %v105, align 8
  %t45 = icmp ne ptr %t44, null
  br i1 %t45, label %L5, label %L6
L5:
  call void @"??3@YAXPEAX_K@Z"(ptr %t44, i64 4)
  br label %L6
L6:
  %t46 = icmp ne ptr null, null
  br i1 %t46, label %L7, label %L8
L7:
  call void @"??3@YAXPEAX_K@Z"(ptr null, i64 4)
  br label %L8
L8:
  %t47 = load i32, ptr %v106, align 4
  call void @"??1?$Row@UPair@@@@QEAA@XZ"(ptr %v104)
  call void @"??1?$Row@H@@QEAA@XZ"(ptr %v103)
  call void @"??1?$Row@H@@QEAA@XZ"(ptr %v101)
  ret i32 %t47
}

$"?rows@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?links@@YAHXZ"() comdat {
L0:
  %v116 = alloca ptr, align 8
  %v117 = alloca i32, align 4
  %v118 = alloca i32, align 4
  %v119 = alloca ptr, align 8
  store ptr null, ptr %v116, align 8
  store i32 1, ptr %v117, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v117, align 4
  %t1 = icmp slt i32 %t0, 5
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  %t3 = load ptr, ptr %v116, align 8
  %t4 = load i32, ptr %v117, align 4
  %t5 = call ptr @"??0Link@@QEAA@HPEAU0@@Z"(ptr %t2, i32 %t4, ptr %t3)
  store ptr %t2, ptr %v116, align 8
  br label %L3
L3:
  %t6 = load i32, ptr %v117, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v117, align 4
  br label %L1
L4:
  store i32 0, ptr %v118, align 4
  br label %L5
L5:
  %t8 = load ptr, ptr %v116, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L6, label %L7
L6:
  %t10 = load i32, ptr %v118, align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load ptr, ptr %v116, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 16
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t11, %t16
  store i32 %t17, ptr %v118, align 4
  %t18 = load ptr, ptr %v116, align 8
  %t19 = load ptr, ptr %t18, align 8
  store ptr %t19, ptr %v119, align 8
  %t20 = load ptr, ptr %v116, align 8
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L8, label %L9
L8:
  call void @"??3@YAXPEAX_K@Z"(ptr %t20, i64 24)
  br label %L9
L9:
  %t22 = load ptr, ptr %v119, align 8
  store ptr %t22, ptr %v116, align 8
  br label %L5
L7:
  %t23 = load i32, ptr %v118, align 4
  ret i32 %t23
}

$"?links@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Whole@@QEAA@PEAULog@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v36, align 8
  %t2 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %t0, ptr %t1, i32 1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load ptr, ptr %v36, align 8
  %t6 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %t4, ptr %t5, i32 2)
  %t7 = getelementptr inbounds i8, ptr %t3, i64 32
  call void @llvm.memset.p0.i64(ptr align 8 %t7, i8 0, i64 32, i1 false)
  %t8 = load ptr, ptr %v36, align 8
  %t9 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %t7, ptr %t8, i32 3)
  %t10 = getelementptr inbounds i8, ptr %t7, i64 16
  %t11 = load ptr, ptr %v36, align 8
  %t12 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %t10, ptr %t11, i32 4)
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load ptr, ptr %t13, align 8
  call void @"?add@Log@@QEAAXH@Z"(ptr %t14, i32 5)
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??0Whole@@QEAA@PEAULog@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v25, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %t6, i32 %t9)
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Part@@QEAA@PEAULog@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v27, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 10
  store i32 %t8, ptr %t4, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  call void @"?add@Log@@QEAAXH@Z"(ptr %t10, i32 %t13)
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0Part@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?by_value@@YAHUPart@@@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  call void @"??1Part@@QEAA@XZ"(ptr %a0)
  ret i32 %t2
}

$"?by_value@@YAHUPart@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Part@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sub nsw i32 0, %t4
  call void @"?add@Log@@QEAAXH@Z"(ptr %t1, i32 %t5)
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Part@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?made@@YA?AUPart@@PEAULog@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  %v43 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %v43, ptr %t0, i32 6)
  %t2 = getelementptr inbounds i8, ptr %v43, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 2
  %t5 = load ptr, ptr %v41, align 8
  %t6 = call ptr @"??0Part@@QEAA@PEAULog@@H@Z"(ptr %ret, ptr %t5, i32 %t4)
  call void @"??1Part@@QEAA@XZ"(ptr %v43)
  ret void
}

$"?made@@YA?AUPart@@PEAULog@@@Z" = comdat any

define linkonce_odr dso_local void @"?add@Log@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 160
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t1, i64 %t7
  store i32 %t0, ptr %t8, align 4
  ret void
}

$"?add@Log@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"??1Whole@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = sub nsw i32 0, 5
  call void @"?add@Log@@QEAAXH@Z"(ptr %t1, i32 %t2)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 32
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t5)
  call void @"??1Part@@QEAA@XZ"(ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %t3, i64 16
  call void @"??1Part@@QEAA@XZ"(ptr %t6)
  call void @"??1Part@@QEAA@XZ"(ptr %t3)
  ret void
}

$"??1Whole@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?sum@Log@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v18, align 4
  store i32 0, ptr %v19, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v19, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 160
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t0, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load i32, ptr %v18, align 4
  %t6 = mul nsw i32 %t5, 7
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %v19, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t6, %t12
  %t14 = add nsw i32 %t13, 100
  %t15 = srem i32 %t14, 1000003
  store i32 %t15, ptr %v18, align 4
  br label %L3
L3:
  %t16 = load i32, ptr %v19, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v19, align 4
  br label %L1
L4:
  %t18 = load i32, ptr %v18, align 4
  ret i32 %t18
}

$"?sum@Log@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Shape@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Shape@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v57, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Shape@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Owned@UShape@@@@QEAA@PEAUShape@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v71 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v71, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Owned@UShape@@@@QEAA@PEAUShape@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Owned@UShape@@@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v73, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v73, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$Owned@UShape@@@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Owned@UShape@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %t1, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 1
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call ptr %t5(ptr %t1, i32 1)
  br label %L3
L3:
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Owned@UShape@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Row@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Row@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?push@?$Row@H@@QEAAXAEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = icmp ugt i64 %t4, 4611686018427387903
  %t7 = select i1 %t6, i64 -1, i64 %t5
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  store ptr %t8, ptr %v94, align 8
  store i32 0, ptr %v95, align 4
  br label %L1
L1:
  %t9 = load i32, ptr %v95, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp slt i32 %t9, %t12
  br i1 %t13, label %L2, label %L4
L2:
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = load i32, ptr %v95, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %t15, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = load ptr, ptr %v94, align 8
  %t22 = load i32, ptr %v95, align 4
  %t23 = sext i32 %t22 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t21, i64 %t24
  store i32 %t20, ptr %t25, align 4
  br label %L3
L3:
  %t26 = load i32, ptr %v95, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v95, align 4
  br label %L1
L4:
  %t28 = load ptr, ptr %v91, align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = load ptr, ptr %v94, align 8
  %t31 = load ptr, ptr %this.addr, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t33, 1
  store i32 %t34, ptr %t32, align 4
  %t35 = sext i32 %t33 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t30, i64 %t36
  store i32 %t29, ptr %t37, align 4
  %t38 = load ptr, ptr %this.addr, align 8
  %t39 = load ptr, ptr %t38, align 8
  %t40 = icmp ne ptr %t39, null
  br i1 %t40, label %L5, label %L6
L5:
  call void @"??_V@YAXPEAX@Z"(ptr %t39)
  br label %L6
L6:
  %t41 = load ptr, ptr %v94, align 8
  %t42 = load ptr, ptr %this.addr, align 8
  store ptr %t41, ptr %t42, align 8
  ret void
}

$"?push@?$Row@H@@QEAAXAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Row@H@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v93 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v88, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v88, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = icmp ugt i64 %t5, 4611686018427387903
  %t8 = select i1 %t7, i64 -1, i64 %t6
  %t9 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t8)
  call void @llvm.memset.p0.i64(ptr align 1 %t9, i8 0, i64 %t6, i1 false)
  store ptr %t9, ptr %t1, align 8
  %t10 = getelementptr inbounds i8, ptr %t1, i64 8
  %t11 = load ptr, ptr %v88, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %t10, align 4
  store i32 0, ptr %v93, align 4
  br label %L1
L1:
  %t14 = load i32, ptr %v93, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp slt i32 %t14, %t17
  br i1 %t18, label %L2, label %L4
L2:
  %t19 = load ptr, ptr %v88, align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load i32, ptr %v93, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = mul i64 %t22, 4
  %t24 = getelementptr inbounds i8, ptr %t20, i64 %t23
  %t25 = load i32, ptr %t24, align 4
  %t26 = load ptr, ptr %this.addr, align 8
  %t27 = load ptr, ptr %t26, align 8
  %t28 = load i32, ptr %v93, align 4
  %t29 = sext i32 %t28 to i64
  %t30 = mul i64 %t29, 4
  %t31 = getelementptr inbounds i8, ptr %t27, i64 %t30
  store i32 %t25, ptr %t31, align 4
  br label %L3
L3:
  %t32 = load i32, ptr %v93, align 4
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr %v93, align 4
  br label %L1
L4:
  %t34 = load ptr, ptr %this.addr, align 8
  ret ptr %t34
}

$"??0?$Row@H@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Row@UPair@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Row@UPair@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?push@?$Row@UPair@@@@QEAAXAEBUPair@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %v95 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v91, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 8
  %t6 = icmp ugt i64 %t4, 2305843009213693951
  %t7 = select i1 %t6, i64 -1, i64 %t5
  %t8 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t7)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t9 = load i64, ptr %m0, align 8
  %t10 = icmp ult i64 %t9, %t4
  br i1 %t10, label %L2, label %L3
L2:
  %t11 = getelementptr inbounds [8 x i8], ptr %t8, i64 %t9
  store i32 1, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store i32 2, ptr %t12, align 4
  %t13 = add i64 %t9, 1
  store i64 %t13, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t8, ptr %v94, align 8
  store i32 0, ptr %v95, align 4
  br label %L4
L4:
  %t14 = load i32, ptr %v95, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp slt i32 %t14, %t17
  br i1 %t18, label %L5, label %L7
L5:
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = load i32, ptr %v95, align 4
  %t22 = sext i32 %t21 to i64
  %t23 = mul i64 %t22, 8
  %t24 = getelementptr inbounds i8, ptr %t20, i64 %t23
  %t25 = load ptr, ptr %v94, align 8
  %t26 = load i32, ptr %v95, align 4
  %t27 = sext i32 %t26 to i64
  %t28 = mul i64 %t27, 8
  %t29 = getelementptr inbounds i8, ptr %t25, i64 %t28
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t29, ptr align 4 %t24, i64 8, i1 false)
  br label %L6
L6:
  %t30 = load i32, ptr %v95, align 4
  %t31 = add nsw i32 %t30, 1
  store i32 %t31, ptr %v95, align 4
  br label %L4
L7:
  %t32 = load ptr, ptr %v91, align 8
  %t33 = load ptr, ptr %v94, align 8
  %t34 = load ptr, ptr %this.addr, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t36, 1
  store i32 %t37, ptr %t35, align 4
  %t38 = sext i32 %t36 to i64
  %t39 = mul i64 %t38, 8
  %t40 = getelementptr inbounds i8, ptr %t33, i64 %t39
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t40, ptr align 4 %t32, i64 8, i1 false)
  %t41 = load ptr, ptr %this.addr, align 8
  %t42 = load ptr, ptr %t41, align 8
  %t43 = icmp ne ptr %t42, null
  br i1 %t43, label %L8, label %L9
L8:
  call void @"??_V@YAXPEAX@Z"(ptr %t42)
  br label %L9
L9:
  %t44 = load ptr, ptr %v94, align 8
  %t45 = load ptr, ptr %this.addr, align 8
  store ptr %t44, ptr %t45, align 8
  ret void
}

$"?push@?$Row@UPair@@@@QEAAXAEBUPair@@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Row@UPair@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??_V@YAXPEAX@Z"(ptr %t1)
  br label %L3
L3:
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Row@UPair@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$Row@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  call void @"??_V@YAXPEAX@Z"(ptr %t1)
  br label %L3
L3:
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Row@H@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Link@@QEAA@HPEAU0@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v112 = alloca i32, align 4
  %v113 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v112, align 4
  store ptr %a1, ptr %v113, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v113, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  %t6 = load i32, ptr %v112, align 4
  store i32 %t6, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Link@@QEAA@HPEAU0@@Z" = comdat any

@"??_7Square@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?sides@Square@@UEBAHXZ", ptr @"??_GSquare@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Square@@6B@" = comdat any

@"??_7Shape@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?sides@Shape@@UEBAHXZ", ptr @"??_GShape@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Shape@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GSquare@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Square@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GSquare@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GShape@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Shape@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GShape@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?sides@Square@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?sides@Square@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sides@Shape@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?sides@Shape@@UEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Square@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Square@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 0
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 %t9(ptr %t6)
  %t11 = add nsw i32 %t5, %t10
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load ptr, ptr %t13, align 8
  store i32 %t11, ptr %t14, align 4
  br label %L1
L1:
  %t15 = load ptr, ptr %this.addr, align 8
  call void @"??1Shape@@UEAA@XZ"(ptr %t15)
  ret void
}

$"??1Square@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Shape@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Shape@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 0
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 %t9(ptr %t6)
  %t11 = add nsw i32 %t5, %t10
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load ptr, ptr %t13, align 8
  store i32 %t11, ptr %t14, align 4
  br label %L1
L1:
  %t15 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Shape@@UEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

