target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?r2@@YAHH@Z"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = call i32 @"??$pick@H@B@A@@YAHHH@Z"(i32 %t0, i32 3)
  ret i32 %t1
}

define dso_local i32 @"?r4@@YAHH@Z"(i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = sext i32 5 to i64
  %t1 = call i32 @"?only@C@@YAH_J@Z"(i64 %t0)
  %t2 = mul nsw i32 %t1, 10
  ret i32 %t2
}

define dso_local i32 @"?r5@@YAHXZ"() {
L0:
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca [4 x i8], align 4
  store i32 1, ptr %v46, align 4
  store i32 2, ptr %v47, align 4
  call void @"??$swap@H@C@@YAXAEAH0@Z"(ptr %v46, ptr %v47)
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 3, ptr %v48, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v49, i8 0, i64 4, i1 false)
  store i32 4, ptr %v49, align 4
  call void @"?swap@@YAXAEAUMine@@0@Z"(ptr %v48, ptr %v49)
  %t0 = load i32, ptr %v46, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v47, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr %v48, align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v49, align 4
  %t8 = mul nsw i32 %t7, 100000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?r6@@YAHXZ"() {
L0:
  %t0 = call i32 @"?size@B@A@@YAHPEBD@Z"(ptr @.str.0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?r2@@YAHH@Z"(i32 9)
  %t1 = call i32 @"?r4@@YAHH@Z"(i32 0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?r5@@YAHXZ"()
  %t5 = add nsw i32 %t3, %t4
  %t6 = call i32 @"?r6@@YAHXZ"()
  %t7 = mul nsw i32 %t6, 1000000
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$pick@H@B@A@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v14 = alloca i32, align 4
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v14, align 4
  store i32 %a1, ptr %v15, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ %v15, %L1 ], [ %v14, %L2 ]
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

$"??$pick@H@B@A@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?only@C@@YAH_J@Z"(i64 %a0) comdat {
L0:
  %v21 = alloca i64, align 8
  store i64 %a0, ptr %v21, align 8
  %t0 = load i64, ptr %v21, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"?only@C@@YAH_J@Z" = comdat any

define linkonce_odr dso_local void @"??$swap@H@C@@YAXAEAH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store ptr %a1, ptr %v25, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v28, align 4
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v24, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr %v28, align 4
  %t6 = load ptr, ptr %v25, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

$"??$swap@H@C@@YAXAEAH0@Z" = comdat any

define linkonce_odr dso_local void @"?swap@@YAXAEAUMine@@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %v35, align 4
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  %t5 = load ptr, ptr %v32, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load i32, ptr %v35, align 4
  %t7 = load ptr, ptr %v33, align 8
  store i32 %t6, ptr %t7, align 4
  ret void
}

$"?swap@@YAXAEAUMine@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?size@B@A@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  ret i32 1
}

$"?size@B@A@@YAHPEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

