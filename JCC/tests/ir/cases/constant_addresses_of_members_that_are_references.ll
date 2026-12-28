target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@@3HA" = dso_local global i32 4, align 4

@"?y@@3PAHA" = dso_local global [2 x i32] [i32 5, i32 6], align 4

@"?r@N@@2AEAHEA" = dso_local constant ptr @"?x@@3HA", align 8

@"?a@N@@2AEAY01$$CBHEA" = dso_local constant ptr @"?y@@3PAHA", align 8

define internal void @"global.init.0"() {
L0:
  %t0 = load ptr, ptr @"?p@@3QEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?p@@3QEAHEA" = dso_local constant <{ ptr }> <{ ptr @"?x@@3HA" }>, align 8

@"?p0@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?x@@3HA" }>, align 8

@"?p1@@3PEAY01$$CBHEA" = dso_local global <{ ptr }> <{ ptr @"?y@@3PAHA" }>, align 8

@"?p2@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?y@@3PAHA", i64 4) }>, align 8

@"?p3@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?x@@3HA" }>, align 8

@"?p4@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?x@@3HA" }>, align 8

@"?h@@3UH@@A" = dso_local global <{ ptr, ptr }> <{ ptr @"?x@@3HA", ptr @"?x@@3HA" }>, align 8

@"?mp@@3PEQM@@Y01HEQ1@" = dso_local global i32 0, align 4

@"?cmp@@3PERM@@Y121$$CBHER1@" = internal global [4 x i8] c"\08\00\00\00", align 4

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v56 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v56, align 8
  %t0 = load ptr, ptr %v56, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 6, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?$RT1@held@@3$$QEAV<lambda_1>@0?A0x74C3D617@@EA", ptr align 1 %m0, i64 4, i1 false)
  store ptr @"?$RT1@held@@3$$QEAV<lambda_1>@0?A0x74C3D617@@EA", ptr @"?held@@3$$QEAV<lambda_1>@0?A0x74C3D617@@EA", align 8
  ret void
}

@"?$RT1@held@@3$$QEAV<lambda_1>@0?A0x74C3D617@@EA" = internal global [4 x i8] zeroinitializer, align 4

@"?held@@3$$QEAV<lambda_1>@0?A0x74C3D617@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v58 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v58, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr @"?x@@3HA", ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?$RT1@held_too@@3AEBV<lambda_1>@0?A0x74C3D617@@EB", ptr align 1 %m0, i64 8, i1 false)
  store ptr @"?$RT1@held_too@@3AEBV<lambda_1>@0?A0x74C3D617@@EB", ptr @"?held_too@@3AEBV<lambda_1>@0?A0x74C3D617@@EB", align 8
  ret void
}

@"?$RT1@held_too@@3AEBV<lambda_1>@0?A0x74C3D617@@EB" = internal global [8 x i8] zeroinitializer, align 8

@"?held_too@@3AEBV<lambda_1>@0?A0x74C3D617@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?f@@YAHPEQM@@Y01H@Z"(i32 %a0) {
L0:
  %v52 = alloca i32, align 4
  %v54 = alloca [32 x i8], align 4
  store i32 %a0, ptr %v52, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  store i32 7, ptr %v54, align 4
  %t0 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 8, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v54, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 24, i1 false)
  %t2 = load i32, ptr %v52, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %v54, i64 %t3
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v60 = alloca [32 x i8], align 4
  store i32 9, ptr @"?x@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 8, i1 false)
  store i32 1, ptr %v60, align 4
  %t0 = getelementptr inbounds i8, ptr %v60, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v60, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  store i32 6, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 8, i1 false)
  store i32 7, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 8, ptr %t6, align 4
  %t7 = load i32, ptr @"?early@@3HA", align 4
  %t8 = load ptr, ptr @"?p0@@3PEAHEA", align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = load ptr, ptr @"?p1@@3PEAY01$$CBHEA", align 8
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t10, %t16
  %t18 = load ptr, ptr @"?p2@@3PEBHEB", align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 100
  %t21 = add nsw i32 %t17, %t20
  %t22 = load ptr, ptr @"?p3@@3PEAHEA", align 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  %t25 = load ptr, ptr @"?p4@@3PEAHEA", align 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  %t28 = load ptr, ptr @"?h@@3UH@@A", align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t27, %t29
  %t31 = getelementptr inbounds i8, ptr @"?h@@3UH@@A", i64 8
  %t32 = load ptr, ptr %t31, align 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t30, %t33
  %t35 = load i32, ptr @"?mp@@3PEQM@@Y01HEQ1@", align 4
  %t36 = sext i32 %t35 to i64
  %t37 = getelementptr inbounds i8, ptr %v60, i64 %t36
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 1000
  %t43 = add nsw i32 %t34, %t42
  %t44 = load i32, ptr @"?cmp@@3PERM@@Y121$$CBHER1@", align 4
  %t45 = sext i32 %t44 to i64
  %t46 = getelementptr inbounds i8, ptr %v60, i64 %t45
  %t47 = sext i32 2 to i64
  %t48 = mul i64 %t47, 8
  %t49 = getelementptr inbounds i8, ptr %t46, i64 %t48
  %t50 = sext i32 1 to i64
  %t51 = mul i64 %t50, 4
  %t52 = getelementptr inbounds i8, ptr %t49, i64 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = mul nsw i32 %t53, 10000
  %t55 = add nsw i32 %t43, %t54
  %t56 = call i32 @"?f@@YAHPEQM@@Y01H@Z"(i32 0)
  %t57 = mul nsw i32 %t56, 100000
  %t58 = add nsw i32 %t55, %t57
  %t59 = load ptr, ptr @"?held@@3$$QEAV<lambda_1>@0?A0x74C3D617@@EA", align 8
  %t60 = call i32 @"lambda.0"(ptr %t59)
  %t61 = add nsw i32 %t58, %t60
  %t62 = load ptr, ptr @"?held_too@@3AEBV<lambda_1>@0?A0x74C3D617@@EB", align 8
  %t63 = call i32 @"lambda.1"(ptr %t62)
  %t64 = add nsw i32 %t61, %t63
  ret i32 %t64
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?r@?$S@H@@2AEAHEA" = comdat any

@"?r@?$S@H@@2AEAHEA" = linkonce_odr dso_local constant ptr @"?x@@3HA", comdat, align 8

$"?a@?$S@D@@2AEAY01$$CBHEA" = comdat any

@"?a@?$S@D@@2AEAY01$$CBHEA" = linkonce_odr dso_local constant ptr @"?y@@3PAHA", comdat, align 8

$"?i@?$S@D@@2AEAHEA" = comdat any

@"?i@?$S@D@@2AEAHEA" = linkonce_odr dso_local constant ptr @"?x@@3HA", comdat, align 8

$"??$v@H@@3AEAHEA" = comdat any

@"??$v@H@@3AEAHEA" = linkonce_odr dso_local constant ptr @"?x@@3HA", comdat, align 8

$"?r@?$S@J@@2AEAHEA" = comdat any

@"?r@?$S@J@@2AEAHEA" = linkonce_odr dso_local constant ptr @"?x@@3HA", comdat, align 8

$"?i@?$S@J@@2AEAHEA" = comdat any

@"?i@?$S@J@@2AEAHEA" = linkonce_odr dso_local constant ptr @"?x@@3HA", comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

