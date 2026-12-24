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
  %t0 = trunc i32 0 to i8
  %t1 = load i8, ptr %m0, align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %m0, align 1
  %t6 = getelementptr inbounds i8, ptr %m0, i64 4
  %t7 = zext i1 true to i8
  %t8 = load i8, ptr %t6, align 1
  %t9 = and i8 %t8, -2
  %t10 = and i8 %t7, 1
  %t11 = shl i8 %t10, 0
  %t12 = or i8 %t9, %t11
  store i8 %t12, ptr %t6, align 1
  %t13 = getelementptr inbounds i8, ptr %m0, i64 8
  %t14 = sub nsw i32 0, 3
  %t15 = trunc i32 %t14 to i8
  %t16 = load i8, ptr %t13, align 1
  %t17 = and i8 %t16, -16
  %t18 = and i8 %t15, 15
  %t19 = shl i8 %t18, 0
  %t20 = or i8 %t17, %t19
  store i8 %t20, ptr %t13, align 1
  %t21 = getelementptr inbounds i8, ptr %m0, i64 8
  %t22 = trunc i32 0 to i8
  %t23 = load i8, ptr %t21, align 1
  %t24 = and i8 %t23, -49
  %t25 = and i8 %t22, 3
  %t26 = shl i8 %t25, 4
  %t27 = or i8 %t24, %t26
  store i8 %t27, ptr %t21, align 1
  %t28 = sext i32 1 to i64
  %t29 = mul i64 %t28, 12
  %t30 = getelementptr inbounds i8, ptr %v51, i64 %t29
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t30, ptr align 4 %m0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v52, i8 0, i64 12, i1 false)
  %t31 = trunc i32 5 to i8
  %t32 = load i8, ptr %v52, align 1
  %t33 = and i8 %t32, -8
  %t34 = and i8 %t31, 7
  %t35 = shl i8 %t34, 0
  %t36 = or i8 %t33, %t35
  store i8 %t36, ptr %v52, align 1
  %t37 = getelementptr inbounds i8, ptr %v52, i64 4
  %t38 = zext i1 false to i8
  %t39 = load i8, ptr %t37, align 1
  %t40 = and i8 %t39, -2
  %t41 = and i8 %t38, 1
  %t42 = shl i8 %t41, 0
  %t43 = or i8 %t40, %t42
  store i8 %t43, ptr %t37, align 1
  %t44 = getelementptr inbounds i8, ptr %v52, i64 8
  %t45 = trunc i32 0 to i8
  %t46 = load i8, ptr %t44, align 1
  %t47 = and i8 %t46, -16
  %t48 = and i8 %t45, 15
  %t49 = shl i8 %t48, 0
  %t50 = or i8 %t47, %t49
  store i8 %t50, ptr %t44, align 1
  %t51 = getelementptr inbounds i8, ptr %v52, i64 8
  %t52 = trunc i32 1 to i8
  %t53 = load i8, ptr %t51, align 1
  %t54 = and i8 %t53, -49
  %t55 = and i8 %t52, 3
  %t56 = shl i8 %t55, 4
  %t57 = or i8 %t54, %t56
  store i8 %t57, ptr %t51, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v53, i8 0, i64 8, i1 false)
  store i32 -1, ptr %v53, align 4
  store i32 zeroinitializer, ptr %v53, align 4
  store i32 -1, ptr %v53, align 4
  %t58 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 1, ptr %t58, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  store i32 -1, ptr %v54, align 4
  store i32 0, ptr %v54, align 4
  %t59 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 2, ptr %t59, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  store i32 -1, ptr %m1, align 4
  store i32 zeroinitializer, ptr %m1, align 4
  store i32 -1, ptr %m1, align 4
  %t60 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 3, ptr %t60, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v54, ptr align 4 %m1, i64 8, i1 false)
  %t61 = call ptr @"??0Table@@QEAA@XZ"(ptr %v55)
  %t62 = sext i32 1 to i64
  %t63 = mul i64 %t62, 12
  %t64 = getelementptr inbounds i8, ptr %v51, i64 %t63
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %t64, i64 12, i1 false)
  %t65 = call i32 @"?number@@YAHUInfo@@@Z"(ptr %m2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v52, i64 12, i1 false)
  %t66 = call i32 @"?number@@YAHUInfo@@@Z"(ptr %m3)
  %t67 = add nsw i32 %t65, %t66
  %t68 = call ptr @"??A?$Owner@$$BY0A@UInfo@@@@QEBAAEAUInfo@@H@Z"(ptr %v55, i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %t68, i64 12, i1 false)
  %t69 = call i32 @"?number@@YAHUInfo@@@Z"(ptr %m4)
  %t70 = add nsw i32 %t67, %t69
  %t71 = load i32, ptr %v53, align 4
  %t72 = icmp eq i32 %t71, -1
  %t73 = zext i1 %t72 to i32
  %t74 = mul nsw i32 10000, %t73
  %t75 = add nsw i32 %t70, %t74
  %t76 = load i32, ptr %v54, align 4
  %t77 = icmp eq i32 %t76, -1
  %t78 = zext i1 %t77 to i32
  %t79 = mul nsw i32 20000, %t78
  %t80 = add nsw i32 %t75, %t79
  %t81 = getelementptr inbounds i8, ptr %v53, i64 4
  %t82 = load i32, ptr %t81, align 4
  %t83 = mul nsw i32 40000, %t82
  %t84 = add nsw i32 %t80, %t83
  call void @"??1?$Owner@$$BY0A@UInfo@@@@QEAA@XZ"(ptr %v55)
  ret i32 %t84
}

define internal void @"lambda.0"(ptr %closure, ptr sret([8 x i8]) align 8 %ret) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v46 = getelementptr inbounds i8, ptr %ret, i64 0
  %v47 = alloca i32, align 4
  %t0 = sext i32 4 to i64
  %t1 = mul i64 %t0, 12
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t1)
  call void @llvm.memset.p0.i64(ptr align 1 %t2, i8 0, i64 %t1, i1 false)
  %t3 = call ptr @"??0?$Owner@$$BY0A@UInfo@@@@QEAA@PEAUInfo@@@Z"(ptr %v46, ptr %t2)
  store i32 0, ptr %v47, align 4
  br label %L1
L1:
  %t4 = load i32, ptr %v47, align 4
  %t5 = icmp slt i32 %t4, 4
  br i1 %t5, label %L2, label %L4
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  %t6 = trunc i32 0 to i8
  %t7 = load i8, ptr %m0, align 1
  %t8 = and i8 %t7, -8
  %t9 = and i8 %t6, 7
  %t10 = shl i8 %t9, 0
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %m0, align 1
  %t12 = getelementptr inbounds i8, ptr %m0, i64 4
  %t13 = zext i1 true to i8
  %t14 = load i8, ptr %t12, align 1
  %t15 = and i8 %t14, -2
  %t16 = and i8 %t13, 1
  %t17 = shl i8 %t16, 0
  %t18 = or i8 %t15, %t17
  store i8 %t18, ptr %t12, align 1
  %t19 = getelementptr inbounds i8, ptr %m0, i64 8
  %t20 = load i32, ptr %v47, align 4
  %t21 = trunc i32 %t20 to i8
  %t22 = load i8, ptr %t19, align 1
  %t23 = and i8 %t22, -16
  %t24 = and i8 %t21, 15
  %t25 = shl i8 %t24, 0
  %t26 = or i8 %t23, %t25
  store i8 %t26, ptr %t19, align 1
  %t27 = getelementptr inbounds i8, ptr %m0, i64 8
  %t28 = trunc i32 1 to i8
  %t29 = load i8, ptr %t27, align 1
  %t30 = and i8 %t29, -49
  %t31 = and i8 %t28, 3
  %t32 = shl i8 %t31, 4
  %t33 = or i8 %t30, %t32
  store i8 %t33, ptr %t27, align 1
  %t34 = load i32, ptr %v47, align 4
  %t35 = call ptr @"??A?$Owner@$$BY0A@UInfo@@@@QEBAAEAUInfo@@H@Z"(ptr %v46, i32 %t34)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t35, ptr align 4 %m0, i64 12, i1 false)
  br label %L3
L3:
  %t36 = load i32, ptr %v47, align 4
  %t37 = add nsw i32 %t36, 1
  store i32 %t37, ptr %v47, align 4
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

