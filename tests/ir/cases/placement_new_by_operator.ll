target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?next@@YA?AUSlot@@AEAUPool@@@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v55 = alloca ptr, align 8
  %v57 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v55, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v55, align 8
  %t1 = sext i32 40 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  store ptr %t2, ptr %v57, align 8
  %t3 = getelementptr inbounds i8, ptr %v57, i64 8
  store i32 3, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v57, i64 16, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v59 = alloca [68 x i8], align 4
  %v60 = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  %v62 = alloca ptr, align 8
  %v63 = alloca [36 x i8], align 4
  %v64 = alloca ptr, align 8
  %v65 = alloca ptr, align 8
  %v66 = alloca ptr, align 8
  %v67 = alloca [8 x i8], align 1
  %v68 = alloca ptr, align 8
  %t0 = getelementptr inbounds i8, ptr %v59, i64 64
  store i32 0, ptr %t0, align 4
  %t1 = call ptr @"??2@YAPEAX_KAEAUPool@@@Z"(i64 4, ptr %v59)
  store i32 7, ptr %t1, align 4
  store ptr %t1, ptr %v60, align 8
  %t2 = call ptr @"??2@YAPEAX_KAEAUPool@@@Z"(i64 8, ptr %v59)
  %t3 = call ptr @"??0P@@QEAA@HH@Z"(ptr %t2, i32 3, i32 4)
  store ptr %t2, ptr %v61, align 8
  call void @"?next@@YA?AUSlot@@AEAUPool@@@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %v59)
  %t4 = call ptr @"??2@YAPEAX_KAEBUSlot@@@Z"(i64 8, ptr %m0)
  %t5 = sext i32 33 to i64
  %t6 = shl i64 1, %t5
  store i64 %t6, ptr %t4, align 8
  store ptr %t4, ptr %v62, align 8
  %t7 = call ptr @"??0P@@QEAA@XZ"(ptr %v63)
  %t8 = getelementptr inbounds i8, ptr %v63, i64 8
  %t9 = call ptr @"??0P@@QEAA@XZ"(ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %v63, i64 16
  %t11 = call ptr @"??0P@@QEAA@XZ"(ptr %t10)
  %t12 = getelementptr inbounds i8, ptr %v63, i64 24
  %t13 = call ptr @"??0P@@QEAA@XZ"(ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %v63, i64 32
  store i32 0, ptr %t14, align 4
  %t15 = call ptr @"??$?2UP@@@@YAPEAX_KAEAU?$List@UP@@@@@Z"(i64 8, ptr %v63)
  %t16 = call ptr @"??0P@@QEAA@HH@Z"(ptr %t15, i32 10, i32 20)
  store ptr %t15, ptr %v64, align 8
  %t17 = call ptr @"??$?2UP@@@@YAPEAX_KAEAU?$List@UP@@@@@Z"(i64 8, ptr %v63)
  %t18 = call ptr @"??0P@@QEAA@HH@Z"(ptr %t17, i32 30, i32 40)
  store ptr %t17, ptr %v65, align 8
  %t19 = call ptr @"??2@YAPEAX_KAEAUPool@@H@Z"(i64 4, ptr %v59, i32 4)
  store i32 9, ptr %t19, align 4
  store ptr %t19, ptr %v66, align 8
  store i32 11, ptr %v67, align 4
  store ptr %v67, ptr %v68, align 8
  %t20 = load ptr, ptr %v60, align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = load ptr, ptr %v61, align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = add nsw i32 %t21, %t24
  %t26 = load ptr, ptr %v61, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 100
  %t30 = add nsw i32 %t25, %t29
  %t31 = load ptr, ptr %v62, align 8
  %t32 = load i64, ptr %t31, align 8
  %t33 = sext i32 30 to i64
  %t34 = ashr i64 %t32, %t33
  %t35 = trunc i64 %t34 to i32
  %t36 = add nsw i32 %t30, %t35
  %t37 = getelementptr inbounds i8, ptr %v59, i64 64
  %t38 = load i32, ptr %t37, align 4
  %t39 = mul nsw i32 %t38, 1000
  %t40 = add nsw i32 %t36, %t39
  %t41 = getelementptr inbounds i8, ptr %v63, i64 32
  %t42 = load i32, ptr %t41, align 4
  %t43 = add nsw i32 %t40, %t42
  %t44 = load ptr, ptr %v64, align 8
  %t45 = load i32, ptr %t44, align 4
  %t46 = add nsw i32 %t43, %t45
  %t47 = load ptr, ptr %v65, align 8
  %t48 = getelementptr inbounds i8, ptr %t47, i64 4
  %t49 = load i32, ptr %t48, align 4
  %t50 = add nsw i32 %t46, %t49
  %t51 = sext i32 1 to i64
  %t52 = mul i64 %t51, 8
  %t53 = getelementptr inbounds i8, ptr %v63, i64 %t52
  %t54 = load i32, ptr %t53, align 4
  %t55 = add nsw i32 %t50, %t54
  %t56 = load ptr, ptr %v66, align 8
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t55, %t57
  %t59 = load ptr, ptr %v66, align 8
  %t60 = ptrtoint ptr %t59 to i64
  %t61 = ptrtoint ptr %v59 to i64
  %t62 = sub i64 %t60, %t61
  %t63 = trunc i64 %t62 to i32
  %t64 = mul nsw i32 %t63, 7
  %t65 = add nsw i32 %t58, %t64
  %t66 = load ptr, ptr %v68, align 8
  %t67 = load i32, ptr %t66, align 4
  %t68 = add nsw i32 %t65, %t67
  ret i32 %t68
}

define linkonce_odr dso_local ptr @"??2@YAPEAX_KAEAUPool@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v22 = alloca i64, align 8
  %v23 = alloca ptr, align 8
  store i64 %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i64, ptr %v22, align 8
  %t2 = call ptr @"?take@Pool@@QEAAPEAX_K@Z"(ptr %t0, i64 %t1)
  ret ptr %t2
}

$"??2@YAPEAX_KAEAUPool@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  store i32 %a1, ptr %v53, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v52, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v53, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0P@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??2@YAPEAX_KAEBUSlot@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v29 = alloca i64, align 8
  %v30 = alloca ptr, align 8
  store i64 %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??2@YAPEAX_KAEBUSlot@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0P@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0P@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?2UP@@@@YAPEAX_KAEAU?$List@UP@@@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v39 = alloca i64, align 8
  %v40 = alloca ptr, align 8
  store i64 %a0, ptr %v39, align 8
  store ptr %a1, ptr %v40, align 8
  %t0 = load i64, ptr %v39, align 8
  %t1 = icmp eq i64 %t0, 8
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load ptr, ptr %v40, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 32
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  %t7 = sext i32 %t5 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %t2, i64 %t8
  br label %L3
L2:
  br label %L3
L3:
  %t10 = phi ptr [ %t9, %L1 ], [ null, %L2 ]
  ret ptr %t10
}

$"??$?2UP@@@@YAPEAX_KAEAU?$List@UP@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??2@YAPEAX_KAEAUPool@@H@Z"(i64 %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v43 = alloca i64, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store i64 %a0, ptr %v43, align 8
  store ptr %a1, ptr %v44, align 8
  store i32 %a2, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  %t1 = load ptr, ptr %v44, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t0
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load i64, ptr %v43, align 8
  %t7 = call ptr @"?take@Pool@@QEAAPEAX_K@Z"(ptr %t5, i64 %t6)
  ret ptr %t7
}

$"??2@YAPEAX_KAEAUPool@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?take@Pool@@QEAAPEAX_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i64, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 64
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr %t5, ptr %v21, align 8
  %t6 = load i64, ptr %v19, align 8
  %t7 = trunc i64 %t6 to i32
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 64
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, %t7
  store i32 %t11, ptr %t9, align 4
  %t12 = load ptr, ptr %v21, align 8
  ret ptr %t12
}

$"?take@Pool@@QEAAPEAX_K@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

