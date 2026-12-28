target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3UD@@A" = dso_local global [16 x i8] c"\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00", align 4

@"?known@@3UD@@B" = internal constant [16 x i8] c"\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00", align 4

@"?row@@3QBUD@@B" = internal constant [48 x i8] c"\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00", align 16

@"?from_const@@3PEBXEB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?known@@3UD@@B", i64 4) }>, align 8

@"?of_cast@@3UVoid@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?known@@3UD@@B", i64 4) }>, align 8

@"?of_row@@3UVoid@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?row@@3QBUD@@B", i64 20) }>, align 8

@"?by_pointer@@3UMember@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?g@@3UD@@A", i64 4) }>, align 8

@"?by_reference@@3UMember@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?g@@3UD@@A", i64 4) }>, align 8

@"?assigned@@3UAssigned@@A" = dso_local global <{ ptr, ptr, ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?g@@3UD@@A", i64 4), ptr getelementptr inbounds (i8, ptr @"?g@@3UD@@A", i64 4), ptr getelementptr inbounds (i8, ptr @"?g@@3UD@@A", i64 4) }>, align 8

@"?same@@3USame@@A" = dso_local global [1 x i8] c"\01", align 1

@"?table@@3PAPEBXA" = dso_local global <{ ptr, ptr }> <{ ptr getelementptr (i8, ptr @"?g@@3UD@@A", i64 4), ptr getelementptr (i8, ptr @"?known@@3UD@@B", i64 4) }>, align 16

@"?of_array@@3UVoid@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?known@@3UD@@B", i64 4) }>, align 8

@"?of_call@@3UVoid@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?row@@3QBUD@@B", i64 36) }>, align 8

@"?pick_part@@3UPick@@B" = internal constant [4 x i8] c"\01\00\00\00", align 4

@"?pick_cast@@3UPick@@B" = internal constant [4 x i8] c"\01\00\00\00", align 4

@"?pick_call@@3UPick@@B" = internal constant [4 x i8] c"\01\00\00\00", align 4

@"?pick_whole@@3UPick@@B" = internal constant [4 x i8] c"\02\00\00\00", align 4

define dso_local i32 @"?picked@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?pick_part@@3UPick@@B", align 4
  %t1 = mul nsw i32 %t0, 1000
  %t2 = load i32, ptr @"?pick_cast@@3UPick@@B", align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?pick_call@@3UPick@@B", align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?pick_whole@@3UPick@@B", align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?locals@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"static.79.1", align 8
  %t1 = load ptr, ptr @"static.80.2", align 8
  %t2 = icmp eq ptr %t0, %t1
  %t3 = zext i1 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca i32, align 4
  %t0 = icmp eq ptr @"?g@@3UD@@A", null
  %t1 = getelementptr inbounds i8, ptr @"?g@@3UD@@A", i64 4
  %t2 = select i1 %t0, ptr null, ptr %t1
  store ptr %t2, ptr %v82, align 8
  %t3 = icmp eq ptr getelementptr inbounds (i8, ptr @"?known@@3UD@@B", i64 4), getelementptr inbounds (i8, ptr @"?known@@3UD@@B", i64 4)
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr @"?from_const@@3PEBXEB", align 8
  %t5 = icmp eq ptr %t4, getelementptr inbounds (i8, ptr @"?known@@3UD@@B", i64 4)
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load ptr, ptr @"?of_cast@@3UVoid@@A", align 8
  %t8 = icmp eq ptr %t7, getelementptr inbounds (i8, ptr @"?known@@3UD@@B", i64 4)
  br label %L4
L4:
  %t9 = phi i1 [ false, %L2 ], [ %t8, %L3 ]
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load ptr, ptr @"?of_row@@3UVoid@@A", align 8
  %t11 = sext i32 1 to i64
  %t12 = mul i64 %t11, 16
  %t13 = getelementptr inbounds i8, ptr @"?row@@3QBUD@@B", i64 %t12
  %t14 = icmp eq ptr %t13, null
  %t15 = getelementptr inbounds i8, ptr %t13, i64 4
  %t16 = select i1 %t14, ptr null, ptr %t15
  %t17 = icmp eq ptr %t10, %t16
  br label %L6
L6:
  %t18 = phi i1 [ false, %L4 ], [ %t17, %L5 ]
  br i1 %t18, label %L7, label %L8
L7:
  %t19 = load ptr, ptr @"?by_pointer@@3UMember@@A", align 8
  %t20 = load ptr, ptr %v82, align 8
  %t21 = icmp eq ptr %t19, %t20
  br label %L8
L8:
  %t22 = phi i1 [ false, %L6 ], [ %t21, %L7 ]
  br i1 %t22, label %L9, label %L10
L9:
  %t23 = load ptr, ptr @"?by_reference@@3UMember@@A", align 8
  %t24 = load ptr, ptr %v82, align 8
  %t25 = icmp eq ptr %t23, %t24
  br label %L10
L10:
  %t26 = phi i1 [ false, %L8 ], [ %t25, %L9 ]
  %t27 = zext i1 %t26 to i32
  store i32 %t27, ptr %v83, align 4
  %t28 = load ptr, ptr @"?assigned@@3UAssigned@@A", align 8
  %t29 = load ptr, ptr %v82, align 8
  %t30 = icmp eq ptr %t28, %t29
  br i1 %t30, label %L11, label %L12
L11:
  %t31 = load i8, ptr @"?same@@3USame@@A", align 1
  %t32 = trunc i8 %t31 to i1
  br label %L12
L12:
  %t33 = phi i1 [ false, %L10 ], [ %t32, %L11 ]
  br i1 %t33, label %L13, label %L14
L13:
  %t34 = sext i32 0 to i64
  %t35 = mul i64 %t34, 8
  %t36 = getelementptr inbounds i8, ptr @"?table@@3PAPEBXA", i64 %t35
  %t37 = load ptr, ptr %t36, align 8
  %t38 = load ptr, ptr %v82, align 8
  %t39 = icmp eq ptr %t37, %t38
  br label %L14
L14:
  %t40 = phi i1 [ false, %L12 ], [ %t39, %L13 ]
  br i1 %t40, label %L15, label %L16
L15:
  %t41 = sext i32 1 to i64
  %t42 = mul i64 %t41, 8
  %t43 = getelementptr inbounds i8, ptr @"?table@@3PAPEBXA", i64 %t42
  %t44 = load ptr, ptr %t43, align 8
  %t45 = icmp eq ptr %t44, getelementptr inbounds (i8, ptr @"?known@@3UD@@B", i64 4)
  br label %L16
L16:
  %t46 = phi i1 [ false, %L14 ], [ %t45, %L15 ]
  %t47 = zext i1 %t46 to i32
  %t48 = mul nsw i32 2, %t47
  %t49 = load i32, ptr %v83, align 4
  %t50 = add nsw i32 %t49, %t48
  store i32 %t50, ptr %v83, align 4
  %t51 = load ptr, ptr @"?of_array@@3UVoid@@A", align 8
  %t52 = icmp eq ptr %t51, getelementptr inbounds (i8, ptr @"?known@@3UD@@B", i64 4)
  br i1 %t52, label %L17, label %L18
L17:
  %t53 = load ptr, ptr @"?of_call@@3UVoid@@A", align 8
  %t54 = call ptr @"?gives_part@@YAPEBUS@@XZ"()
  %t55 = icmp eq ptr %t53, %t54
  br label %L18
L18:
  %t56 = phi i1 [ false, %L16 ], [ %t55, %L17 ]
  %t57 = zext i1 %t56 to i32
  %t58 = mul nsw i32 4, %t57
  %t59 = load i32, ptr %v83, align 4
  %t60 = add nsw i32 %t59, %t58
  store i32 %t60, ptr %v83, align 4
  %t61 = load i32, ptr %v83, align 4
  %t62 = mul nsw i32 %t61, 100000
  %t63 = call i32 @"?picked@@YAHXZ"()
  %t64 = mul nsw i32 %t63, 10
  %t65 = add nsw i32 %t62, %t64
  %t66 = call i32 @"?locals@@YAHXZ"()
  %t67 = add nsw i32 %t65, %t66
  ret i32 %t67
}

define linkonce_odr dso_local ptr @"?gives_part@@YAPEBUS@@XZ"() comdat {
L0:
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?row@@3QBUD@@B", i64 %t1
  %t3 = icmp eq ptr %t2, null
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = select i1 %t3, ptr null, ptr %t4
  ret ptr %t5
}

$"?gives_part@@YAPEBUS@@XZ" = comdat any

@"static.78.0" = internal global [16 x i8] c"\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00", align 4

@"static.79.1" = internal global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"static.78.0", i64 4) }>, align 8

@"static.80.2" = internal constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"static.78.0", i64 4) }>, align 8

