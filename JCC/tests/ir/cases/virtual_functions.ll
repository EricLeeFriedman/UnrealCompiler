target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sides@Dot@@UEBAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

define dso_local i32 @"?total@@YAHAEBUShape@@@Z"(ptr %a0) {
L0:
  %v50 = alloca ptr, align 8
  store ptr %a0, ptr %v50, align 8
  %t0 = load ptr, ptr %v50, align 8
  %t1 = call i32 @"?describe@Shape@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?through@@YAHPEAUShape@@@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 2
  %t3 = load ptr, ptr %t2, align 8
  call void %t3(ptr %t0, i32 2)
  %t4 = load ptr, ptr %v52, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 0
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(ptr %t4)
  %t9 = load ptr, ptr %v52, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t8, %t11
  ret i32 %t12
}

define dso_local i32 @"?both@@YAHPEAURect@@@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  store ptr %t0, ptr %v56, align 8
  %t1 = load ptr, ptr %v54, align 8
  store ptr %t1, ptr %v57, align 8
  %t2 = load ptr, ptr %v56, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2)
  %t7 = load ptr, ptr %v57, align 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds ptr, ptr %t8, i64 1
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 %t10(ptr %t7)
  %t12 = add nsw i32 %t6, %t11
  %t13 = load ptr, ptr %v54, align 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds ptr, ptr %t14, i64 4
  %t16 = load ptr, ptr %t15, align 8
  %t17 = call i32 %t16(ptr %t13)
  %t18 = add nsw i32 %t12, %t17
  %t19 = load ptr, ptr %v54, align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = getelementptr inbounds ptr, ptr %t20, i64 3
  %t22 = load ptr, ptr %t21, align 8
  %t23 = call i32 %t22(ptr %t19, i32 5)
  %t24 = add nsw i32 %t18, %t23
  ret i32 %t24
}

define dso_local i32 @"?copy_out@@YAHAEBUSquare@@@Z"(ptr %a0) {
L0:
  %v58 = alloca ptr, align 8
  %v60 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v60, ptr align 8 %t0, i64 24, i1 false)
  store ptr @"??_7Square@@6B@", ptr %v60, align 8
  %t1 = load ptr, ptr %v60, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %v60)
  %t5 = load ptr, ptr %v60, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 1
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(ptr %v60)
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define dso_local void @"?give@@YA?AUSquare@@H@Z"(ptr sret([24 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v61 = alloca i32, align 4
  store i32 %a0, ptr %v61, align 4
  %t0 = load i32, ptr %v61, align 4
  %t1 = call ptr @"??0Square@@QEAA@H@Z"(ptr %ret, i32 %t0)
  ret void
}

define dso_local i32 @"?take@@YAHUSquare@@@Z"(ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [24 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v66 = alloca [24 x i8], align 8
  %v67 = alloca [32 x i8], align 8
  %v68 = alloca [16 x i8], align 8
  %v69 = alloca [16 x i8], align 8
  %v70 = alloca [3 x ptr], align 8
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %v73 = alloca [24 x i8], align 8
  %v74 = alloca ptr, align 8
  %v75 = alloca [24 x i8], align 8
  %t0 = call ptr @"??0Square@@QEAA@H@Z"(ptr %v66, i32 3)
  %t1 = call ptr @"??0Rect@@QEAA@HH@Z"(ptr %v67, i32 2, i32 5)
  %t2 = call ptr @"??0Dot@@QEAA@XZ"(ptr %v68)
  %t3 = getelementptr inbounds i8, ptr %v69, i64 8
  store ptr @"??_7Named@@6B@", ptr %v69, align 8
  %t4 = getelementptr inbounds i8, ptr %v69, i64 8
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v69, i64 12
  store i32 1, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v70, i8 0, i64 24, i1 false)
  store ptr %v66, ptr %v70, align 8
  %t6 = getelementptr inbounds i8, ptr %v70, i64 8
  store ptr %v67, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v70, i64 16
  store ptr %v68, ptr %t7, align 8
  store i32 0, ptr %v71, align 4
  store i32 0, ptr %v72, align 4
  br label %L1
L1:
  %t8 = load i32, ptr %v72, align 4
  %t9 = icmp slt i32 %t8, 3
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load i32, ptr %v72, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %v70, i64 %t12
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call i32 @"?describe@Shape@@QEBAHXZ"(ptr %t14)
  %t16 = load i32, ptr %v71, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v71, align 4
  br label %L3
L3:
  %t18 = load i32, ptr %v72, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %v72, align 4
  br label %L1
L4:
  %t20 = call ptr @"??0Square@@QEAA@H@Z"(ptr %v73, i32 1)
  %t21 = load ptr, ptr %v73, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v73, ptr align 8 %v66, i64 24, i1 false)
  store ptr %t21, ptr %v73, align 8
  store ptr %v67, ptr %v74, align 8
  %t22 = load ptr, ptr %v74, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v75, ptr align 8 %t22, i64 24, i1 false)
  store ptr @"??_7Square@@6B@", ptr %v75, align 8
  %t23 = load i32, ptr %v71, align 4
  %t24 = call i32 @"?total@@YAHAEBUShape@@@Z"(ptr %v67)
  %t25 = add nsw i32 %t23, %t24
  %t26 = call i32 @"?through@@YAHPEAUShape@@@Z"(ptr %v66)
  %t27 = add nsw i32 %t25, %t26
  %t28 = call i32 @"?through@@YAHPEAUShape@@@Z"(ptr %v67)
  %t29 = add nsw i32 %t27, %t28
  %t30 = call i32 @"?both@@YAHPEAURect@@@Z"(ptr %v67)
  %t31 = add nsw i32 %t29, %t30
  %t32 = call i32 @"?copy_out@@YAHAEBUSquare@@@Z"(ptr %v67)
  %t33 = add nsw i32 %t31, %t32
  call void @"?give@@YA?AUSquare@@H@Z"(ptr sret([24 x i8]) align 8 %m0, i32 4)
  %t34 = load ptr, ptr %m0, align 8
  %t35 = getelementptr inbounds ptr, ptr %t34, i64 0
  %t36 = load ptr, ptr %t35, align 8
  %t37 = call i32 %t36(ptr %m0)
  %t38 = add nsw i32 %t33, %t37
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v67, i64 24, i1 false)
  store ptr @"??_7Square@@6B@", ptr %m1, align 8
  %t39 = call i32 @"?take@@YAHUSquare@@@Z"(ptr %m1)
  %t40 = add nsw i32 %t38, %t39
  %t41 = load ptr, ptr %v69, align 8
  %t42 = getelementptr inbounds ptr, ptr %t41, i64 0
  %t43 = load ptr, ptr %t42, align 8
  %t44 = call i32 %t43(ptr %v69)
  %t45 = add nsw i32 %t40, %t44
  %t46 = getelementptr inbounds i8, ptr %v69, i64 12
  %t47 = load i32, ptr %t46, align 4
  %t48 = add nsw i32 %t45, %t47
  %t49 = load ptr, ptr %v73, align 8
  %t50 = getelementptr inbounds ptr, ptr %t49, i64 0
  %t51 = load ptr, ptr %t50, align 8
  %t52 = call i32 %t51(ptr %v73)
  %t53 = add nsw i32 %t48, %t52
  %t54 = load ptr, ptr %v75, align 8
  %t55 = getelementptr inbounds ptr, ptr %t54, i64 0
  %t56 = load ptr, ptr %t55, align 8
  %t57 = call i32 %t56(ptr %v75)
  %t58 = add nsw i32 %t53, %t57
  %t59 = load ptr, ptr %v75, align 8
  %t60 = getelementptr inbounds ptr, ptr %t59, i64 1
  %t61 = load ptr, ptr %t60, align 8
  %t62 = call i32 %t61(ptr %v75)
  %t63 = add nsw i32 %t58, %t62
  %t64 = getelementptr inbounds i8, ptr %v68, i64 8
  %t65 = load i32, ptr %t64, align 4
  %t66 = add nsw i32 %t63, %t65
  %t67 = trunc i64 32 to i32
  %t68 = add nsw i32 %t66, %t67
  %t69 = trunc i64 16 to i32
  %t70 = add nsw i32 %t68, %t69
  ret i32 %t70
}

define linkonce_odr dso_local i32 @"?describe@Shape@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = getelementptr inbounds ptr, ptr %t7, i64 1
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 %t9(ptr %t6)
  %t11 = add nsw i32 %t5, %t10
  ret i32 %t11
}

$"?describe@Shape@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Square@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Shape@@6B@", ptr %t0, align 8
  store ptr @"??_7Square@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %v22, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 1, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Square@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Rect@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v31, align 4
  %t2 = call ptr @"??0Square@@QEAA@H@Z"(ptr %t0, i32 %t1)
  store ptr @"??_7Rect@@6B@", ptr %t0, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 24
  %t5 = load i32, ptr %v32, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Rect@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Dot@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Shape@@6B@", ptr %t0, align 8
  store ptr @"??_7Dot@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 7, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Dot@@QEAA@XZ" = comdat any

@"??_7Square@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?area@Square@@UEBAHXZ", ptr @"?sides@Square@@UEBAHXZ", ptr @"?scale@Square@@UEAAXH@Z"], comdat, align 8

$"??_7Square@@6B@" = comdat any

@"??_7Named@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?name@Named@@UEBAHXZ"], comdat, align 8

$"??_7Named@@6B@" = comdat any

@"??_7Shape@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?area@Shape@@UEBAHXZ", ptr @"_purecall", ptr @"?scale@Shape@@UEAAXH@Z"], comdat, align 8

$"??_7Shape@@6B@" = comdat any

@"??_7Rect@@6B@" = linkonce_odr dso_local unnamed_addr constant [5 x ptr] [ptr @"?area@Rect@@UEBAHXZ", ptr @"?sides@Square@@UEBAHXZ", ptr @"?scale@Square@@UEAAXH@Z", ptr @"?extra@Rect@@UEBAHH@Z", ptr @"?extra@Rect@@UEBAHXZ"], comdat, align 8

$"??_7Rect@@6B@" = comdat any

@"??_7Dot@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?area@Shape@@UEBAHXZ", ptr @"?sides@Dot@@UEBAHXZ", ptr @"?scale@Shape@@UEAAXH@Z"], comdat, align 8

$"??_7Dot@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?area@Square@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t2, %t5
  ret i32 %t6
}

$"?area@Square@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?sides@Square@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?sides@Square@@UEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?scale@Square@@UEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, %t0
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %v26, align 4
  call void @"?scale@Shape@@UEAAXH@Z"(ptr %t5, i32 %t6)
  ret void
}

$"?scale@Square@@UEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?name@Named@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?name@Named@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?area@Shape@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?area@Shape@@UEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?scale@Shape@@UEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, %t0
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"?scale@Shape@@UEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?area@Rect@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 24
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t2, %t5
  ret i32 %t6
}

$"?area@Rect@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?extra@Rect@@UEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  ret i32 %t0
}

$"?extra@Rect@@UEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?extra@Rect@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 99
}

$"?extra@Rect@@UEBAHXZ" = comdat any

declare dso_local void @_purecall()

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

