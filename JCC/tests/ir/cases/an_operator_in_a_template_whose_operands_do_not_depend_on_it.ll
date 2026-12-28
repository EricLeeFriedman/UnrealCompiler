target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gb@@3UB@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?gc@@3UC@@A" = dso_local global [1 x i8] zeroinitializer, align 1

@"?gd@@3UD@@A" = dso_local global [4 x i8] c"\00\00\00\00", align 4

define dso_local i32 @"??H@YAHAEBUA@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v16 = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %a0, ptr %v16, align 8
  store i32 %a1, ptr %v17, align 4
  ret i32 1
}

define dso_local i32 @"??G@YAHAEBUA@@J@Z"(ptr %a0, i32 %a1) {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %a0, ptr %v19, align 8
  store i32 %a1, ptr %v20, align 4
  ret i32 2
}

define dso_local i32 @"??7@YAHAEBUA@@@Z"(ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  ret i32 3
}

define dso_local i32 @"??6@YAHAEBUA@@PEBD@Z"(ptr %a0, ptr %a1) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  ret i32 4
}

define dso_local i32 @"??H@YAHAEBUB@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v67 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  store ptr %a0, ptr %v67, align 8
  store i32 %a1, ptr %v68, align 4
  ret i32 11
}

define dso_local i32 @"??G@YAHAEBUB@@J@Z"(ptr %a0, i32 %a1) {
L0:
  %v70 = alloca ptr, align 8
  %v71 = alloca i32, align 4
  store ptr %a0, ptr %v70, align 8
  store i32 %a1, ptr %v71, align 4
  ret i32 12
}

define dso_local i32 @"??7@YAHAEBUB@@@Z"(ptr %a0) {
L0:
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  ret i32 13
}

define dso_local i32 @"??6@YAH$$QEAUA@@PEBD@Z"(ptr %a0, ptr %a1) {
L0:
  %v75 = alloca ptr, align 8
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v75, align 8
  store ptr %a1, ptr %v76, align 8
  ret i32 14
}

define dso_local i32 @"??L@YAHAEBUB@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v78 = alloca ptr, align 8
  %v79 = alloca i32, align 4
  store ptr %a0, ptr %v78, align 8
  store i32 %a1, ptr %v79, align 4
  ret i32 16
}

define dso_local i32 @"??H@YAHAEBUC@@H@Z"(ptr %a0, i32 %a1) {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca i32, align 4
  store ptr %a0, ptr %v81, align 8
  store i32 %a1, ptr %v82, align 4
  ret i32 17
}

define dso_local i32 @"??8@YAHAEBUB@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  store ptr %a0, ptr %v84, align 8
  store ptr %a1, ptr %v85, align 8
  ret i32 18
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$h1@H@@YAHH@Z"(i32 0)
  %t1 = icmp ne i32 %t0, 1
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i32 @"??$h2@H@@YAHH@Z"(i32 0)
  %t3 = icmp ne i32 %t2, 2
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  br i1 %t4, label %L4, label %L3
L3:
  %t5 = call i32 @"??$h3@H@@YAHH@Z"(i32 0)
  %t6 = icmp ne i32 %t5, 3
  br label %L4
L4:
  %t7 = phi i1 [ true, %L2 ], [ %t6, %L3 ]
  br i1 %t7, label %L6, label %L5
L5:
  %t8 = call i32 @"??$h4@H@@YAHH@Z"(i32 0)
  %t9 = icmp ne i32 %t8, 4
  br label %L6
L6:
  %t10 = phi i1 [ true, %L4 ], [ %t9, %L5 ]
  br i1 %t10, label %L7, label %L8
L7:
  ret i32 1
L8:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"?gb@@3UB@@A", i64 4, i1 false)
  %t11 = load i32, ptr %m0, align 4
  %t12 = call i32 @"??$h5@UB@@@@YAHUB@@@Z"(i32 %t11)
  %t13 = mul nsw i32 %t12, 100
  %t14 = call i32 @"??$h7@H@@YAHH@Z"(i32 0)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"??$h9@H@@YAHH@Z"(i32 0)
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"??$h1@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = call i32 @"??H@YAHAEBUA@@H@Z"(ptr @"?gb@@3UB@@A", i32 1)
  ret i32 %t0
}

$"??$h1@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h2@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  %t0 = call i32 @"??G@YAHAEBUA@@J@Z"(ptr %m0, i32 1)
  ret i32 %t0
}

$"??$h2@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h3@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = call i32 @"??7@YAHAEBUA@@@Z"(ptr @"?gb@@3UB@@A")
  ret i32 %t0
}

$"??$h3@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h4@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  store i32 %a0, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t0 = call i32 @"??6@YAHAEBUA@@PEBD@Z"(ptr %m0, ptr @.str.0)
  ret i32 %t0
}

$"??$h4@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h5@UB@@@@YAHUB@@@Z"(i32 %a0) comdat {
L0:
  %v49 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = call i32 @"??H@YAHAEBUB@@H@Z"(ptr %v49, i32 1)
  ret i32 %t0
}

$"??$h5@UB@@@@YAHUB@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h7@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v53 = alloca i32, align 4
  store i32 %a0, ptr %v53, align 4
  %t0 = call i32 @"??H@YAHAEBUC@@H@Z"(ptr @"?gc@@3UC@@A", i32 1)
  ret i32 %t0
}

$"??$h7@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h9@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v63 = alloca i32, align 4
  %v66 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v63, align 4
  store i32 0, ptr %v66, align 4
  %t0 = call ptr @"??YD@@QEAAAEAU0@AEBUA@@@Z"(ptr %v66, ptr @"?gb@@3UB@@A")
  %t1 = load i32, ptr %v66, align 4
  ret i32 %t1
}

$"??$h9@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??YD@@QEAAAEAU0@AEBUA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??YD@@QEAAAEAU0@AEBUA@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

