target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3UD@@A" = dso_local global [16 x i8] c"\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00", align 4

@"?known@@3UD@@B" = internal constant [16 x i8] c"\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00", align 4

@"?row@@3QBUD@@B" = internal constant [48 x i8] c"\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00", align 4

@"?from_const@@3PEBXEB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?known@@3UD@@B", i64 4) }>, align 8

@"?of_cast@@3UVoid@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?known@@3UD@@B", i64 4) }>, align 8

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 16
  %t2 = getelementptr inbounds i8, ptr @"?row@@3QBUD@@B", i64 %t1
  %t3 = icmp eq ptr %t2, null
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = select i1 %t3, ptr null, ptr %t4
  %t6 = call ptr @"??0Void@@QEAA@PEBX@Z"(ptr @"?of_row@@3UVoid@@A", ptr %t5)
  ret void
}

@"?of_row@@3UVoid@@A" = dso_local global [8 x i8] zeroinitializer, align 8

@"?by_pointer@@3UMember@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?g@@3UD@@A", i64 4) }>, align 8

@"?by_reference@@3UMember@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?g@@3UD@@A", i64 4) }>, align 8

@"?assigned@@3UAssigned@@A" = dso_local global <{ ptr, ptr, ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?g@@3UD@@A", i64 4), ptr getelementptr inbounds (i8, ptr @"?g@@3UD@@A", i64 4), ptr getelementptr inbounds (i8, ptr @"?g@@3UD@@A", i64 4) }>, align 8

@"?same@@3USame@@A" = dso_local global [1 x i8] c"\01", align 1

@"?table@@3PAPEBXA" = dso_local global <{ ptr, ptr }> <{ ptr getelementptr (i8, ptr @"?g@@3UD@@A", i64 4), ptr getelementptr (i8, ptr @"?known@@3UD@@B", i64 4) }>, align 8

@"?of_array@@3UVoid@@A" = dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?known@@3UD@@B", i64 4) }>, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"?gives_part@@YAPEBUS@@XZ"()
  %t1 = call ptr @"??0Void@@QEAA@PEBX@Z"(ptr @"?of_call@@3UVoid@@A", ptr %t0)
  ret void
}

@"?of_call@@3UVoid@@A" = dso_local global [8 x i8] zeroinitializer, align 8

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
  %t3 = icmp eq ptr @"?known@@3UD@@B", null
  %t4 = getelementptr inbounds i8, ptr @"?known@@3UD@@B", i64 4
  %t5 = select i1 %t3, ptr null, ptr %t4
  %t6 = icmp eq ptr @"?known@@3UD@@B", null
  %t7 = getelementptr inbounds i8, ptr @"?known@@3UD@@B", i64 4
  %t8 = select i1 %t6, ptr null, ptr %t7
  %t9 = icmp eq ptr %t5, %t8
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load ptr, ptr @"?from_const@@3PEBXEB", align 8
  %t11 = icmp eq ptr @"?known@@3UD@@B", null
  %t12 = getelementptr inbounds i8, ptr @"?known@@3UD@@B", i64 4
  %t13 = select i1 %t11, ptr null, ptr %t12
  %t14 = icmp eq ptr %t10, %t13
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ %t14, %L1 ]
  br i1 %t15, label %L3, label %L4
L3:
  %t16 = load ptr, ptr @"?of_cast@@3UVoid@@A", align 8
  %t17 = icmp eq ptr @"?known@@3UD@@B", null
  %t18 = getelementptr inbounds i8, ptr @"?known@@3UD@@B", i64 4
  %t19 = select i1 %t17, ptr null, ptr %t18
  %t20 = icmp eq ptr %t16, %t19
  br label %L4
L4:
  %t21 = phi i1 [ false, %L2 ], [ %t20, %L3 ]
  br i1 %t21, label %L5, label %L6
L5:
  %t22 = load ptr, ptr @"?of_row@@3UVoid@@A", align 8
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 16
  %t25 = getelementptr inbounds i8, ptr @"?row@@3QBUD@@B", i64 %t24
  %t26 = icmp eq ptr %t25, null
  %t27 = getelementptr inbounds i8, ptr %t25, i64 4
  %t28 = select i1 %t26, ptr null, ptr %t27
  %t29 = icmp eq ptr %t22, %t28
  br label %L6
L6:
  %t30 = phi i1 [ false, %L4 ], [ %t29, %L5 ]
  br i1 %t30, label %L7, label %L8
L7:
  %t31 = load ptr, ptr @"?by_pointer@@3UMember@@A", align 8
  %t32 = load ptr, ptr %v82, align 8
  %t33 = icmp eq ptr %t31, %t32
  br label %L8
L8:
  %t34 = phi i1 [ false, %L6 ], [ %t33, %L7 ]
  br i1 %t34, label %L9, label %L10
L9:
  %t35 = load ptr, ptr @"?by_reference@@3UMember@@A", align 8
  %t36 = load ptr, ptr %v82, align 8
  %t37 = icmp eq ptr %t35, %t36
  br label %L10
L10:
  %t38 = phi i1 [ false, %L8 ], [ %t37, %L9 ]
  %t39 = zext i1 %t38 to i32
  store i32 %t39, ptr %v83, align 4
  %t40 = load ptr, ptr @"?assigned@@3UAssigned@@A", align 8
  %t41 = load ptr, ptr %v82, align 8
  %t42 = icmp eq ptr %t40, %t41
  br i1 %t42, label %L11, label %L12
L11:
  %t43 = load i8, ptr @"?same@@3USame@@A", align 1
  %t44 = trunc i8 %t43 to i1
  br label %L12
L12:
  %t45 = phi i1 [ false, %L10 ], [ %t44, %L11 ]
  br i1 %t45, label %L13, label %L14
L13:
  %t46 = sext i32 0 to i64
  %t47 = mul i64 %t46, 8
  %t48 = getelementptr inbounds i8, ptr @"?table@@3PAPEBXA", i64 %t47
  %t49 = load ptr, ptr %t48, align 8
  %t50 = load ptr, ptr %v82, align 8
  %t51 = icmp eq ptr %t49, %t50
  br label %L14
L14:
  %t52 = phi i1 [ false, %L12 ], [ %t51, %L13 ]
  br i1 %t52, label %L15, label %L16
L15:
  %t53 = sext i32 1 to i64
  %t54 = mul i64 %t53, 8
  %t55 = getelementptr inbounds i8, ptr @"?table@@3PAPEBXA", i64 %t54
  %t56 = load ptr, ptr %t55, align 8
  %t57 = icmp eq ptr @"?known@@3UD@@B", null
  %t58 = getelementptr inbounds i8, ptr @"?known@@3UD@@B", i64 4
  %t59 = select i1 %t57, ptr null, ptr %t58
  %t60 = icmp eq ptr %t56, %t59
  br label %L16
L16:
  %t61 = phi i1 [ false, %L14 ], [ %t60, %L15 ]
  %t62 = zext i1 %t61 to i32
  %t63 = mul nsw i32 2, %t62
  %t64 = load i32, ptr %v83, align 4
  %t65 = add nsw i32 %t64, %t63
  store i32 %t65, ptr %v83, align 4
  %t66 = load ptr, ptr @"?of_array@@3UVoid@@A", align 8
  %t67 = icmp eq ptr @"?known@@3UD@@B", null
  %t68 = getelementptr inbounds i8, ptr @"?known@@3UD@@B", i64 4
  %t69 = select i1 %t67, ptr null, ptr %t68
  %t70 = icmp eq ptr %t66, %t69
  br i1 %t70, label %L17, label %L18
L17:
  %t71 = load ptr, ptr @"?of_call@@3UVoid@@A", align 8
  %t72 = call ptr @"?gives_part@@YAPEBUS@@XZ"()
  %t73 = icmp eq ptr %t71, %t72
  br label %L18
L18:
  %t74 = phi i1 [ false, %L16 ], [ %t73, %L17 ]
  %t75 = zext i1 %t74 to i32
  %t76 = mul nsw i32 4, %t75
  %t77 = load i32, ptr %v83, align 4
  %t78 = add nsw i32 %t77, %t76
  store i32 %t78, ptr %v83, align 4
  %t79 = load i32, ptr %v83, align 4
  %t80 = mul nsw i32 %t79, 100000
  %t81 = call i32 @"?picked@@YAHXZ"()
  %t82 = mul nsw i32 %t81, 10
  %t83 = add nsw i32 %t80, %t82
  %t84 = call i32 @"?locals@@YAHXZ"()
  %t85 = add nsw i32 %t83, %t84
  ret i32 %t85
}

define linkonce_odr dso_local ptr @"??0Void@@QEAA@PEBX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Void@@QEAA@PEBX@Z" = comdat any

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

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.78.0" = internal global [16 x i8] c"\01\00\00\00\03\00\00\00\04\00\00\00\06\00\00\00", align 4

@"static.79.1" = internal global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"static.78.0", i64 4) }>, align 8

@"static.80.2" = internal constant <{ ptr }> <{ ptr getelementptr (i8, ptr @"static.78.0", i64 4) }>, align 8

