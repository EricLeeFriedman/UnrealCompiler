target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?number@@YAHUInfo@@@Z"(ptr %a0) {
L0:
  %v48 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i3
  %t3 = zext i3 %t2 to i32
  %t4 = load ptr, ptr %v48, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i8, ptr %t5, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t3, %t9
  %t11 = load ptr, ptr %v48, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i8, ptr %t12, align 1
  %t14 = trunc i8 %t13 to i4
  %t15 = sext i4 %t14 to i32
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t10, %t16
  %t18 = load ptr, ptr %v48, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  %t20 = load i8, ptr %t19, align 1
  %t21 = lshr i8 %t20, 4
  %t22 = trunc i8 %t21 to i2
  %t23 = sext i2 %t22 to i32
  %t24 = mul nsw i32 %t23, 1000
  %t25 = add nsw i32 %t17, %t24
  ret i32 %t25
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [12 x i8], align 4
  %v51 = alloca [2 x [12 x i8]], align 4
  %v52 = alloca [12 x i8], align 4
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca [8 x i8], align 4
  %v55 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  %t0 = load i32, ptr %m0, align 1
  %t1 = and i32 %t0, -8
  %t2 = and i32 0, 7
  %t3 = shl i32 %t2, 0
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr %m0, align 1
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  %t6 = zext i1 true to i8
  %t7 = load i8, ptr %t5, align 1
  %t8 = and i8 %t7, -2
  %t9 = and i8 %t6, 1
  %t10 = shl i8 %t9, 0
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %t5, align 1
  %t12 = getelementptr inbounds i8, ptr %m0, i64 8
  %t13 = sub nsw i32 0, 3
  %t14 = load i32, ptr %t12, align 1
  %t15 = and i32 %t14, -16
  %t16 = and i32 %t13, 15
  %t17 = shl i32 %t16, 0
  %t18 = or i32 %t15, %t17
  store i32 %t18, ptr %t12, align 1
  %t19 = getelementptr inbounds i8, ptr %m0, i64 8
  %t20 = load i32, ptr %t19, align 1
  %t21 = and i32 %t20, -49
  %t22 = and i32 0, 3
  %t23 = shl i32 %t22, 4
  %t24 = or i32 %t21, %t23
  store i32 %t24, ptr %t19, align 1
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 12
  %t27 = getelementptr inbounds i8, ptr %v51, i64 %t26
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t27, ptr align 4 %m0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 12, i1 false)
  %t28 = load i32, ptr %v52, align 1
  %t29 = and i32 %t28, -8
  %t30 = and i32 5, 7
  %t31 = shl i32 %t30, 0
  %t32 = or i32 %t29, %t31
  store i32 %t32, ptr %v52, align 1
  %t33 = getelementptr inbounds i8, ptr %v52, i64 4
  %t34 = zext i1 false to i8
  %t35 = load i8, ptr %t33, align 1
  %t36 = and i8 %t35, -2
  %t37 = and i8 %t34, 1
  %t38 = shl i8 %t37, 0
  %t39 = or i8 %t36, %t38
  store i8 %t39, ptr %t33, align 1
  %t40 = getelementptr inbounds i8, ptr %v52, i64 8
  %t41 = load i32, ptr %t40, align 1
  %t42 = and i32 %t41, -16
  %t43 = and i32 0, 15
  %t44 = shl i32 %t43, 0
  %t45 = or i32 %t42, %t44
  store i32 %t45, ptr %t40, align 1
  %t46 = getelementptr inbounds i8, ptr %v52, i64 8
  %t47 = load i32, ptr %t46, align 1
  %t48 = and i32 %t47, -49
  %t49 = and i32 1, 3
  %t50 = shl i32 %t49, 4
  %t51 = or i32 %t48, %t50
  store i32 %t51, ptr %t46, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 8, i1 false)
  store i32 -1, ptr %v53, align 4
  store i32 zeroinitializer, ptr %v53, align 4
  store i32 -1, ptr %v53, align 4
  %t52 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 1, ptr %t52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  store i32 -1, ptr %v54, align 4
  store i32 0, ptr %v54, align 4
  %t53 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 2, ptr %t53, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 -1, ptr %m1, align 4
  store i32 zeroinitializer, ptr %m1, align 4
  store i32 -1, ptr %m1, align 4
  %t54 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 3, ptr %t54, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v54, ptr align 4 %m1, i64 8, i1 false)
  %t55 = call ptr @"??0Table@@QEAA@XZ"(ptr %v55)
  %t56 = sext i32 1 to i64
  %t57 = mul i64 %t56, 12
  %t58 = getelementptr inbounds i8, ptr %v51, i64 %t57
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %t58, i64 12, i1 false)
  %t59 = call i32 @"?number@@YAHUInfo@@@Z"(ptr %m2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v52, i64 12, i1 false)
  %t60 = call i32 @"?number@@YAHUInfo@@@Z"(ptr %m3)
  %t61 = add nsw i32 %t59, %t60
  %t62 = call ptr @"??A?$Owner@$$BY0A@UInfo@@@@QEBAAEAUInfo@@H@Z"(ptr %v55, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %t62, i64 12, i1 false)
  %t63 = call i32 @"?number@@YAHUInfo@@@Z"(ptr %m4)
  %t64 = add nsw i32 %t61, %t63
  %t65 = load i32, ptr %v53, align 4
  %t66 = icmp eq i32 %t65, -1
  %t67 = zext i1 %t66 to i32
  %t68 = mul nsw i32 10000, %t67
  %t69 = add nsw i32 %t64, %t68
  %t70 = load i32, ptr %v54, align 4
  %t71 = icmp eq i32 %t70, -1
  %t72 = zext i1 %t71 to i32
  %t73 = mul nsw i32 20000, %t72
  %t74 = add nsw i32 %t69, %t73
  %t75 = getelementptr inbounds i8, ptr %v53, i64 4
  %t76 = load i32, ptr %t75, align 4
  %t77 = mul nsw i32 40000, %t76
  %t78 = add nsw i32 %t74, %t77
  call void @"??1?$Owner@$$BY0A@UInfo@@@@QEAA@XZ"(ptr %v55)
  ret i32 %t78
}

define internal void @"lambda.0"(ptr %closure, ptr sret([8 x i8]) align 8 %ret) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v46 = getelementptr inbounds i8, ptr %ret, i64 0
  %v47 = alloca i32, align 4
  %t0 = sext i32 4 to i64
  %t1 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 48)
  call void @llvm.memset.p0.i64(ptr align 1 %t1, i8 0, i64 48, i1 false)
  %t2 = call ptr @"??0?$Owner@$$BY0A@UInfo@@@@QEAA@PEAUInfo@@@Z"(ptr %v46, ptr %t1)
  store i32 0, ptr %v47, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v47, align 4
  %t4 = icmp slt i32 %t3, 4
  br i1 %t4, label %L2, label %L4
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  %t5 = load i32, ptr %m0, align 1
  %t6 = and i32 %t5, -8
  %t7 = and i32 0, 7
  %t8 = shl i32 %t7, 0
  %t9 = or i32 %t6, %t8
  store i32 %t9, ptr %m0, align 1
  %t10 = getelementptr inbounds i8, ptr %m0, i64 4
  %t11 = zext i1 true to i8
  %t12 = load i8, ptr %t10, align 1
  %t13 = and i8 %t12, -2
  %t14 = and i8 %t11, 1
  %t15 = shl i8 %t14, 0
  %t16 = or i8 %t13, %t15
  store i8 %t16, ptr %t10, align 1
  %t17 = getelementptr inbounds i8, ptr %m0, i64 8
  %t18 = load i32, ptr %v47, align 4
  %t19 = load i32, ptr %t17, align 1
  %t20 = and i32 %t19, -16
  %t21 = and i32 %t18, 15
  %t22 = shl i32 %t21, 0
  %t23 = or i32 %t20, %t22
  store i32 %t23, ptr %t17, align 1
  %t24 = getelementptr inbounds i8, ptr %m0, i64 8
  %t25 = load i32, ptr %t24, align 1
  %t26 = and i32 %t25, -49
  %t27 = and i32 1, 3
  %t28 = shl i32 %t27, 4
  %t29 = or i32 %t26, %t28
  store i32 %t29, ptr %t24, align 1
  %t30 = load i32, ptr %v47, align 4
  %t31 = call ptr @"??A?$Owner@$$BY0A@UInfo@@@@QEBAAEAUInfo@@H@Z"(ptr %v46, i32 %t30)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t31, ptr align 4 %m0, i64 12, i1 false)
  br label %L3
L3:
  %t32 = load i32, ptr %v47, align 4
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr %v47, align 4
  br label %L1
L4:
  ret void
}

define linkonce_odr dso_local ptr @"??0Table@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"lambda.0"(ptr %m0, ptr sret([8 x i8]) align 8 %t1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Table@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??A?$Owner@$$BY0A@UInfo@@@@QEBAAEAUInfo@@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %v40, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 12
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  ret ptr %t5
}

$"??A?$Owner@$$BY0A@UInfo@@@@QEBAAEAUInfo@@H@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Owner@$$BY0A@UInfo@@@@QEAA@XZ"(ptr %this) comdat {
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

$"??1?$Owner@$$BY0A@UInfo@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Owner@$$BY0A@UInfo@@@@QEAA@PEAUInfo@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Owner@$$BY0A@UInfo@@@@QEAA@PEAUInfo@@@Z" = comdat any

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

