target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run1@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %v58 = alloca i32, align 4
  %v59 = alloca [24 x i8], align 8
  %v60 = alloca [24 x i8], align 8
  %v61 = alloca [24 x i8], align 8
  %v62 = alloca [24 x i8], align 8
  %v63 = alloca [24 x i8], align 8
  %v64 = alloca [24 x i8], align 8
  store i32 0, ptr %v58, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v59, i8 0, i64 24, i1 false)
  %t0 = call ptr @"??0Buf@@QEAA@H@Z"(ptr %v59, i32 3)
  %t1 = getelementptr inbounds i8, ptr %v59, i64 16
  store i32 1, ptr %t1, align 4
  %t2 = call ptr @"??0Buf@@QEAA@$$QEAU0@@Z"(ptr %v60, ptr %v59)
  %t3 = getelementptr inbounds i8, ptr %v60, i64 16
  %t4 = getelementptr inbounds i8, ptr %v59, i64 16
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %t3, align 4
  %t6 = call ptr @"??0Buf@@QEAA@AEBU0@@Z"(ptr %v61, ptr %v60)
  %t7 = getelementptr inbounds i8, ptr %v61, i64 16
  %t8 = getelementptr inbounds i8, ptr %v60, i64 16
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v62, i8 0, i64 24, i1 false)
  %t10 = call ptr @"??0Buf@@QEAA@H@Z"(ptr %v62, i32 1)
  %t11 = getelementptr inbounds i8, ptr %v62, i64 16
  store i32 2, ptr %t11, align 4
  %t12 = call ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v62, ptr %v61)
  %t13 = getelementptr inbounds i8, ptr %v62, i64 16
  %t14 = getelementptr inbounds i8, ptr %v61, i64 16
  %t15 = load i32, ptr %t14, align 4
  store i32 %t15, ptr %t13, align 4
  call void @"?make@@YA?AUPlain@@H@Z"(ptr sret([24 x i8]) align 8 %m0, i32 6)
  %t16 = call ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v62, ptr %m0)
  %t17 = getelementptr inbounds i8, ptr %v62, i64 16
  %t18 = getelementptr inbounds i8, ptr %m0, i64 16
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %t17, align 4
  call void @"??1Buf@@QEAA@XZ"(ptr %m0)
  %t20 = call ptr @"??0Declared@@QEAA@H@Z"(ptr %v63, i32 4)
  %t21 = call ptr @"??0Buf@@QEAA@$$QEAU0@@Z"(ptr %v64, ptr %v63)
  %t22 = getelementptr inbounds i8, ptr %v64, i64 16
  %t23 = getelementptr inbounds i8, ptr %v63, i64 16
  %t24 = call ptr @"??0Only@@QEAA@$$QEAU0@@Z"(ptr %t22, ptr %t23)
  %t25 = getelementptr inbounds i8, ptr %v60, i64 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = getelementptr inbounds i8, ptr %v59, i64 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t26, %t29
  %t31 = getelementptr inbounds i8, ptr %v61, i64 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 100
  %t34 = add nsw i32 %t30, %t33
  %t35 = getelementptr inbounds i8, ptr %v62, i64 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 1000
  %t38 = add nsw i32 %t34, %t37
  %t39 = getelementptr inbounds i8, ptr %v64, i64 16
  %t40 = load ptr, ptr %t39, align 8
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 10000
  %t43 = add nsw i32 %t38, %t42
  %t44 = getelementptr inbounds i8, ptr %v63, i64 16
  %t45 = load ptr, ptr %t44, align 8
  %t46 = icmp eq ptr %t45, null
  br i1 %t46, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t47 = phi i32 [ 100000, %L1 ], [ 0, %L2 ]
  %t48 = add nsw i32 %t43, %t47
  %t49 = getelementptr inbounds i8, ptr %v64, i64 8
  %t50 = load i32, ptr %t49, align 4
  %t51 = mul nsw i32 %t50, 1000000
  %t52 = add nsw i32 %t48, %t51
  store i32 %t52, ptr %v58, align 4
  %t53 = getelementptr inbounds i8, ptr %v64, i64 16
  call void @"??1Only@@QEAA@XZ"(ptr %t53)
  call void @"??1Buf@@QEAA@XZ"(ptr %v64)
  %t54 = getelementptr inbounds i8, ptr %v63, i64 16
  call void @"??1Only@@QEAA@XZ"(ptr %t54)
  call void @"??1Buf@@QEAA@XZ"(ptr %v63)
  call void @"??1Buf@@QEAA@XZ"(ptr %v62)
  call void @"??1Buf@@QEAA@XZ"(ptr %v61)
  call void @"??1Buf@@QEAA@XZ"(ptr %v60)
  call void @"??1Buf@@QEAA@XZ"(ptr %v59)
  %t55 = load i32, ptr %v58, align 4
  %t56 = call ptr @"?moves@@YAAEAHXZ"()
  %t57 = load i32, ptr %t56, align 4
  %t58 = mul nsw i32 %t57, 10000000
  %t59 = add nsw i32 %t55, %t58
  %t60 = call ptr @"?copies@@YAAEAHXZ"()
  %t61 = load i32, ptr %t60, align 4
  %t62 = mul nsw i32 %t61, 100000000
  %t63 = add nsw i32 %t59, %t62
  %t64 = call ptr @"?live@@YAAEAHXZ"()
  %t65 = load i32, ptr %t64, align 4
  %t66 = mul nsw i32 %t65, 1000000000
  %t67 = add nsw i32 %t63, %t66
  ret i32 %t67
}

define dso_local i32 @"?run2@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %v71 = alloca i32, align 4
  %v72 = alloca [8 x i8], align 8
  %v73 = alloca [24 x i8], align 8
  %v74 = alloca [24 x i8], align 8
  %t0 = call ptr @"?moves@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v71, align 4
  call void @"?give@@YA?AUOnly@@H@Z"(ptr sret([8 x i8]) align 8 %v72, i32 9)
  call void @llvm.memset.p0.i64(ptr align 8 %v73, i8 0, i64 24, i1 false)
  %t2 = call ptr @"??0Buf@@QEAA@H@Z"(ptr %v73, i32 2)
  %t3 = getelementptr inbounds i8, ptr %v73, i64 16
  store i32 5, ptr %t3, align 4
  %t4 = call ptr @"??0Buf@@QEAA@$$QEAU0@@Z"(ptr %m0, ptr %v73)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 16
  %t6 = getelementptr inbounds i8, ptr %v73, i64 16
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  call void @"?pass@@YA?AUPlain@@U1@@Z"(ptr sret([24 x i8]) align 8 %v74, ptr %m0)
  %t8 = load ptr, ptr %v72, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v74, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t9, %t12
  %t14 = getelementptr inbounds i8, ptr %v73, i64 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t13, %t16
  %t18 = call ptr @"?moves@@YAAEAHXZ"()
  %t19 = load i32, ptr %t18, align 4
  %t20 = load i32, ptr %v71, align 4
  %t21 = sub nsw i32 %t19, %t20
  %t22 = icmp sgt i32 %t21, 0
  br i1 %t22, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t23 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t24 = add nsw i32 %t17, %t23
  call void @"??1Buf@@QEAA@XZ"(ptr %v74)
  call void @"??1Buf@@QEAA@XZ"(ptr %v73)
  call void @"??1Only@@QEAA@XZ"(ptr %v72)
  ret i32 %t24
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v76 = alloca i32, align 4
  %t0 = call i32 @"?run1@@YAHXZ"()
  store i32 %t0, ptr %v76, align 4
  %t1 = load i32, ptr %v76, align 4
  %t2 = srem i32 %t1, 10000000
  %t3 = load i32, ptr %v76, align 4
  %t4 = sdiv i32 %t3, 100000000
  %t5 = mul nsw i32 %t4, 10000000
  %t6 = add nsw i32 %t2, %t5
  %t7 = call i32 @"?run2@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 3
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0Buf@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = icmp ugt i64 %t3, 4611686018427387903
  %t6 = select i1 %t5, i64 -1, i64 %t4
  %t7 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t6)
  store ptr %t7, ptr %t1, align 8
  %t8 = getelementptr inbounds i8, ptr %t1, i64 8
  %t9 = load i32, ptr %v22, align 4
  store i32 %t9, ptr %t8, align 4
  %t10 = call ptr @"?live@@YAAEAHXZ"()
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %t10, align 4
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0Buf@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Buf@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v26, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %v26, align 8
  store ptr null, ptr %t8, align 8
  %t9 = load ptr, ptr %v26, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i32 0, ptr %t10, align 4
  %t11 = call ptr @"?moves@@YAAEAHXZ"()
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %t11, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0Buf@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Buf@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v24, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = icmp ugt i64 %t9, 4611686018427387903
  %t12 = select i1 %t11, i64 -1, i64 %t10
  %t13 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t12)
  br label %L3
L2:
  br label %L3
L3:
  %t14 = phi ptr [ %t13, %L1 ], [ null, %L2 ]
  store ptr %t14, ptr %t1, align 8
  %t15 = getelementptr inbounds i8, ptr %t1, i64 8
  %t16 = load ptr, ptr %v24, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load i32, ptr %t17, align 4
  store i32 %t18, ptr %t15, align 4
  %t19 = load ptr, ptr %this.addr, align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L4, label %L5
L4:
  %t22 = call ptr @"?live@@YAAEAHXZ"()
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t23, 1
  store i32 %t24, ptr %t22, align 4
  br label %L5
L5:
  %t25 = call ptr @"?copies@@YAAEAHXZ"()
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %t25, align 4
  %t28 = load ptr, ptr %this.addr, align 8
  ret ptr %t28
}

$"??0Buf@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Buf@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L3, label %L4
L3:
  call void @"??_V@YAXPEAX@Z"(ptr %t4)
  br label %L4
L4:
  %t6 = call ptr @"?live@@YAAEAHXZ"()
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, -1
  store i32 %t8, ptr %t6, align 4
  br label %L2
L2:
  %t9 = load ptr, ptr %v30, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load ptr, ptr %this.addr, align 8
  store ptr %t10, ptr %t11, align 8
  %t12 = load ptr, ptr %v30, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  store i32 %t14, ptr %t16, align 4
  %t17 = load ptr, ptr %v30, align 8
  store ptr null, ptr %t17, align 8
  %t18 = load ptr, ptr %v30, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  store i32 0, ptr %t19, align 4
  %t20 = call ptr @"?moves@@YAAEAHXZ"()
  %t21 = load i32, ptr %t20, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %t20, align 4
  %t23 = load ptr, ptr %this.addr, align 8
  ret ptr %t23
}

$"??4Buf@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"?make@@YA?AUPlain@@H@Z"(ptr sret([24 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %v55 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t0 = load i32, ptr %v55, align 4
  %t1 = call ptr @"??0Buf@@QEAA@H@Z"(ptr %ret, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 16
  %t3 = load i32, ptr %v55, align 4
  store i32 %t3, ptr %t2, align 4
  ret void
}

$"?make@@YA?AUPlain@@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Buf@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L4, label %L5
L4:
  call void @"??_V@YAXPEAX@Z"(ptr %t4)
  br label %L5
L5:
  %t6 = call ptr @"?live@@YAAEAHXZ"()
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, -1
  store i32 %t8, ptr %t6, align 4
  br label %L3
L3:
  br label %L1
L1:
  %t9 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Buf@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Declared@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v51, align 4
  %t3 = call ptr @"??0Buf@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 16
  %t5 = load i32, ptr %v51, align 4
  %t6 = call ptr @"??0Only@@QEAA@H@Z"(ptr %t4, i32 %t5)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Declared@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Only@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v38, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Only@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Only@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L4, label %L5
L4:
  call void @"??3@YAXPEAX_K@Z"(ptr %t4, i64 4)
  br label %L5
L5:
  %t6 = call ptr @"?live@@YAAEAHXZ"()
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, -1
  store i32 %t8, ptr %t6, align 4
  br label %L3
L3:
  br label %L1
L1:
  %t9 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Only@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?moves@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??moves@@YAAEAHXZ@4HA"
}

$"?moves@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?copies@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??copies@@YAAEAHXZ@4HA"
}

$"?copies@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?live@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??live@@YAAEAHXZ@4HA"
}

$"?live@@YAAEAHXZ" = comdat any

define linkonce_odr dso_local void @"?give@@YA?AUOnly@@H@Z"(ptr sret([8 x i8]) align 8 %ret, i32 %a0) comdat {
L0:
  %v65 = alloca i32, align 4
  %v67 = getelementptr inbounds i8, ptr %ret, i64 0
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = call ptr @"??0Only@@QEAA@H@Z"(ptr %v67, i32 %t0)
  ret void
}

$"?give@@YA?AUOnly@@H@Z" = comdat any

define linkonce_odr dso_local void @"?pass@@YA?AUPlain@@U1@@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %a0) comdat {
L0:
  %v68 = alloca ptr, align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  %t1 = call ptr @"??0Buf@@QEAA@$$QEAU0@@Z"(ptr %ret, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 16
  %t3 = getelementptr inbounds i8, ptr %t0, i64 16
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  call void @"??1Buf@@QEAA@XZ"(ptr %a0)
  ret void
}

$"?pass@@YA?AUPlain@@U1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Only@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t3 = load i32, ptr %v36, align 4
  store i32 %t3, ptr %t2, align 4
  store ptr %t2, ptr %t1, align 8
  %t4 = call ptr @"?live@@YAAEAHXZ"()
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Only@@QEAA@H@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

$"?n@?1??moves@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??moves@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1??copies@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??copies@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?n@?1??live@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??live@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

