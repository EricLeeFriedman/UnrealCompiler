target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?value0@@3HB" = dso_local constant i32 122, align 4

@"?value1@@3HB" = dso_local constant i32 1233, align 4

@"?value2@@3HB" = dso_local constant i32 122, align 4

@"?value3@@3HB" = dso_local constant i32 1272, align 4

@"?value4@@3HB" = dso_local constant i32 1233, align 4

@"?value5@@3HB" = dso_local constant i32 1222, align 4

@"?value6@@3HB" = dso_local constant i32 1233, align 4

@"?value7@@3HB" = dso_local constant i32 11, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?left_of_or@@YAHXZ"()
  store i32 %t0, ptr @"?value8@@3HB", align 4
  ret void
}

@"?value8@@3HB" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?left_of_and@@YAHXZ"()
  store i32 %t0, ptr @"?value9@@3HB", align 4
  ret void
}

@"?value9@@3HB" = dso_local global [4 x i8] zeroinitializer, align 4

@"?value10@@3HB" = dso_local constant i32 434, align 4

define dso_local i32 @"?runs_braces_then_one@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %v59 = alloca i32, align 4
  %v60 = alloca [4 x i8], align 4
  store i32 0, ptr %v59, align 4
  %t0 = call i32 @"?inc@@YAHAEAH@Z"(ptr %v59)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t1 = call i32 @"?inc@@YAHAEAH@Z"(ptr %v59)
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = call i32 @"?inc@@YAHAEAH@Z"(ptr %v59)
  store i32 %t3, ptr %t2, align 4
  %t4 = load i64, ptr %m0, align 4
  %t5 = call ptr @"??0Sum@@QEAA@UPair@@H@Z"(ptr %v60, i64 %t4, i32 %t0)
  %t6 = load i32, ptr %v60, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v59, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v94 = alloca i32, align 4
  %t0 = call i32 @"?runs_braces_then_one@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 2313
  %t2 = zext i1 %t1 to i32
  store i32 %t2, ptr %v94, align 4
  %t3 = load i32, ptr %v94, align 4
  %t4 = mul nsw i32 %t3, 2
  %t5 = load i32, ptr @"?value0@@3HB", align 4
  %t6 = icmp ne i32 %t5, 122
  %t7 = zext i1 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  store i32 %t8, ptr %v94, align 4
  %t9 = load i32, ptr %v94, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = load i32, ptr @"?value1@@3HB", align 4
  %t12 = icmp ne i32 %t11, 1233
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v94, align 4
  %t15 = load i32, ptr %v94, align 4
  %t16 = mul nsw i32 %t15, 2
  %t17 = load i32, ptr @"?value2@@3HB", align 4
  %t18 = icmp ne i32 %t17, 122
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t16, %t19
  store i32 %t20, ptr %v94, align 4
  %t21 = load i32, ptr %v94, align 4
  %t22 = mul nsw i32 %t21, 2
  %t23 = load i32, ptr @"?value3@@3HB", align 4
  %t24 = icmp ne i32 %t23, 1272
  %t25 = zext i1 %t24 to i32
  %t26 = add nsw i32 %t22, %t25
  store i32 %t26, ptr %v94, align 4
  %t27 = load i32, ptr %v94, align 4
  %t28 = mul nsw i32 %t27, 2
  %t29 = load i32, ptr @"?value4@@3HB", align 4
  %t30 = icmp ne i32 %t29, 1233
  %t31 = zext i1 %t30 to i32
  %t32 = add nsw i32 %t28, %t31
  store i32 %t32, ptr %v94, align 4
  %t33 = load i32, ptr %v94, align 4
  %t34 = mul nsw i32 %t33, 2
  %t35 = load i32, ptr @"?value5@@3HB", align 4
  %t36 = icmp ne i32 %t35, 1222
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t34, %t37
  store i32 %t38, ptr %v94, align 4
  %t39 = load i32, ptr %v94, align 4
  %t40 = mul nsw i32 %t39, 2
  %t41 = load i32, ptr @"?value6@@3HB", align 4
  %t42 = icmp ne i32 %t41, 1233
  %t43 = zext i1 %t42 to i32
  %t44 = add nsw i32 %t40, %t43
  store i32 %t44, ptr %v94, align 4
  %t45 = load i32, ptr %v94, align 4
  %t46 = mul nsw i32 %t45, 2
  %t47 = load i32, ptr @"?value7@@3HB", align 4
  %t48 = icmp ne i32 %t47, 11
  %t49 = zext i1 %t48 to i32
  %t50 = add nsw i32 %t46, %t49
  store i32 %t50, ptr %v94, align 4
  %t51 = load i32, ptr %v94, align 4
  %t52 = mul nsw i32 %t51, 2
  %t53 = load i32, ptr @"?value8@@3HB", align 4
  %t54 = icmp ne i32 %t53, 11
  %t55 = zext i1 %t54 to i32
  %t56 = add nsw i32 %t52, %t55
  store i32 %t56, ptr %v94, align 4
  %t57 = load i32, ptr %v94, align 4
  %t58 = mul nsw i32 %t57, 2
  %t59 = load i32, ptr @"?value9@@3HB", align 4
  %t60 = icmp ne i32 %t59, 10
  %t61 = zext i1 %t60 to i32
  %t62 = add nsw i32 %t58, %t61
  store i32 %t62, ptr %v94, align 4
  %t63 = load i32, ptr %v94, align 4
  %t64 = mul nsw i32 %t63, 2
  %t65 = load i32, ptr @"?value10@@3HB", align 4
  %t66 = icmp ne i32 %t65, 434
  %t67 = zext i1 %t66 to i32
  %t68 = add nsw i32 %t64, %t67
  store i32 %t68, ptr %v94, align 4
  %t69 = load i32, ptr %v94, align 4
  ret i32 %t69
}

define linkonce_odr dso_local i32 @"?left_of_or@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v74 = alloca i32, align 4
  %v75 = alloca i8, align 1
  store i32 0, ptr %v74, align 4
  %t0 = call ptr @"??0Held@@QEAA@AEAH@Z"(ptr %m1, ptr %v74)
  call void @"??BHeld@@QEBA?AUNum@@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = icmp sgt i32 %t1, 5
  br i1 %t2, label %L2, label %L1
L1:
  br label %L2
L2:
  %t3 = phi i1 [ true, %L0 ], [ true, %L1 ]
  %t4 = zext i1 %t3 to i8
  store i8 %t4, ptr %v75, align 1
  %t5 = load i32, ptr %v74, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i8, ptr %v75, align 1
  %t8 = trunc i8 %t7 to i1
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

$"?left_of_or@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?left_of_and@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v77 = alloca i32, align 4
  %v78 = alloca i8, align 1
  store i32 0, ptr %v77, align 4
  %t0 = call ptr @"??0Held@@QEAA@AEAH@Z"(ptr %m1, ptr %v77)
  call void @"??BHeld@@QEBA?AUNum@@XZ"(ptr %m1, ptr sret([4 x i8]) align 4 %m0)
  %t1 = load i32, ptr %m0, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  br label %L2
L2:
  %t3 = phi i1 [ false, %L0 ], [ false, %L1 ]
  %t4 = zext i1 %t3 to i8
  store i8 %t4, ptr %v78, align 1
  %t5 = load i32, ptr %v77, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = load i8, ptr %v78, align 1
  %t8 = trunc i8 %t7 to i1
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

$"?left_of_and@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?inc@@YAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr %t0, align 4
  ret i32 %t3
}

$"?inc@@YAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Sum@@QEAA@UPair@@H@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca [8 x i8], align 4
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = getelementptr inbounds i8, ptr %v22, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = add nsw i32 %t3, %t6
  %t8 = load i32, ptr %v23, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %t1, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Sum@@QEAA@UPair@@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Held@@QEAA@AEAH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t2, align 4
  %t5 = load i32, ptr %t2, align 4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Held@@QEAA@AEAH@Z" = comdat any

define linkonce_odr dso_local void @"??BHeld@@QEBA?AUNum@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %ret, align 4
  ret void
}

$"??BHeld@@QEBA?AUNum@@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

