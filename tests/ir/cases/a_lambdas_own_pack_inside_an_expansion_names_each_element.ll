target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHXZ"() {
L0:
  ret i32 0
}

define internal i32 @"lambda.2"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v36 = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v36, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load ptr, ptr %v36, align 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = call i32 @"??AWide@@QEBAH_J@Z"(ptr %t0, i64 %t2)
  %t4 = load ptr, ptr %v45, align 8
  %t5 = load ptr, ptr %v36, align 8
  %t6 = load i64, ptr %t5, align 8
  %t7 = trunc i64 %t6 to i16
  %t8 = call i32 @"??ANarrow@@QEBAHF@Z"(ptr %t4, i16 %t7)
  %t9 = call i32 @"??$sum@H@@YAHHH@Z"(i32 %t3, i32 %t8)
  ret i32 %t9
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v44, align 8
  store ptr %a1, ptr %v45, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = trunc i32 1 to i16
  %t2 = call i32 @"??ANarrow@@QEBAHF@Z"(ptr %t0, i16 %t1)
  %t3 = load ptr, ptr %v45, align 8
  %t4 = sext i32 1 to i64
  %t5 = call i32 @"??AWide@@QEBAH_J@Z"(ptr %t3, i64 %t4)
  %t6 = call i32 @"??$sum@H@@YAHHH@Z"(i32 %t2, i32 %t5)
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [1 x i8], align 1
  %v33 = alloca [3 x i32], align 4
  %v34 = alloca [8 x i8], align 8
  %v35 = alloca [8 x i8], align 8
  %v36 = alloca i64, align 8
  %v37 = alloca [8 x i8], align 8
  %v40 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v33, i8 0, i64 12, i1 false)
  store i32 1, ptr %v33, align 4
  %t0 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v33, i64 8
  store i32 3, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 8, i1 false)
  store ptr %v33, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 8, i1 false)
  store ptr %v33, ptr %v35, align 8
  %t2 = sext i32 2 to i64
  store i64 %t2, ptr %v36, align 8
  %t3 = load i64, ptr %v36, align 8
  store i64 %t3, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v37, ptr align 8 %m0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v40, ptr align 1 %m1, i64 1, i1 false)
  %t4 = call i32 @"lambda.2"(ptr %v37, ptr %v34, ptr %v35)
  %t5 = call i32 @"lambda.3"(ptr %v40, ptr %v35, ptr %v34)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local i32 @"??AWide@@QEBAH_J@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i64, ptr %v18, align 8
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  ret i32 %t5
}

$"??AWide@@QEBAH_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??ANarrow@@QEBAHF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v24, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i16, ptr %v24, align 2
  %t3 = sext i16 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  ret i32 %t7
}

$"??ANarrow@@QEBAHF@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@H@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v28 = alloca i32, align 4
  %v44 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  store i32 %a1, ptr %v44, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = load i32, ptr %v44, align 4
  %t2 = call i32 @"??$sum@$$V@@YAHH@Z"(i32 %t1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$sum@H@@YAHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = call i32 @"?sum@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$sum@$$V@@YAHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

