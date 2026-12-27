target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"??G@YAHAEBUText@@PEBD@Z"(ptr %a0, ptr %a1) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 2
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 0, %L2 ]
  ret i32 %t5
}

define dso_local i32 @"?outside@@YAHXZ"() {
L0:
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 5, ptr %v31, align 4
  store i32 0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = call ptr @"??YText@@QEAAAEAU0@PEBD@Z"(ptr %v31, ptr null)
  %t2 = call ptr @"??YText@@QEAAAEAU0@PEBD@Z"(ptr %v31, ptr null)
  %t3 = load i32, ptr %v31, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v32, align 4
  %t6 = call zeroext i1 @"??8Text@@QEBA_NPEBD@Z"(ptr %v31, ptr null)
  %t7 = zext i1 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$in_template@H@@YAHH@Z"(i32 1)
  %t1 = icmp ne i32 %t0, 667325
  %t2 = zext i1 %t1 to i32
  %t3 = mul nsw i32 %t2, 2
  %t4 = call i32 @"?outside@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 251
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??YText@@QEAAAEAU0@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??YText@@QEAAAEAU0@PEBD@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Text@@QEBA_NPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = icmp eq ptr %t0, null
  ret i1 %t1
}

$"??8Text@@QEBA_NPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_template@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 4, i1 false)
  store i32 5, ptr %v27, align 4
  store i32 0, ptr %v28, align 4
  %t0 = call i32 @"??HText@@QEBAHPEBD@Z"(ptr %v27, ptr null)
  store i32 %t0, ptr %v29, align 4
  %t1 = load i32, ptr %v29, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = sub nsw i32 1, 1
  %t4 = call i32 @"??HText@@QEBAHPEBD@Z"(ptr %v27, ptr null)
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v29, align 4
  %t6 = load i32, ptr %v29, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v28, align 4
  %t9 = call i32 @"??G@YAHAEBUText@@PEBD@Z"(ptr %v27, ptr null)
  %t10 = add nsw i32 %t7, %t9
  store i32 %t10, ptr %v29, align 4
  %t11 = load i32, ptr %v29, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = call zeroext i1 @"??8Text@@QEBA_NPEBD@Z"(ptr %v27, ptr null)
  %t14 = zext i1 %t13 to i32
  %t15 = add nsw i32 %t12, %t14
  %t16 = call zeroext i1 @"??8Text@@QEBA_NPEBD@Z"(ptr %v27, ptr null)
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v28, align 4
  %t20 = call zeroext i1 @"??8Text@@QEBA_NPEBD@Z"(ptr %v27, ptr null)
  %t21 = zext i1 %t20 to i32
  %t22 = add nsw i32 %t18, %t21
  store i32 %t22, ptr %v29, align 4
  %t23 = load i32, ptr %v28, align 4
  %t24 = call ptr @"??YText@@QEAAAEAU0@PEBD@Z"(ptr %v27, ptr null)
  %t25 = call ptr @"??YText@@QEAAAEAU0@PEBD@Z"(ptr %v27, ptr null)
  %t26 = load i32, ptr %v29, align 4
  %t27 = mul nsw i32 %t26, 100
  %t28 = load i32, ptr %v27, align 4
  %t29 = add nsw i32 %t27, %t28
  ret i32 %t29
}

$"??$in_template@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??HText@@QEBAHPEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ %t4, %L1 ], [ 0, %L2 ]
  ret i32 %t5
}

$"??HText@@QEBAHPEBD@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

