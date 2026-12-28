target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run1@@YAHXZ"() {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  %t0 = load ptr, ptr @"?File@Info@@2QEBDEB", align 8
  store ptr %t0, ptr %v27, align 8
  store i32 0, ptr %v28, align 4
  br label %L1
L1:
  %t1 = load ptr, ptr %v27, align 8
  %t2 = load i32, ptr %v28, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = icmp ne i8 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load i32, ptr %v28, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v28, align 4
  br label %L1
L3:
  %t9 = load i32, ptr %v28, align 4
  %t10 = icmp sgt i32 %t9, 0
  br i1 %t10, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t11 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  %t12 = sext i32 2 to i64
  %t13 = mul i64 %t12, 2
  %t14 = getelementptr inbounds i8, ptr @.str.2, i64 %t13
  %t15 = load i16, ptr %t14, align 2
  %t16 = zext i16 %t15 to i32
  %t17 = add nsw i32 %t11, %t16
  %t18 = call i32 @"??$len@UDim@@@@YAHXZ"()
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add nsw i32 %t17, %t19
  %t21 = sext i32 1 to i64
  %t22 = getelementptr inbounds i8, ptr @.str.3, i64 %t21
  %t23 = load i8, ptr %t22, align 1
  %t24 = sext i8 %t23 to i32
  %t25 = mul nsw i32 %t24, 10000
  %t26 = add nsw i32 %t20, %t25
  ret i32 %t26
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.73.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.73.0.guard")
  %t4 = load atomic i32, ptr @"static.73.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v73 = getelementptr inbounds i8, ptr @"static.73.0", i64 0
  %t6 = call ptr @"??0Wide@@QEAA@HHHHHHHHHHHHHHHHHHHH@Z"(ptr %v73, i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18, i32 19, i32 20)
  call void @_Init_thread_footer(ptr @"static.73.0.guard")
  br label %L3
L3:
  %t7 = call i32 @"?run1@@YAHXZ"()
  %t8 = load i32, ptr @"static.73.0", align 4
  %t9 = mul nsw i32 %t8, 7
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?wide@@YAHHHHHHHHHHHHHHHHHHH@Z"(i32 1, i32 2, i32 3, i32 4, i32 5, i32 6, i32 7, i32 8, i32 9, i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17, i32 18)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$len@UDim@@@@YAHXZ"() comdat {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca ptr, align 8
  store i32 0, ptr %v24, align 4
  store ptr @.str.4, ptr %v25, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v24, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v24, align 4
  br label %L3
L3:
  %t5 = load ptr, ptr %v25, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v25, align 8
  br label %L1
L4:
  %t7 = load i32, ptr %v24, align 4
  ret i32 %t7
}

$"??$len@UDim@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Wide@@QEAA@HHHHHHHHHHHHHHHHHHHH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6, i32 %a7, i32 %a8, i32 %a9, i32 %a10, i32 %a11, i32 %a12, i32 %a13, i32 %a14, i32 %a15, i32 %a16, i32 %a17, i32 %a18, i32 %a19) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca i32, align 4
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  %v49 = alloca i32, align 4
  %v50 = alloca i32, align 4
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  store i32 %a2, ptr %v34, align 4
  store i32 %a3, ptr %v35, align 4
  store i32 %a4, ptr %v36, align 4
  store i32 %a5, ptr %v37, align 4
  store i32 %a6, ptr %v38, align 4
  store i32 %a7, ptr %v39, align 4
  store i32 %a8, ptr %v40, align 4
  store i32 %a9, ptr %v41, align 4
  store i32 %a10, ptr %v42, align 4
  store i32 %a11, ptr %v43, align 4
  store i32 %a12, ptr %v44, align 4
  store i32 %a13, ptr %v45, align 4
  store i32 %a14, ptr %v46, align 4
  store i32 %a15, ptr %v47, align 4
  store i32 %a16, ptr %v48, align 4
  store i32 %a17, ptr %v49, align 4
  store i32 %a18, ptr %v50, align 4
  store i32 %a19, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v32, align 4
  %t3 = load i32, ptr %v33, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v34, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr %v35, align 4
  %t9 = add nsw i32 %t7, %t8
  %t10 = load i32, ptr %v36, align 4
  %t11 = add nsw i32 %t9, %t10
  %t12 = load i32, ptr %v37, align 4
  %t13 = add nsw i32 %t11, %t12
  %t14 = load i32, ptr %v38, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = load i32, ptr %v39, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = load i32, ptr %v40, align 4
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i32, ptr %v41, align 4
  %t21 = add nsw i32 %t19, %t20
  %t22 = load i32, ptr %v42, align 4
  %t23 = add nsw i32 %t21, %t22
  %t24 = load i32, ptr %v43, align 4
  %t25 = add nsw i32 %t23, %t24
  %t26 = load i32, ptr %v44, align 4
  %t27 = add nsw i32 %t25, %t26
  %t28 = load i32, ptr %v45, align 4
  %t29 = add nsw i32 %t27, %t28
  %t30 = load i32, ptr %v46, align 4
  %t31 = add nsw i32 %t29, %t30
  %t32 = load i32, ptr %v47, align 4
  %t33 = add nsw i32 %t31, %t32
  %t34 = load i32, ptr %v48, align 4
  %t35 = add nsw i32 %t33, %t34
  %t36 = load i32, ptr %v49, align 4
  %t37 = add nsw i32 %t35, %t36
  %t38 = load i32, ptr %v50, align 4
  %t39 = add nsw i32 %t37, %t38
  %t40 = load i32, ptr %v51, align 4
  %t41 = mul nsw i32 %t40, 3
  %t42 = add nsw i32 %t39, %t41
  store i32 %t42, ptr %t1, align 4
  %t43 = load ptr, ptr %this.addr, align 8
  ret ptr %t43
}

$"??0Wide@@QEAA@HHHHHHHHHHHHHHHHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?wide@@YAHHHHHHHHHHHHHHHHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6, i32 %a7, i32 %a8, i32 %a9, i32 %a10, i32 %a11, i32 %a12, i32 %a13, i32 %a14, i32 %a15, i32 %a16, i32 %a17) comdat {
L0:
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca i32, align 4
  %v66 = alloca i32, align 4
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  store i32 %a1, ptr %v54, align 4
  store i32 %a2, ptr %v55, align 4
  store i32 %a3, ptr %v56, align 4
  store i32 %a4, ptr %v57, align 4
  store i32 %a5, ptr %v58, align 4
  store i32 %a6, ptr %v59, align 4
  store i32 %a7, ptr %v60, align 4
  store i32 %a8, ptr %v61, align 4
  store i32 %a9, ptr %v62, align 4
  store i32 %a10, ptr %v63, align 4
  store i32 %a11, ptr %v64, align 4
  store i32 %a12, ptr %v65, align 4
  store i32 %a13, ptr %v66, align 4
  store i32 %a14, ptr %v67, align 4
  store i32 %a15, ptr %v68, align 4
  store i32 %a16, ptr %v69, align 4
  store i32 %a17, ptr %v70, align 4
  %t0 = load i32, ptr %v53, align 4
  %t1 = load i32, ptr %v54, align 4
  %t2 = sub nsw i32 %t0, %t1
  %t3 = load i32, ptr %v55, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load i32, ptr %v56, align 4
  %t6 = sub nsw i32 %t4, %t5
  %t7 = load i32, ptr %v57, align 4
  %t8 = add nsw i32 %t6, %t7
  %t9 = load i32, ptr %v58, align 4
  %t10 = sub nsw i32 %t8, %t9
  %t11 = load i32, ptr %v59, align 4
  %t12 = add nsw i32 %t10, %t11
  %t13 = load i32, ptr %v60, align 4
  %t14 = sub nsw i32 %t12, %t13
  %t15 = load i32, ptr %v61, align 4
  %t16 = add nsw i32 %t14, %t15
  %t17 = load i32, ptr %v62, align 4
  %t18 = sub nsw i32 %t16, %t17
  %t19 = load i32, ptr %v63, align 4
  %t20 = add nsw i32 %t18, %t19
  %t21 = load i32, ptr %v64, align 4
  %t22 = sub nsw i32 %t20, %t21
  %t23 = load i32, ptr %v65, align 4
  %t24 = add nsw i32 %t22, %t23
  %t25 = load i32, ptr %v66, align 4
  %t26 = sub nsw i32 %t24, %t25
  %t27 = load i32, ptr %v67, align 4
  %t28 = add nsw i32 %t26, %t27
  %t29 = load i32, ptr %v68, align 4
  %t30 = sub nsw i32 %t28, %t29
  %t31 = load i32, ptr %v69, align 4
  %t32 = add nsw i32 %t30, %t31
  %t33 = load i32, ptr %v70, align 4
  %t34 = mul nsw i32 %t33, 5
  %t35 = sub nsw i32 %t32, %t34
  ret i32 %t35
}

$"?wide@@YAHHHHHHHHHHHHHHHHHHH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.1 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.2 = private unnamed_addr constant [9 x i16] [i16 71, i16 69, i16 78, i16 95, i16 83, i16 82, i16 71, i16 66, i16 0], align 2

@.str.3 = private unnamed_addr constant [6 x i8] c"hello\00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"ABCD\00", align 1

$"?File@Info@@2QEBDEB" = comdat any

@"?File@Info@@2QEBDEB" = linkonce_odr dso_local constant <{ ptr }> <{ ptr @.str.1 }>, comdat, align 8

@"static.73.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.73.0.guard" = internal global i32 0, align 4

