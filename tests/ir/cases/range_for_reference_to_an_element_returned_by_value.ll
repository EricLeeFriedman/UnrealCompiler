target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Alive@@3HA" = internal global i32 0, align 4

@"?Bad@@3HA" = internal global i32 0, align 4

define dso_local void @"?Make@@YA?AUFTmp@@H@Z"(ptr sret([8 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = call ptr @"??0FTmp@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local ptr @"?Pick@@YAAEBUFTmp@@AEBU1@0_N@Z"(ptr %a0, ptr %a1, i1 zeroext %a2) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i8, align 1
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v27, align 1
  %t1 = load i8, ptr %v27, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v25, align 8
  br label %L3
L2:
  %t4 = load ptr, ptr %v26, align 8
  br label %L3
L3:
  %t5 = phi ptr [ %t3, %L1 ], [ %t4, %L2 ]
  ret ptr %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [8 x i8], align 4
  %m7 = alloca [8 x i8], align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca [8 x i8], align 4
  %v52 = alloca i32, align 4
  %v53 = alloca ptr, align 8
  store i32 0, ptr %v42, align 4
  store i32 0, ptr %v43, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v43, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v43, align 4
  %t3 = mul nsw i32 %t2, 10
  call void @"?Make@@YA?AUFTmp@@H@Z"(ptr sret([8 x i8]) align 4 %m0, i32 %t3)
  store ptr %m0, ptr %v44, align 8
  %t4 = load i32, ptr %v43, align 4
  %t5 = icmp eq i32 %t4, 2
  br i1 %t5, label %L5, label %L6
L5:
  call void @"??1FTmp@@QEAA@XZ"(ptr %m0)
  br label %L3
L6:
  %t6 = load ptr, ptr %v44, align 8
  %t7 = call i32 @"?Get@FTmp@@QEBAHXZ"(ptr %t6)
  %t8 = load i32, ptr %v42, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v42, align 4
  call void @"??1FTmp@@QEAA@XZ"(ptr %m0)
  br label %L3
L3:
  %t10 = load i32, ptr %v43, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v43, align 4
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 5, ptr %m1, align 4
  call void @"?begin@FRange@@QEBA?AUIt@1@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %m2)
  call void @"?end@FRange@@QEBA?AUIt@1@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %m3)
  br label %L7
L7:
  %t12 = call zeroext i1 @"??9It@FRange@@QEBA_NAEBU01@@Z"(ptr %m2, ptr %m3)
  br i1 %t12, label %L8, label %L10
L8:
  call void @"??DIt@FRange@@QEBA?AUFTmp@@XZ"(ptr %m2, ptr sret([8 x i8]) align 4 %m4)
  store ptr %m4, ptr %v45, align 8
  %t13 = load ptr, ptr %v45, align 8
  %t14 = call i32 @"?Get@FTmp@@QEBAHXZ"(ptr %t13)
  %t15 = add nsw i32 %t14, 1
  call void @"?Make@@YA?AUFTmp@@H@Z"(ptr sret([8 x i8]) align 4 %m5, i32 %t15)
  store ptr %m5, ptr %v46, align 8
  %t16 = load ptr, ptr %v46, align 8
  %t17 = call i32 @"?Get@FTmp@@QEBAHXZ"(ptr %t16)
  %t18 = mul nsw i32 %t17, 3
  %t19 = load i32, ptr %v42, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v42, align 4
  %t21 = load ptr, ptr %v45, align 8
  %t22 = call i32 @"?Get@FTmp@@QEBAHXZ"(ptr %t21)
  %t23 = icmp eq i32 %t22, 9
  br i1 %t23, label %L11, label %L12
L11:
  call void @"??1FTmp@@QEAA@XZ"(ptr %m5)
  call void @"??1FTmp@@QEAA@XZ"(ptr %m4)
  br label %L10
L12:
  call void @"??1FTmp@@QEAA@XZ"(ptr %m5)
  call void @"??1FTmp@@QEAA@XZ"(ptr %m4)
  br label %L9
L9:
  %t24 = call ptr @"??EIt@FRange@@QEAAAEAU01@XZ"(ptr %m2)
  br label %L7
L10:
  br i1 true, label %L13, label %L14
L13:
  call void @"?Make@@YA?AUFTmp@@H@Z"(ptr sret([8 x i8]) align 4 %m6, i32 7)
  br label %L15
L14:
  call void @"?Make@@YA?AUFTmp@@H@Z"(ptr sret([8 x i8]) align 4 %m6, i32 8)
  br label %L15
L15:
  store ptr %m6, ptr %v47, align 8
  %t25 = load ptr, ptr %v47, align 8
  %t26 = call i32 @"?Get@FTmp@@QEBAHXZ"(ptr %t25)
  %t27 = mul nsw i32 %t26, 100
  %t28 = load i32, ptr %v42, align 4
  %t29 = add nsw i32 %t28, %t27
  store i32 %t29, ptr %v42, align 4
  call void @"??1FTmp@@QEAA@XZ"(ptr %m6)
  store i32 0, ptr %v48, align 4
  store i32 0, ptr %v49, align 4
  br label %L16
L16:
  %t30 = load i32, ptr %v49, align 4
  %t31 = icmp slt i32 %t30, 3
  br i1 %t31, label %L17, label %L19
L17:
  %t32 = load i32, ptr %v49, align 4
  %t33 = call ptr @"??0FTmp@@QEAA@H@Z"(ptr %v50, i32 %t32)
  %t34 = load i32, ptr %v49, align 4
  %t35 = add nsw i32 %t34, 1
  %t36 = call ptr @"??0FTmp@@QEAA@H@Z"(ptr %v51, i32 %t35)
  %t37 = load i32, ptr %v49, align 4
  %t38 = and i32 %t37, 1
  %t39 = icmp ne i32 %t38, 0
  %t40 = call ptr @"?Pick@@YAAEBUFTmp@@AEBU1@0_N@Z"(ptr %v50, ptr %v51, i1 zeroext %t39)
  %t41 = call i32 @"?Get@FTmp@@QEBAHXZ"(ptr %t40)
  %t42 = load i32, ptr %v48, align 4
  %t43 = add nsw i32 %t42, %t41
  store i32 %t43, ptr %v48, align 4
  call void @"??1FTmp@@QEAA@XZ"(ptr %v51)
  call void @"??1FTmp@@QEAA@XZ"(ptr %v50)
  br label %L18
L18:
  %t44 = load i32, ptr %v49, align 4
  %t45 = add nsw i32 %t44, 1
  store i32 %t45, ptr %v49, align 4
  br label %L16
L19:
  %t46 = load i32, ptr %v48, align 4
  %t47 = mul nsw i32 %t46, 1000
  %t48 = load i32, ptr %v42, align 4
  %t49 = add nsw i32 %t48, %t47
  store i32 %t49, ptr %v42, align 4
  store i32 0, ptr %v52, align 4
  br label %L20
L20:
  %t50 = load i32, ptr %v52, align 4
  %t51 = icmp slt i32 %t50, 3
  br i1 %t51, label %L21, label %L22
L21:
  %t52 = load i32, ptr %v52, align 4
  call void @"?Make@@YA?AUFTmp@@H@Z"(ptr sret([8 x i8]) align 4 %m7, i32 %t52)
  store ptr %m7, ptr %v53, align 8
  %t53 = load i32, ptr %v52, align 4
  %t54 = add nsw i32 %t53, 1
  store i32 %t54, ptr %v52, align 4
  %t55 = load i32, ptr %v52, align 4
  %t56 = icmp eq i32 %t55, 2
  br i1 %t56, label %L23, label %L24
L23:
  %t57 = load ptr, ptr %v53, align 8
  %t58 = call i32 @"?Get@FTmp@@QEBAHXZ"(ptr %t57)
  %t59 = mul nsw i32 %t58, 10000
  %t60 = load i32, ptr %v42, align 4
  %t61 = add nsw i32 %t60, %t59
  store i32 %t61, ptr %v42, align 4
  call void @"??1FTmp@@QEAA@XZ"(ptr %m7)
  br label %L20
L24:
  %t62 = load ptr, ptr %v53, align 8
  %t63 = call i32 @"?Get@FTmp@@QEBAHXZ"(ptr %t62)
  %t64 = load i32, ptr %v42, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v42, align 4
  call void @"??1FTmp@@QEAA@XZ"(ptr %m7)
  br label %L20
L22:
  %t66 = load i32, ptr %v42, align 4
  %t67 = load i32, ptr @"?Alive@@3HA", align 4
  %t68 = mul nsw i32 %t67, 1000000
  %t69 = add nsw i32 %t66, %t68
  %t70 = load i32, ptr @"?Bad@@3HA", align 4
  %t71 = mul nsw i32 %t70, 10000000
  %t72 = add nsw i32 %t69, %t71
  ret i32 %t72
}

define linkonce_odr dso_local ptr @"??0FTmp@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v17, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 23130, ptr %t3, align 4
  %t4 = load i32, ptr @"?Alive@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?Alive@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0FTmp@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1FTmp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp ne i32 %t2, 23130
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load i32, ptr @"?Bad@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?Bad@@3HA", align 4
  br label %L3
L3:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  store i32 0, ptr %t7, align 4
  %t8 = load i32, ptr @"?Alive@@3HA", align 4
  %t9 = add nsw i32 %t8, -1
  store i32 %t9, ptr @"?Alive@@3HA", align 4
  br label %L1
L1:
  %t10 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1FTmp@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?Get@FTmp@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp ne i32 %t2, 23130
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr @"?Bad@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?Bad@@3HA", align 4
  br label %L2
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  ret i32 %t7
}

$"?Get@FTmp@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?begin@FRange@@QEBA?AUIt@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 0, ptr %ret, align 4
  ret void
}

$"?begin@FRange@@QEBA?AUIt@1@XZ" = comdat any

define linkonce_odr dso_local void @"?end@FRange@@QEBA?AUIt@1@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"?end@FRange@@QEBA?AUIt@1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@FRange@@QEBA_NAEBU01@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v37, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp ne i32 %t1, %t3
  ret i1 %t4
}

$"??9It@FRange@@QEBA_NAEBU01@@Z" = comdat any

define linkonce_odr dso_local void @"??DIt@FRange@@QEBA?AUFTmp@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t1, %t3
  %t5 = call ptr @"??0FTmp@@QEAA@H@Z"(ptr %ret, i32 %t4)
  ret void
}

$"??DIt@FRange@@QEBA?AUFTmp@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@FRange@@QEAAAEAU01@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??EIt@FRange@@QEAAAEAU01@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

