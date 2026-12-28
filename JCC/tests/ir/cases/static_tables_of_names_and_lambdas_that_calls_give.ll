target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"??$early@H@@YAHXZ"()
  store i32 %t0, ptr @"?first@@3HB", align 4
  ret void
}

@"?first@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"??$early@F@@YAHXZ"()
  store i32 %t0, ptr @"?second@@3HB", align 4
  ret void
}

@"?second@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @"??$early@_J@@YAHXZ"()
  store i32 %t0, ptr @"?third@@3HB", align 4
  ret void
}

@"?third@@3HB" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v86 = alloca ptr, align 8
  store ptr %a0, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  store i32 5, ptr %t0, align 4
  ret void
}

@"?here@@3UPair@@A" = dso_local global <{ ptr, ptr }> <{ ptr @.str.0, ptr @"lambda.0.invoke" }>, align 8

define internal void @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  store i64 8, ptr %t0, align 8
  ret void
}

@"?alone@@3P6AXPEAX@ZEA" = dso_local global <{ ptr }> <{ ptr @"lambda.1.invoke" }>, align 8

define internal void @"lambda.2"(ptr %closure, ptr %a0) {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  store i32 9, ptr %t0, align 4
  ret void
}

@"?also@@3P6AXPEAX@ZEA" = dso_local global <{ ptr }> <{ ptr @"lambda.2.invoke" }>, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = call ptr @"?third@Plain@@SAPEBDXZ"()
  store ptr %t0, ptr @"?inside@@3PEBDEB", align 8
  ret void
}

@"?inside@@3PEBDEB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v95 = alloca i32, align 4
  %v96 = alloca i32, align 4
  %v97 = alloca i64, align 8
  store i32 0, ptr %v95, align 4
  %t0 = load i32, ptr @"?first@@3HB", align 4
  %t1 = sext i8 105 to i32
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 4000, %t2
  %t4 = add nsw i32 %t3, 3
  %t5 = icmp ne i32 %t0, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load i32, ptr %v95, align 4
  %t7 = or i32 %t6, 1
  store i32 %t7, ptr %v95, align 4
  br label %L2
L2:
  %t8 = load i32, ptr @"?second@@3HB", align 4
  %t9 = sext i8 97 to i32
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 2000, %t10
  %t12 = add nsw i32 %t11, 1
  %t13 = icmp ne i32 %t8, %t12
  br i1 %t13, label %L3, label %L4
L3:
  %t14 = load i32, ptr %v95, align 4
  %t15 = or i32 %t14, 2
  store i32 %t15, ptr %v95, align 4
  br label %L4
L4:
  %t16 = load i32, ptr @"?third@@3HB", align 4
  %t17 = sext i8 97 to i32
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 8000, %t18
  %t20 = add nsw i32 %t19, 3
  %t21 = icmp ne i32 %t16, %t20
  br i1 %t21, label %L5, label %L6
L5:
  %t22 = load i32, ptr %v95, align 4
  %t23 = or i32 %t22, 4
  store i32 %t23, ptr %v95, align 4
  br label %L6
L6:
  store i32 0, ptr %v96, align 4
  %t24 = getelementptr inbounds i8, ptr @"?here@@3UPair@@A", i64 8
  %t25 = load ptr, ptr %t24, align 8
  call void %t25(ptr %v96)
  %t26 = load i32, ptr %v96, align 4
  %t27 = icmp ne i32 %t26, 5
  br i1 %t27, label %L8, label %L7
L7:
  %t28 = load ptr, ptr @"?here@@3UPair@@A", align 8
  %t29 = sext i32 1 to i64
  %t30 = getelementptr inbounds i8, ptr %t28, i64 %t29
  %t31 = load i8, ptr %t30, align 1
  %t32 = sext i8 %t31 to i32
  %t33 = sext i8 101 to i32
  %t34 = icmp ne i32 %t32, %t33
  br label %L8
L8:
  %t35 = phi i1 [ true, %L6 ], [ %t34, %L7 ]
  br i1 %t35, label %L9, label %L10
L9:
  %t36 = load i32, ptr %v95, align 4
  %t37 = or i32 %t36, 8
  store i32 %t37, ptr %v95, align 4
  br label %L10
L10:
  %t38 = load ptr, ptr @"?also@@3P6AXPEAX@ZEA", align 8
  call void %t38(ptr %v96)
  %t39 = load i32, ptr %v96, align 4
  %t40 = icmp ne i32 %t39, 9
  br i1 %t40, label %L11, label %L12
L11:
  %t41 = load i32, ptr %v95, align 4
  %t42 = or i32 %t41, 16
  store i32 %t42, ptr %v95, align 4
  br label %L12
L12:
  %t43 = sext i32 0 to i64
  store i64 %t43, ptr %v97, align 8
  %t44 = load ptr, ptr @"?alone@@3P6AXPEAX@ZEA", align 8
  call void %t44(ptr %v97)
  %t45 = load i64, ptr %v97, align 8
  %t46 = sext i32 8 to i64
  %t47 = icmp ne i64 %t45, %t46
  br i1 %t47, label %L13, label %L14
L13:
  %t48 = load i32, ptr %v95, align 4
  %t49 = or i32 %t48, 32
  store i32 %t49, ptr %v95, align 4
  br label %L14
L14:
  %t50 = getelementptr inbounds i8, ptr @"?table@?$Of@F@@2UMade@@A", i64 16
  %t51 = load ptr, ptr %t50, align 8
  %t52 = icmp ne ptr %t51, null
  br i1 %t52, label %L16, label %L15
L15:
  %t53 = load ptr, ptr @"?inside@@3PEBDEB", align 8
  %t54 = sext i32 0 to i64
  %t55 = getelementptr inbounds i8, ptr %t53, i64 %t54
  %t56 = load i8, ptr %t55, align 1
  %t57 = sext i8 %t56 to i32
  %t58 = sext i8 99 to i32
  %t59 = icmp ne i32 %t57, %t58
  br label %L16
L16:
  %t60 = phi i1 [ true, %L14 ], [ %t59, %L15 ]
  br i1 %t60, label %L18, label %L17
L17:
  %t61 = load ptr, ptr @"?inside@@3PEBDEB", align 8
  %t62 = call ptr @"?data@?$Array@D$04@@QEBAPEBDXZ"(ptr @"?name@Plain@@2U?$Array@D$04@@B")
  %t63 = sext i32 2 to i64
  %t64 = getelementptr inbounds i8, ptr %t62, i64 %t63
  %t65 = icmp ne ptr %t61, %t64
  br label %L18
L18:
  %t66 = phi i1 [ true, %L16 ], [ %t65, %L17 ]
  br i1 %t66, label %L19, label %L20
L19:
  %t67 = load i32, ptr %v95, align 4
  %t68 = or i32 %t67, 64
  store i32 %t68, ptr %v95, align 4
  br label %L20
L20:
  %t69 = getelementptr inbounds i8, ptr @"?table@?$Of@H@@2UMade@@A", i64 8
  %t70 = load ptr, ptr %t69, align 8
  %t71 = call ptr @"?data@?$Array@D$03@@QEBAPEBDXZ"(ptr @"?name@?$Known@H@@2U?$Array@D$03@@B")
  %t72 = icmp ne ptr %t70, %t71
  br i1 %t72, label %L21, label %L22
L21:
  %t73 = load i32, ptr %v95, align 4
  %t74 = or i32 %t73, 128
  store i32 %t74, ptr %v95, align 4
  br label %L22
L22:
  %t75 = load i32, ptr %v95, align 4
  ret i32 %t75
}

define linkonce_odr dso_local i32 @"??$early@H@@YAHXZ"() comdat {
L0:
  %v74 = alloca ptr, align 8
  store ptr @"?table@?$Of@H@@2UMade@@A", ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v74, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load ptr, ptr %v74, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = sext i32 0 to i64
  %t11 = getelementptr inbounds i8, ptr %t9, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t12 to i32
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t6, %t14
  %t16 = load ptr, ptr %v74, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t20 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t21 = add nsw i32 %t15, %t20
  %t22 = load ptr, ptr %v74, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 24
  %t24 = load ptr, ptr %t23, align 8
  %t25 = icmp ne ptr %t24, null
  br i1 %t25, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t26 = phi i32 [ 1, %L7 ], [ 0, %L8 ]
  %t27 = add nsw i32 %t21, %t26
  br label %L3
L2:
  %t28 = sub nsw i32 0, 1
  br label %L3
L3:
  %t29 = phi i32 [ %t27, %L9 ], [ %t28, %L2 ]
  ret i32 %t29
}

$"??$early@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$early@F@@YAHXZ"() comdat {
L0:
  %v74 = alloca ptr, align 8
  store ptr @"?table@?$Of@F@@2UMade@@A", ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v74, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load ptr, ptr %v74, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = sext i32 0 to i64
  %t11 = getelementptr inbounds i8, ptr %t9, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t12 to i32
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t6, %t14
  %t16 = load ptr, ptr %v74, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t20 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t21 = add nsw i32 %t15, %t20
  %t22 = load ptr, ptr %v74, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 24
  %t24 = load ptr, ptr %t23, align 8
  %t25 = icmp ne ptr %t24, null
  br i1 %t25, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t26 = phi i32 [ 1, %L7 ], [ 0, %L8 ]
  %t27 = add nsw i32 %t21, %t26
  br label %L3
L2:
  %t28 = sub nsw i32 0, 1
  br label %L3
L3:
  %t29 = phi i32 [ %t27, %L9 ], [ %t28, %L2 ]
  ret i32 %t29
}

$"??$early@F@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$early@_J@@YAHXZ"() comdat {
L0:
  %v74 = alloca ptr, align 8
  store ptr @"?table@?$Of@_J@@2UMade@@A", ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v74, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 1000
  %t7 = load ptr, ptr %v74, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = sext i32 0 to i64
  %t11 = getelementptr inbounds i8, ptr %t9, i64 %t10
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t12 to i32
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t6, %t14
  %t16 = load ptr, ptr %v74, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 16
  %t18 = load ptr, ptr %t17, align 8
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t20 = phi i32 [ 2, %L4 ], [ 0, %L5 ]
  %t21 = add nsw i32 %t15, %t20
  %t22 = load ptr, ptr %v74, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 24
  %t24 = load ptr, ptr %t23, align 8
  %t25 = icmp ne ptr %t24, null
  br i1 %t25, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t26 = phi i32 [ 1, %L7 ], [ 0, %L8 ]
  %t27 = add nsw i32 %t21, %t26
  br label %L3
L2:
  %t28 = sub nsw i32 0, 1
  br label %L3
L3:
  %t29 = phi i32 [ %t27, %L9 ], [ %t28, %L2 ]
  ret i32 %t29
}

$"??$early@_J@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"?third@Plain@@SAPEBDXZ"() comdat {
L0:
  %t0 = sext i32 2 to i64
  %t1 = call ptr @"?at@?$Array@D$04@@QEBAAEBD_K@Z"(ptr @"?name@Plain@@2U?$Array@D$04@@B", i64 %t0)
  ret ptr %t1
}

$"?third@Plain@@SAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?data@?$Array@D$04@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?data@?$Array@D$04@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?data@?$Array@D$03@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?data@?$Array@D$03@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?at@?$Array@D$04@@QEBAAEBD_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i64, ptr %v19, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

$"?at@?$Array@D$04@@QEBAAEBD_K@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [5 x i8] c"here\00", align 1

@.str.1 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"int\00", align 1

define internal void @"lambda.0.invoke"(ptr %a0) {
L0:
  call void @"lambda.0"(ptr null, ptr %a0)
  ret void
}

define internal void @"lambda.1.invoke"(ptr %a0) {
L0:
  call void @"lambda.1"(ptr null, ptr %a0)
  ret void
}

define internal void @"lambda.2.invoke"(ptr %a0) {
L0:
  call void @"lambda.2"(ptr null, ptr %a0)
  ret void
}

$"?name@?$For@F@@2U?$Array@D$02@@B" = comdat any

@"?name@?$For@F@@2U?$Array@D$02@@B" = linkonce_odr dso_local constant [3 x i8] c"ab\00", comdat, align 1

$"?table@?$Of@F@@2UMade@@A" = comdat any

@"?table@?$Of@F@@2UMade@@A" = linkonce_odr dso_local global <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\02\00\00\00\00\00\00\00", ptr @"?name@?$For@F@@2U?$Array@D$02@@B", [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"lambda.2.invoke" }>, comdat, align 8

$"?name@Plain@@2U?$Array@D$04@@B" = comdat any

@"?name@Plain@@2U?$Array@D$04@@B" = linkonce_odr dso_local constant [5 x i8] c"abcd\00", comdat, align 1

$"?name@?$Known@H@@2U?$Array@D$03@@B" = comdat any

@"?name@?$Known@H@@2U?$Array@D$03@@B" = linkonce_odr dso_local constant [4 x i8] c"int\00", comdat, align 1

define internal void @"lambda.3.invoke"(ptr %a0) {
L0:
  call void @"lambda.3"(ptr null, ptr %a0)
  ret void
}

define internal void @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = trunc i64 4 to i32
  %t1 = load ptr, ptr %v63, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?table@?$Of@H@@2UMade@@A" = comdat any

@"?table@?$Of@H@@2UMade@@A" = linkonce_odr dso_local global <{ [8 x i8], ptr, ptr, ptr }> <{ [8 x i8] c"\04\00\00\00\01\00\00\00", ptr @"?name@?$Known@H@@2U?$Array@D$03@@B", ptr @"lambda.3.invoke", ptr @"lambda.2.invoke" }>, comdat, align 8

$"?name@?$For@_J@@2U?$Array@D$08@@B" = comdat any

@"?name@?$For@_J@@2U?$Array@D$08@@B" = linkonce_odr dso_local constant [9 x i8] c"abcdefgh\00", comdat, align 1

$"?table@?$Of@_J@@2UMade@@A" = comdat any

@"?table@?$Of@_J@@2UMade@@A" = linkonce_odr dso_local global <{ [8 x i8], ptr, ptr, ptr }> <{ [8 x i8] c"\08\00\00\00\00\00\00\00", ptr @"?name@?$For@_J@@2U?$Array@D$08@@B", ptr @"lambda.1.invoke", ptr @"lambda.2.invoke" }>, comdat, align 8

