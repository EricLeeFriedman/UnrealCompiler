target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?add@@YAHPECHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca i32, align 4
  store ptr %a0, ptr %v11, align 8
  store i32 %a1, ptr %v12, align 4
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %v12, align 4
  %t2 = atomicrmw add ptr %t0, i32 %t1 seq_cst, align 4
  %t3 = load i32, ptr %v12, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

define dso_local i64 @"?add64@@YA_JPEC_J_J@Z"(ptr %a0, i64 %a1) {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i64, align 8
  store ptr %a0, ptr %v14, align 8
  store i64 %a1, ptr %v15, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i64, ptr %v15, align 8
  %t2 = atomicrmw add ptr %t0, i64 %t1 seq_cst, align 8
  %t3 = load i64, ptr %v15, align 8
  %t4 = add nsw i64 %t2, %t3
  ret i64 %t4
}

define dso_local i16 @"?sub@@YAFPECFF@Z"(ptr %a0, i16 %a1) {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i16, align 2
  store ptr %a0, ptr %v17, align 8
  store i16 %a1, ptr %v18, align 2
  %t0 = load ptr, ptr %v17, align 8
  %t1 = load i16, ptr %v18, align 2
  %t2 = atomicrmw sub ptr %t0, i16 %t1 seq_cst, align 2
  ret i16 %t2
}

define dso_local i8 @"?bits@@YAEPECEE@Z"(ptr %a0, i8 %a1) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i8, align 1
  store ptr %a0, ptr %v20, align 8
  store i8 %a1, ptr %v21, align 1
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i8, ptr %v21, align 1
  %t2 = atomicrmw and ptr %t0, i8 %t1 seq_cst, align 1
  %t3 = load ptr, ptr %v20, align 8
  %t4 = trunc i32 128 to i8
  %t5 = atomicrmw or ptr %t3, i8 %t4 seq_cst, align 1
  %t6 = zext i8 %t2 to i32
  %t7 = zext i8 %t5 to i32
  %t8 = add nsw i32 %t6, %t7
  %t9 = load ptr, ptr %v20, align 8
  %t10 = trunc i32 1 to i8
  %t11 = atomicrmw xor ptr %t9, i8 %t10 seq_cst, align 1
  %t12 = zext i8 %t11 to i32
  %t13 = add nsw i32 %t8, %t12
  %t14 = trunc i32 %t13 to i8
  ret i8 %t14
}

define dso_local i32 @"?exchange@@YAHPECHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %v24, align 4
  %t2 = atomicrmw xchg ptr %t0, i32 %t1 seq_cst, align 4
  ret i32 %t2
}

define dso_local ptr @"?exchange_pointer@@YAPEAXPECREAXPEAX@Z"(ptr %a0, ptr %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = atomicrmw xchg ptr %t0, ptr %t1 seq_cst, align 8
  ret ptr %t2
}

define dso_local i32 @"?read@@YAHPEDH@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load atomic i32, ptr %t0 seq_cst, align 4
  ret i32 %t1
}

define dso_local void @"?write@@YAXPECHH@Z"(ptr %a0, i32 %a1) {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %a0, ptr %v31, align 8
  store i32 %a1, ptr %v32, align 4
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load i32, ptr %v32, align 4
  store atomic i32 %t1, ptr %t0 seq_cst, align 4
  ret void
}

define dso_local i32 @"?compare_exchange@@YAHPECHHH@Z"(ptr %a0, i32 %a1, i32 %a2) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  store ptr %a0, ptr %v34, align 8
  store i32 %a1, ptr %v35, align 4
  store i32 %a2, ptr %v36, align 4
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %v35, align 4
  %t2 = load i32, ptr %v36, align 4
  %t3 = cmpxchg ptr %t0, i32 %t2, i32 %t1 seq_cst seq_cst, align 4
  %t4 = extractvalue { i32, i1 } %t3, 0
  %t5 = extractvalue { i32, i1 } %t3, 1
  br i1 %t5, label %L2, label %L1
L1:
  store i32 %t4, ptr %v36, align 4
  br label %L2
L2:
  %t6 = load i32, ptr %v36, align 4
  ret i32 %t6
}

define dso_local zeroext i1 @"?exchanged@@YA_NPEC_J_J1@Z"(ptr %a0, i64 %a1, i64 %a2) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca i64, align 8
  %v40 = alloca i64, align 8
  store ptr %a0, ptr %v38, align 8
  store i64 %a1, ptr %v39, align 8
  store i64 %a2, ptr %v40, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i64, ptr %v39, align 8
  %t2 = load i64, ptr %v40, align 8
  %t3 = cmpxchg ptr %t0, i64 %t2, i64 %t1 seq_cst seq_cst, align 8
  %t4 = extractvalue { i64, i1 } %t3, 0
  %t5 = extractvalue { i64, i1 } %t3, 1
  br i1 %t5, label %L2, label %L1
L1:
  store i64 %t4, ptr %v40, align 8
  br label %L2
L2:
  ret i1 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca i64, align 8
  %v45 = alloca i16, align 2
  %v46 = alloca i8, align 1
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store i32 10, ptr %v43, align 4
  %t0 = sext i32 1000 to i64
  store i64 %t0, ptr %v44, align 8
  %t1 = trunc i32 50 to i16
  store i16 %t1, ptr %v45, align 2
  %t2 = trunc i32 15 to i8
  store i8 %t2, ptr %v46, align 1
  store i32 3, ptr %v47, align 4
  store i32 9, ptr %v48, align 4
  store ptr %v43, ptr %v49, align 8
  %t3 = call ptr @"?exchange_pointer@@YAPEAXPECREAXPEAX@Z"(ptr %v49, ptr %v47)
  store ptr %t3, ptr %v50, align 8
  %t4 = call i32 @"?add@@YAHPECHH@Z"(ptr %v43, i32 5)
  %t5 = sext i32 7 to i64
  %t6 = call i64 @"?add64@@YA_JPEC_J_J@Z"(ptr %v44, i64 %t5)
  %t7 = trunc i64 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  %t9 = trunc i32 8 to i16
  %t10 = call i16 @"?sub@@YAFPECFF@Z"(ptr %v45, i16 %t9)
  %t11 = sext i16 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  %t13 = load i16, ptr %v45, align 2
  %t14 = sext i16 %t13 to i32
  %t15 = add nsw i32 %t12, %t14
  %t16 = trunc i32 60 to i8
  %t17 = call i8 @"?bits@@YAEPECEE@Z"(ptr %v46, i8 %t16)
  %t18 = zext i8 %t17 to i32
  %t19 = add nsw i32 %t15, %t18
  %t20 = load i8, ptr %v46, align 1
  %t21 = zext i8 %t20 to i32
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"?exchange@@YAHPECHH@Z"(ptr %v47, i32 77)
  %t24 = add nsw i32 %t22, %t23
  %t25 = load i32, ptr %v47, align 4
  %t26 = add nsw i32 %t24, %t25
  %t27 = call i32 @"?read@@YAHPEDH@Z"(ptr %v43)
  %t28 = add nsw i32 %t26, %t27
  store i32 %t28, ptr %v51, align 4
  call void @"?write@@YAXPECHH@Z"(ptr %v43, i32 123)
  %t29 = load i32, ptr %v43, align 4
  %t30 = call i32 @"?compare_exchange@@YAHPECHHH@Z"(ptr %v48, i32 20, i32 9)
  %t31 = add nsw i32 %t29, %t30
  %t32 = load i32, ptr %v48, align 4
  %t33 = add nsw i32 %t31, %t32
  %t34 = call i32 @"?compare_exchange@@YAHPECHHH@Z"(ptr %v48, i32 30, i32 9)
  %t35 = mul nsw i32 %t34, 3
  %t36 = add nsw i32 %t33, %t35
  %t37 = load i32, ptr %v48, align 4
  %t38 = mul nsw i32 %t37, 5
  %t39 = add nsw i32 %t36, %t38
  %t40 = load i32, ptr %v51, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v51, align 4
  %t42 = sext i32 5 to i64
  %t43 = sext i32 1007 to i64
  %t44 = call zeroext i1 @"?exchanged@@YA_NPEC_J_J1@Z"(ptr %v44, i64 %t42, i64 %t43)
  br i1 %t44, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t45 = phi i32 [ 1000, %L1 ], [ 0, %L2 ]
  %t46 = sext i32 6 to i64
  %t47 = sext i32 1007 to i64
  %t48 = call zeroext i1 @"?exchanged@@YA_NPEC_J_J1@Z"(ptr %v44, i64 %t46, i64 %t47)
  br i1 %t48, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t49 = phi i32 [ 10000, %L4 ], [ 0, %L5 ]
  %t50 = add nsw i32 %t45, %t49
  %t51 = load i64, ptr %v44, align 8
  %t52 = trunc i64 %t51 to i32
  %t53 = add nsw i32 %t50, %t52
  %t54 = load ptr, ptr %v50, align 8
  %t55 = icmp eq ptr %t54, %v43
  br i1 %t55, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t56 = phi i32 [ 100000, %L7 ], [ 0, %L8 ]
  %t57 = add nsw i32 %t53, %t56
  %t58 = load ptr, ptr %v49, align 8
  %t59 = icmp eq ptr %t58, %v47
  br i1 %t59, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t60 = phi i32 [ 200000, %L10 ], [ 0, %L11 ]
  %t61 = add nsw i32 %t57, %t60
  %t62 = load i32, ptr %v51, align 4
  %t63 = add nsw i32 %t62, %t61
  store i32 %t63, ptr %v51, align 4
  %t64 = load i32, ptr %v51, align 4
  ret i32 %t64
}

