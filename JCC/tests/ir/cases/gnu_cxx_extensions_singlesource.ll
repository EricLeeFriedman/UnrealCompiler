target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?count@Counted@@2HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Counted@@QEAA@XZ"(ptr @"?late@@3UCounted@@A")
  ret void
}

@"?late@@3UCounted@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Counted@@QEAA@XZ"(ptr @"?early@@3UCounted@@A")
  ret void
}

@"?early@@3UCounted@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?global@@3HA" = dso_local global i32 1, align 4

define dso_local void @"?pick@@YA?AUA@@H@Z"(ptr sret([4 x i8]) align 4 %ret, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0A@@QEAA@H@Z"(ptr %ret, i32 1)
  br label %L3
L2:
  %t3 = call ptr @"??0A@@QEAA@H@Z"(ptr %ret, i32 0)
  br label %L3
L3:
  ret void
}

define dso_local i64 @"?same@@YAU?$_Complex@H@__clang@@U12@@Z"(i64 %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v31 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v31, align 4
  %t0 = load { i32, i32 }, ptr %v31, align 4
  store { i32, i32 } %t0, ptr %m0, align 4
  %t1 = load i64, ptr %m0, align 4
  ret i64 %t1
}

define dso_local ptr @"?chosen@@YAAEAHXZ"() {
L0:
  ret ptr @"?global@@3HA"
}

define dso_local void @"?bump@@YAXAEAH@Z"(ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  ret void
}

define dso_local i32 @"?sum_to@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v37 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = call ptr @llvm.stacksave.p0()
  store ptr %t2, ptr %m0, align 8
  %v39 = alloca i32, i64 %t1, align 16
  store i32 0, ptr %v40, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v40, align 4
  %t4 = load i32, ptr %v37, align 4
  %t5 = icmp slt i32 %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load i32, ptr %v40, align 4
  %t7 = load i32, ptr %v40, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v39, i64 %t9
  store i32 %t6, ptr %t10, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v40, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v40, align 4
  br label %L1
L4:
  store i32 0, ptr %v41, align 4
  store i32 0, ptr %v42, align 4
  br label %L5
L5:
  %t13 = load i32, ptr %v42, align 4
  %t14 = load i32, ptr %v37, align 4
  %t15 = icmp slt i32 %t13, %t14
  br i1 %t15, label %L6, label %L8
L6:
  %t16 = load i32, ptr %v42, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %v39, i64 %t18
  %t20 = load i32, ptr %t19, align 4
  %t21 = load i32, ptr %v41, align 4
  %t22 = add nsw i32 %t21, %t20
  store i32 %t22, ptr %v41, align 4
  br label %L7
L7:
  %t23 = load i32, ptr %v42, align 4
  %t24 = add nsw i32 %t23, 1
  store i32 %t24, ptr %v42, align 4
  br label %L5
L8:
  %t25 = load i32, ptr %v41, align 4
  %t26 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t26)
  ret i32 %t25
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %v44 = alloca i32, align 4
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca [4 x i8], align 4
  %v47 = alloca [4 x i8], align 4
  %v48 = alloca { i32, i32 }, align 4
  %v49 = alloca i32, align 4
  %t0 = load i32, ptr @"?early@@3UCounted@@A", align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr @"?late@@3UCounted@@A", align 4
  %t3 = icmp eq i32 %t2, 1
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  %t5 = zext i1 %t4 to i32
  store i32 %t5, ptr %v44, align 4
  %t6 = call ptr @"??0A@@QEAA@H@Z"(ptr %v46, i32 1)
  %t7 = call ptr @"??0A@@QEAA@H@Z"(ptr %v47, i32 2)
  %t8 = call ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %v45, ptr %v46)
  call void @"??1A@@QEAA@XZ"(ptr %v47)
  call void @"??1A@@QEAA@XZ"(ptr %v46)
  %t9 = load i32, ptr %v45, align 4
  %t10 = icmp eq i32 %t9, 1
  br i1 %t10, label %L3, label %L4
L3:
  call void @"?pick@@YA?AUA@@H@Z"(ptr sret([4 x i8]) align 4 %m0, i32 1)
  store i8 1, ptr %m1, align 1
  %t11 = load i32, ptr %m0, align 4
  %t12 = icmp eq i32 %t11, 1
  br label %L4
L4:
  %t13 = phi i1 [ false, %L2 ], [ %t12, %L3 ]
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 2
  %t16 = load i32, ptr %v44, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v44, align 4
  %t18 = load i8, ptr %m1, align 1
  %t19 = icmp ne i8 %t18, 0
  br i1 %t19, label %L5, label %L6
L5:
  call void @"??1A@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L6
L6:
  %t20 = insertvalue { i32, i32 } poison, i32 0, 0
  %t21 = insertvalue { i32, i32 } %t20, i32 2, 1
  %t22 = extractvalue { i32, i32 } %t21, 0
  %t23 = extractvalue { i32, i32 } %t21, 1
  %t24 = add nsw i32 1, %t22
  %t25 = insertvalue { i32, i32 } poison, i32 %t24, 0
  %t26 = insertvalue { i32, i32 } %t25, i32 %t23, 1
  store { i32, i32 } %t26, ptr %v48, align 4
  %t27 = load { i32, i32 }, ptr %v48, align 4
  store { i32, i32 } %t27, ptr %m2, align 4
  %t28 = load i64, ptr %m2, align 4
  %t29 = call i64 @"?same@@YAU?$_Complex@H@__clang@@U12@@Z"(i64 %t28)
  store i64 %t29, ptr %m3, align 4
  %t30 = getelementptr inbounds { i32, i32 }, ptr %m3, i32 0, i32 0
  %t31 = load i32, ptr %t30, align 4
  %t32 = icmp eq i32 %t31, 1
  br i1 %t32, label %L7, label %L8
L7:
  %t33 = load { i32, i32 }, ptr %v48, align 4
  store { i32, i32 } %t33, ptr %m4, align 4
  %t34 = load i64, ptr %m4, align 4
  %t35 = call i64 @"?same@@YAU?$_Complex@H@__clang@@U12@@Z"(i64 %t34)
  store i64 %t35, ptr %m5, align 4
  %t36 = getelementptr inbounds { i32, i32 }, ptr %m5, i32 0, i32 1
  %t37 = load i32, ptr %t36, align 4
  %t38 = icmp eq i32 %t37, 2
  br label %L8
L8:
  %t39 = phi i1 [ false, %L6 ], [ %t38, %L7 ]
  %t40 = zext i1 %t39 to i32
  %t41 = mul nsw i32 %t40, 4
  %t42 = load i32, ptr %v44, align 4
  %t43 = add nsw i32 %t42, %t41
  store i32 %t43, ptr %v44, align 4
  store i32 10, ptr %v49, align 4
  %t44 = call ptr @"?chosen@@YAAEAHXZ"()
  %t45 = load i32, ptr %t44, align 4
  %t46 = icmp ne i32 %t45, 0
  br i1 %t46, label %L10, label %L9
L9:
  br label %L10
L10:
  %t47 = phi ptr [ %t44, %L8 ], [ %v49, %L9 ]
  call void @"?bump@@YAXAEAH@Z"(ptr %t47)
  %t48 = load i32, ptr @"?global@@3HA", align 4
  %t49 = icmp eq i32 %t48, 2
  %t50 = zext i1 %t49 to i32
  %t51 = mul nsw i32 %t50, 8
  %t52 = load i32, ptr %v44, align 4
  %t53 = add nsw i32 %t52, %t51
  store i32 %t53, ptr %v44, align 4
  %t54 = call i32 @"?sum_to@@YAHH@Z"(i32 5)
  %t55 = icmp eq i32 %t54, 10
  %t56 = zext i1 %t55 to i32
  %t57 = mul nsw i32 %t56, 16
  %t58 = load i32, ptr %v44, align 4
  %t59 = add nsw i32 %t58, %t57
  store i32 %t59, ptr %v44, align 4
  %t60 = load i32, ptr %v44, align 4
  call void @"??1A@@QEAA@XZ"(ptr %v45)
  ret i32 %t60
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?count@Counted@@2HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?count@Counted@@2HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0A@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0A@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1A@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

define internal void @"global.init.ordered.1000"() {
L0:
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }, { i32, ptr, ptr } { i32 1000, ptr @"global.init.ordered.1000", ptr null }]

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)

