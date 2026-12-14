target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Log@@3PAHA" = internal global [64 x i32] zeroinitializer, align 4

@"?N@@3HA" = internal global i32 0, align 4

@"?T1@@3QBUR@@B" = internal constant [16 x i8] c"\04\00\00\00\01\00\00\00\FF\FF\FF\FF\00\00\00\00", align 4

@"?T5@@3PAUR@@A" = dso_local global [16 x i8] c"\04\00\00\00\01\00\00\00\FF\FF\FF\FF\00\00\00\00", align 4

@"?T4@@3UR@@B" = internal constant [8 x i8] c"\FF\FF\FF\FF\03\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  ret void
}

@"?G@@3UR@@A" = dso_local global [8 x i8] c"\FF\FF\FF\FF\00\00\00\00", align 4

define internal void @"global.init.1"() {
L0:
  ret void
}

@"?GB@@3UBig@@A" = dso_local global [28 x i8] c"\FF\FF\FF\FF\00\00\00\00\FF\FF\FF\FF\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00", align 4

define dso_local i64 @"?mk@@YA?AUR@@XZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 -1, ptr %m0, align 4
  %t0 = load i64, ptr %m0, align 4
  ret i64 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca [2 x [8 x i8]], align 4
  %v48 = alloca [12 x i8], align 4
  %v49 = alloca [28 x i8], align 4
  %v50 = alloca ptr, align 8
  %v51 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v46, i8 0, i64 8, i1 false)
  store i32 -1, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 16, i1 false)
  store i32 -1, ptr %v47, align 4
  %t0 = getelementptr inbounds i8, ptr %v47, i64 8
  store i32 -1, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 8, i1 false)
  store i32 -1, ptr %v47, align 4
  store i32 4, ptr %v47, align 4
  %t1 = getelementptr inbounds i8, ptr %v47, i64 4
  store i32 1, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 12, i1 false)
  store i32 -1, ptr %v48, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 8, i1 false)
  store i32 -1, ptr %v48, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 28, i1 false)
  store i32 -1, ptr %v49, align 4
  %t2 = getelementptr inbounds i8, ptr %v49, i64 8
  store i32 -1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v49, i64 16
  store i32 -1, ptr %t3, align 4
  %t4 = sext i32 2 to i64
  %t5 = mul i64 %t4, 8
  %t6 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t5)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t7 = load i64, ptr %m0, align 8
  %t8 = icmp ult i64 %t7, %t4
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = getelementptr inbounds [8 x i8], ptr %t6, i64 %t7
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  store i32 -1, ptr %t9, align 4
  %t10 = add i64 %t7, 1
  store i64 %t10, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t6, ptr %v50, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t12
  %t14 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %t13)
  call void @"?put@@YAXH@Z"(i32 %t14)
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 8
  %t17 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t16
  %t18 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %t17)
  call void @"?put@@YAXH@Z"(i32 %t18)
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr @"?T5@@3PAUR@@A", i64 %t20
  %t22 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %t21)
  call void @"?put@@YAXH@Z"(i32 %t22)
  %t23 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr @"?T4@@3UR@@B")
  call void @"?put@@YAXH@Z"(i32 %t23)
  %t24 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr @"?G@@3UR@@A")
  call void @"?put@@YAXH@Z"(i32 %t24)
  %t25 = sext i32 2 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr @"?GB@@3UBig@@A", i64 %t26
  %t28 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %t27)
  call void @"?put@@YAXH@Z"(i32 %t28)
  %t29 = call i64 @"?mk@@YA?AUR@@XZ"()
  store i64 %t29, ptr %m1, align 4
  %t30 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %m1)
  call void @"?put@@YAXH@Z"(i32 %t30)
  %t31 = call i64 @"??$vi@UR@@@@YA?AUR@@XZ"()
  store i64 %t31, ptr %m2, align 4
  %t32 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %m2)
  call void @"?put@@YAXH@Z"(i32 %t32)
  %t33 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr @"static.45.0")
  call void @"?put@@YAXH@Z"(i32 %t33)
  %t34 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %v46)
  call void @"?put@@YAXH@Z"(i32 %t34)
  %t35 = sext i32 0 to i64
  %t36 = mul i64 %t35, 8
  %t37 = getelementptr inbounds i8, ptr %v47, i64 %t36
  %t38 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %t37)
  call void @"?put@@YAXH@Z"(i32 %t38)
  %t39 = sext i32 1 to i64
  %t40 = mul i64 %t39, 8
  %t41 = getelementptr inbounds i8, ptr %v47, i64 %t40
  %t42 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %t41)
  call void @"?put@@YAXH@Z"(i32 %t42)
  %t43 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %v48)
  call void @"?put@@YAXH@Z"(i32 %t43)
  %t44 = sext i32 1 to i64
  %t45 = mul i64 %t44, 8
  %t46 = getelementptr inbounds i8, ptr %v49, i64 %t45
  %t47 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %t46)
  call void @"?put@@YAXH@Z"(i32 %t47)
  %t48 = load ptr, ptr %v50, align 8
  %t49 = sext i32 1 to i64
  %t50 = mul i64 %t49, 8
  %t51 = getelementptr inbounds i8, ptr %t48, i64 %t50
  %t52 = call i32 @"?chk@@YAHAEBUR@@@Z"(ptr %t51)
  call void @"?put@@YAXH@Z"(i32 %t52)
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 8, i1 false)
  store i32 4, ptr %v51, align 4
  %t53 = getelementptr inbounds i8, ptr %v51, i64 4
  %t54 = trunc i32 6 to i16
  store i16 %t54, ptr %t53, align 2
  %t55 = sext i32 0 to i64
  %t56 = mul i64 %t55, 8
  %t57 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t56
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp ne i32 %t58, -1
  br i1 %t59, label %L4, label %L5
L4:
  %t60 = sext i32 0 to i64
  %t61 = mul i64 %t60, 8
  %t62 = getelementptr inbounds i8, ptr @"?T1@@3QBUR@@B", i64 %t61
  %t63 = load i32, ptr %t62, align 4
  %t64 = sext i32 %t63 to i64
  %t65 = getelementptr inbounds i8, ptr %v51, i64 %t64
  %t66 = load i16, ptr %t65, align 2
  %t67 = sext i16 %t66 to i32
  br label %L6
L5:
  %t68 = sub nsw i32 0, 1
  br label %L6
L6:
  %t69 = phi i32 [ %t67, %L4 ], [ %t68, %L5 ]
  call void @"?put@@YAXH@Z"(i32 %t69)
  %t70 = load ptr, ptr %v50, align 8
  %t71 = icmp ne ptr %t70, null
  br i1 %t71, label %L7, label %L8
L7:
  call void @"??_V@YAXPEAX@Z"(ptr %t70)
  br label %L8
L8:
  %t72 = call i32 @"?digest@@YAHXZ"()
  ret i32 %t72
}

define linkonce_odr dso_local i32 @"?chk@@YAHAEBUR@@@Z"(ptr %a0) comdat {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp ne i32 %t1, -1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t3
}

$"?chk@@YAHAEBUR@@@Z" = comdat any

define internal void @"?put@@YAXH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr @"?N@@3HA", align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v13, align 4
  %t3 = load i32, ptr @"?N@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?N@@3HA", align 4
  %t5 = sext i32 %t3 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t6
  store i32 %t2, ptr %t7, align 4
  br label %L2
L2:
  ret void
}

define linkonce_odr dso_local i64 @"??$vi@UR@@@@YA?AUR@@XZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  store i32 -1, ptr %m0, align 4
  %t0 = load i64, ptr %m0, align 4
  ret i64 %t0
}

$"??$vi@UR@@@@YA?AUR@@XZ" = comdat any

define internal i32 @"?digest@@YAHXZ"() {
L0:
  %v16 = alloca i32, align 4
  %v17 = alloca i32, align 4
  store i32 0, ptr %v16, align 4
  store i32 0, ptr %v17, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr @"?N@@3HA", align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v16, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load i32, ptr %v17, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr @"?Log@@3PAHA", i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t4, %t9
  store i32 %t10, ptr %v16, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v17, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v17, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v16, align 4
  %t14 = load i32, ptr @"?N@@3HA", align 4
  %t15 = xor i32 %t13, %t14
  ret i32 %t15
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

@"static.45.0" = internal global [8 x i8] c"\FF\FF\FF\FF\00\00\00\00", align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

