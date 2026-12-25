target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?letters@@3QBDB" = internal constant [2 x i8] c"x\00", align 1

define internal void @"global.init.0"() {
L0:
  %t0 = icmp ne ptr @"?letters@@3QBDB", null
  %t1 = call i32 @"?to_bool@@YAH_N@Z"(i1 zeroext %t0)
  %t2 = call i32 (...) @"?variadic@@YAHZZ"(ptr @"?letters@@3QBDB")
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 (...) @"?by_constructor@@YAHZZ"(ptr @"?letters@@3QBDB")
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr @"?from_array@@3HA", align 4
  ret void
}

@"?from_array@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?to_bool@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  ret i32 1
}

define dso_local i32 @"?to_bool@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v29 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v29, align 1
  ret i32 2
}

define dso_local i32 @"?wide@@YAHPEA_W@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  ret i32 1
}

define dso_local i32 @"?wide@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v33 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v33, align 1
  ret i32 2
}

define dso_local i32 @"?variadic@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  ret i32 1
}

define dso_local i32 @"?variadic@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?to_class@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  ret i32 1
}

define dso_local i32 @"?to_class@@YAHUConst@@@Z"(i8 %a0) {
L0:
  %v40 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v40, align 1
  ret i32 2
}

define dso_local i32 @"?to_void@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  ret i32 1
}

define dso_local i32 @"?to_void@@YAHPEBX@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  ret i32 2
}

define dso_local i32 @"?second@@YAHPEADH@Z"(ptr %a0, i32 %a1) {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  store ptr %a0, ptr %v46, align 8
  store i32 %a1, ptr %v47, align 4
  ret i32 1
}

define dso_local i32 @"?second@@YAH_NH@Z"(i1 zeroext %a0, i32 %a1) {
L0:
  %v49 = alloca i8, align 1
  %v50 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v49, align 1
  store i32 %a1, ptr %v50, align 4
  ret i32 2
}

define dso_local i32 @"?reference@@YAHAEBQEAD@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  ret i32 1
}

define dso_local i32 @"?reference@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v54 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v54, align 1
  ret i32 2
}

define dso_local i32 @"?by_constructor@@YAHUPlain@@@Z"(i32 %a0) {
L0:
  %v56 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v56, align 4
  ret i32 1
}

define dso_local i32 @"?by_constructor@@YAHZZ"(...) {
L0:
  ret i32 2
}

define dso_local i32 @"?of_two@@YAHUPlain@@@Z"(i32 %a0) {
L0:
  %v59 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v59, align 4
  ret i32 1
}

define dso_local i32 @"?of_two@@YAHUConst@@@Z"(i8 %a0) {
L0:
  %v61 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v61, align 1
  ret i32 2
}

define dso_local i32 @"?alone@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  ret i32 %t2
}

define dso_local i32 @"?class_alone@@YAHUPlain@@@Z"(i32 %a0) {
L0:
  %v65 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v70 = alloca i8, align 1
  %t0 = icmp ne ptr @.str.1, null
  %t1 = call i32 @"?to_bool@@YAH_N@Z"(i1 zeroext %t0)
  %t2 = icmp ne i32 %t1, 2
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = icmp ne ptr @.str.2, null
  %t4 = call i32 @"?to_bool@@YAH_N@Z"(i1 zeroext %t3)
  %t5 = icmp ne i32 %t4, 2
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L4, label %L3
L3:
  %t7 = icmp ne ptr @.str.3, null
  %t8 = call i32 @"?wide@@YAH_N@Z"(i1 zeroext %t7)
  %t9 = icmp ne i32 %t8, 2
  br label %L4
L4:
  %t10 = phi i1 [ true, %L2 ], [ %t9, %L3 ]
  br i1 %t10, label %L6, label %L5
L5:
  %t11 = call i32 (...) @"?variadic@@YAHZZ"(ptr @.str.4)
  %t12 = icmp ne i32 %t11, 2
  br label %L6
L6:
  %t13 = phi i1 [ true, %L4 ], [ %t12, %L5 ]
  br i1 %t13, label %L8, label %L7
L7:
  %t14 = call ptr @"??0Const@@QEAA@PEBD@Z"(ptr %m0, ptr @.str.5)
  %t15 = load i8, ptr %m0, align 1
  %t16 = call i32 @"?to_class@@YAHUConst@@@Z"(i8 %t15)
  %t17 = icmp ne i32 %t16, 2
  br label %L8
L8:
  %t18 = phi i1 [ true, %L6 ], [ %t17, %L7 ]
  br i1 %t18, label %L10, label %L9
L9:
  %t19 = call i32 @"?to_void@@YAHPEBX@Z"(ptr @.str.6)
  %t20 = icmp ne i32 %t19, 2
  br label %L10
L10:
  %t21 = phi i1 [ true, %L8 ], [ %t20, %L9 ]
  br i1 %t21, label %L11, label %L12
L11:
  ret i32 1
L12:
  %t22 = icmp ne ptr @.str.7, null
  %t23 = call i32 @"?second@@YAH_NH@Z"(i1 zeroext %t22, i32 1)
  %t24 = icmp ne i32 %t23, 2
  br i1 %t24, label %L14, label %L13
L13:
  %t25 = icmp ne ptr @.str.8, null
  %t26 = call i32 @"?reference@@YAH_N@Z"(i1 zeroext %t25)
  %t27 = icmp ne i32 %t26, 2
  br label %L14
L14:
  %t28 = phi i1 [ true, %L12 ], [ %t27, %L13 ]
  br i1 %t28, label %L16, label %L15
L15:
  %t29 = call i32 (...) @"?by_constructor@@YAHZZ"(ptr @.str.9)
  %t30 = icmp ne i32 %t29, 2
  br label %L16
L16:
  %t31 = phi i1 [ true, %L14 ], [ %t30, %L15 ]
  br i1 %t31, label %L18, label %L17
L17:
  %t32 = call ptr @"??0Const@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.10)
  %t33 = load i8, ptr %m1, align 1
  %t34 = call i32 @"?of_two@@YAHUConst@@@Z"(i8 %t33)
  %t35 = icmp ne i32 %t34, 2
  br label %L18
L18:
  %t36 = phi i1 [ true, %L16 ], [ %t35, %L17 ]
  br i1 %t36, label %L20, label %L19
L19:
  %t37 = icmp ne ptr @.str.11, null
  %t38 = call ptr @"??0Pair@@QEAA@_N@Z"(ptr %m2, i1 zeroext %t37)
  %t39 = load i32, ptr %m2, align 4
  %t40 = icmp ne i32 %t39, 2
  br label %L20
L20:
  %t41 = phi i1 [ true, %L18 ], [ %t40, %L19 ]
  br i1 %t41, label %L21, label %L22
L21:
  ret i32 2
L22:
  %t42 = call i32 @"?alone@@YAHPEAD@Z"(ptr @.str.12)
  %t43 = sext i8 120 to i32
  %t44 = icmp ne i32 %t42, %t43
  br i1 %t44, label %L24, label %L23
L23:
  %t45 = call ptr @"??0Plain@@QEAA@PEAD@Z"(ptr %m3, ptr @.str.13)
  %t46 = load i32, ptr %m3, align 4
  %t47 = call i32 @"?class_alone@@YAHUPlain@@@Z"(i32 %t46)
  %t48 = icmp ne i32 %t47, 1
  br label %L24
L24:
  %t49 = phi i1 [ true, %L22 ], [ %t48, %L23 ]
  br i1 %t49, label %L26, label %L25
L25:
  %t50 = load i32, ptr @"?from_array@@3HA", align 4
  %t51 = icmp ne i32 %t50, 6
  br label %L26
L26:
  %t52 = phi i1 [ true, %L24 ], [ %t51, %L25 ]
  br i1 %t52, label %L28, label %L27
L27:
  %t53 = call i32 @"?to_bool@@YAHPEAD@Z"(ptr @.str.14)
  %t54 = icmp ne i32 %t53, 1
  br label %L28
L28:
  %t55 = phi i1 [ true, %L26 ], [ %t54, %L27 ]
  br i1 %t55, label %L29, label %L30
L29:
  ret i32 3
L30:
  %t56 = load i32, ptr @"?from_array@@3HA", align 4
  %t57 = icmp eq i32 %t56, 6
  %t58 = zext i1 %t57 to i8
  store i8 %t58, ptr %v70, align 1
  %t59 = load i8, ptr %v70, align 1
  %t60 = trunc i8 %t59 to i1
  br i1 %t60, label %L31, label %L32
L31:
  br label %L33
L32:
  br label %L33
L33:
  %t61 = phi ptr [ @.str.15, %L31 ], [ @.str.16, %L32 ]
  %t62 = icmp ne ptr %t61, null
  %t63 = call i32 @"?to_bool@@YAH_N@Z"(i1 zeroext %t62)
  %t64 = icmp eq i32 %t63, 2
  br i1 %t64, label %L34, label %L35
L34:
  br label %L36
L35:
  br label %L36
L36:
  %t65 = phi i32 [ 0, %L34 ], [ 4, %L35 ]
  ret i32 %t65
}

define linkonce_odr dso_local ptr @"??0Const@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Const@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Pair@@QEAA@_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v25, align 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Pair@@QEAA@_N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@PEAD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Plain@@QEAA@PEAD@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.3 = private unnamed_addr constant [2 x i16] [i16 120, i16 0], align 2

@.str.4 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.5 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.6 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.7 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.8 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.9 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.10 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.11 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.12 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.13 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.14 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.15 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.16 = private unnamed_addr constant [2 x i8] c"y\00", align 1

