target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHH@Z"(i32 %a0) {
L0:
  %v39 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?choose@@YAHAEBUHandle@@UIndex@@@Z"(ptr %a0, i32 %a1) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v41, align 8
  store i32 %a1, ptr %v42, align 4
  %t0 = load ptr, ptr %v41, align 8
  %t1 = call zeroext i1 @"??BHandle@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"??BIndex@@QEBAHXZ"(ptr %v42)
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
L2:
  %t4 = load ptr, ptr %v41, align 8
  %t5 = call zeroext i1 @"??BHandle@@QEBA_NXZ"(ptr %t4)
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = call i32 @"??BIndex@@QEBAHXZ"(ptr %v42)
  %t8 = call i32 @"?take@@YAHH@Z"(i32 %t7)
  br label %L5
L4:
  %t9 = sub nsw i32 0, 1
  br label %L5
L5:
  %t10 = phi i32 [ %t8, %L3 ], [ %t9, %L4 ]
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 2
  %v46 = alloca i32, align 4
  %v47 = alloca [8 x i8], align 8
  %v48 = alloca [8 x i8], align 8
  %v49 = alloca [4 x i8], align 4
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca i32, align 4
  %v52 = alloca [8 x i8], align 8
  %v53 = alloca i32, align 4
  %v54 = alloca float, align 4
  %v55 = alloca [4 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 2 %v45, i8 0, i64 4, i1 false)
  %t0 = call ptr @"??0Half@@QEAA@M@Z"(ptr %v45, float 0x3FF8000000000000)
  %t1 = getelementptr inbounds i8, ptr %v45, i64 2
  %t2 = call ptr @"??0Half@@QEAA@M@Z"(ptr %t1, float 0x4002000000000000)
  store i32 1, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 8, i1 false)
  store ptr %v46, ptr %v47, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v48, i8 0, i64 8, i1 false)
  store ptr null, ptr %v48, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 20, ptr %v49, align 4
  store i32 7, ptr %v50, align 4
  %t3 = getelementptr inbounds i8, ptr %v50, i64 4
  store i32 0, ptr %t3, align 4
  store i32 5, ptr %v51, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v52, i8 0, i64 8, i1 false)
  store ptr %v51, ptr %v52, align 8
  %t4 = call ptr @"??BRef@@QEBAAEAHXZ"(ptr %v52)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %v53, align 4
  %t7 = call float @"??BHalf@@QEBAMXZ"(ptr %v45)
  store float %t7, ptr %v54, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v55, i8 0, i64 16, i1 false)
  store i32 10, ptr %v55, align 4
  %t8 = getelementptr inbounds i8, ptr %v55, i64 4
  store i32 11, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v55, i64 8
  store i32 12, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %v55, i64 12
  store i32 13, ptr %t10, align 4
  %t11 = call float @"?sum@Pair@@QEBAMXZ"(ptr %v45)
  %t12 = sitofp i32 100 to float
  %t13 = fmul float %t11, %t12
  %t14 = fptosi float %t13 to i32
  %t15 = call float @"?scaled@Pair@@QEBAMM@Z"(ptr %v45, float 0x4000000000000000)
  %t16 = sitofp i32 100 to float
  %t17 = fmul float %t15, %t16
  %t18 = fptosi float %t17 to i32
  %t19 = add nsw i32 %t14, %t18
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v49, i64 4, i1 false)
  %t20 = load i32, ptr %m0, align 4
  %t21 = call i32 @"?choose@@YAHAEBUHandle@@UIndex@@@Z"(ptr %v47, i32 %t20)
  %t22 = add nsw i32 %t19, %t21
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v49, i64 4, i1 false)
  %t23 = load i32, ptr %m1, align 4
  %t24 = call i32 @"?choose@@YAHAEBUHandle@@UIndex@@@Z"(ptr %v48, i32 %t23)
  %t25 = mul nsw i32 %t24, 3
  %t26 = add nsw i32 %t22, %t25
  %t27 = call zeroext i1 @"??BHandle@@QEBA_NXZ"(ptr %v47)
  br i1 %t27, label %L1, label %L2
L1:
  %t28 = call zeroext i1 @"??BHandle@@QEBA_NXZ"(ptr %v48)
  %t29 = xor i1 %t28, true
  br label %L2
L2:
  %t30 = phi i1 [ false, %L0 ], [ %t29, %L1 ]
  br i1 %t30, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t31 = phi i32 [ 1000, %L3 ], [ 0, %L4 ]
  %t32 = add nsw i32 %t26, %t31
  %t33 = call i32 @"??BIndex@@QEBAHXZ"(ptr %v50)
  %t34 = call i32 @"?take@@YAHH@Z"(i32 %t33)
  %t35 = add nsw i32 %t32, %t34
  %t36 = call i32 @"??BIndex@@QEBAHXZ"(ptr %v50)
  %t37 = mul nsw i32 %t36, 100
  %t38 = add nsw i32 %t35, %t37
  %t39 = load i32, ptr %v53, align 4
  %t40 = mul nsw i32 %t39, 10000
  %t41 = add nsw i32 %t38, %t40
  %t42 = load float, ptr %v54, align 4
  %t43 = sitofp i32 10 to float
  %t44 = fmul float %t42, %t43
  %t45 = fptosi float %t44 to i32
  %t46 = add nsw i32 %t41, %t45
  %t47 = call i32 @"??BIndex@@QEBAHXZ"(ptr %v49)
  %t48 = sub nsw i32 %t47, 18
  %t49 = sext i32 %t48 to i64
  %t50 = mul i64 %t49, 4
  %t51 = getelementptr inbounds i8, ptr %v55, i64 %t50
  %t52 = load i32, ptr %t51, align 4
  %t53 = add nsw i32 %t46, %t52
  %t54 = call i32 @"??BIndex@@QEBAHXZ"(ptr %v49)
  %t55 = icmp sgt i32 %t54, 19
  br i1 %t55, label %L6, label %L7
L6:
  br label %L8
L7:
  br label %L8
L8:
  %t56 = phi i32 [ 5, %L6 ], [ 0, %L7 ]
  %t57 = add nsw i32 %t53, %t56
  %t58 = call i32 @"??BIndex@@QEBAHXZ"(ptr %v49)
  %t59 = icmp eq i32 %t58, 20
  br i1 %t59, label %L9, label %L10
L9:
  br label %L11
L10:
  br label %L11
L11:
  %t60 = phi i32 [ 7, %L9 ], [ 0, %L10 ]
  %t61 = add nsw i32 %t57, %t60
  ret i32 %t61
}

define linkonce_odr dso_local zeroext i1 @"??BHandle@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??BHandle@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??BIndex@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BIndex@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Half@@QEAA@M@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load float, ptr %v14, align 4
  %t3 = sitofp i32 100 to float
  %t4 = fmul float %t2, %t3
  %t5 = fptoui float %t4 to i16
  store i16 %t5, ptr %t1, align 2
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Half@@QEAA@M@Z" = comdat any

define linkonce_odr dso_local ptr @"??BRef@@QEBAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??BRef@@QEBAAEAHXZ" = comdat any

define linkonce_odr dso_local float @"??BHalf@@QEBAMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i16, ptr %t0, align 2
  %t2 = uitofp i16 %t1 to float
  %t3 = fdiv float %t2, 0x4059000000000000
  ret float %t3
}

$"??BHalf@@QEBAMXZ" = comdat any

define linkonce_odr dso_local float @"?sum@Pair@@QEBAMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call float @"??BHalf@@QEBAMXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 2
  %t4 = call float @"??BHalf@@QEBAMXZ"(ptr %t3)
  %t5 = fadd float %t1, %t4
  ret float %t5
}

$"?sum@Pair@@QEBAMXZ" = comdat any

define linkonce_odr dso_local float @"?scaled@Pair@@QEBAMM@Z"(ptr %this, float %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca float, align 4
  store ptr %this, ptr %this.addr, align 8
  store float %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call float @"??BHalf@@QEBAMXZ"(ptr %t0)
  %t2 = load float, ptr %v37, align 4
  %t3 = fmul float %t1, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 2
  %t6 = call float @"??BHalf@@QEBAMXZ"(ptr %t5)
  %t7 = fadd float %t3, %t6
  ret float %t7
}

$"?scaled@Pair@@QEBAMM@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

