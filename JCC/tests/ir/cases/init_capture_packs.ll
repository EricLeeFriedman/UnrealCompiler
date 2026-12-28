target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?sum@@YAHXZ"() {
L0:
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v30 = alloca i32, align 4
  store i32 3, ptr %v30, align 4
  %t0 = call i32 @"??$total@$$V@@YAHXZ"()
  %t1 = call i32 @"??$total@H@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr %v30, align 4
  %t5 = call i32 @"??$total@HHH@@YAHHHH@Z"(i32 1, i32 2, i32 %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  store i32 4, ptr %m0, align 4
  %t8 = call i32 @"??$total_by_reference@AEAHH@@YAHAEAH$$QEAH@Z"(ptr %v30, ptr %m0)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = call i32 @"?sum@@YAHXZ"()
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$total@$$V@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v21 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v21, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v21)
  ret i32 %t0
}

$"??$total@$$V@@YAHXZ" = comdat any

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"??$sum@$$V@@YAHH@Z"(i32 %t1)
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$total@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %v32 = alloca i32, align 4
  %v21 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v21, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call i32 @"lambda.1"(ptr %v21)
  ret i32 %t1
}

$"??$total@H@@YAHH@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v33, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c2, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr %v32, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = call i32 @"??$sum@HH@@YAHHHH@Z"(i32 %t5, i32 %t3, i32 %t1)
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$total@HHH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %m0 = alloca [12 x i8], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  %v21 = alloca [12 x i8], align 4
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  store i32 %a2, ptr %v34, align 4
  %t0 = load i32, ptr %v32, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load i32, ptr %v34, align 4
  store i32 %t4, ptr %t3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v21, ptr align 4 %m0, i64 12, i1 false)
  %t5 = call i32 @"lambda.2"(ptr %v21)
  ret i32 %t5
}

$"??$total@HHH@@YAHHHH@Z" = comdat any

define internal i64 @"lambda.3"(ptr %closure) {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v32, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v32, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"??$sum@H@@YAHHH@Z"(i32 %t3, i32 %t1)
  %t5 = sext i32 %t4 to i64
  %t6 = add i64 %t5, 2
  ret i64 %t6
}

define linkonce_odr dso_local i32 @"??$total_by_reference@AEAHH@@YAHAEAH$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v27 = alloca [8 x i8], align 4
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  %t3 = load ptr, ptr %v33, align 8
  %t4 = load i32, ptr %t3, align 4
  store i32 %t4, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v27, ptr align 4 %m0, i64 8, i1 false)
  %t5 = call i64 @"lambda.3"(ptr %v27)
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

$"??$total_by_reference@AEAHH@@YAHAEAH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@$$V@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = call i32 @"?sum@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

$"??$sum@$$V@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@HH@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v13 = alloca i32, align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  store i32 %a1, ptr %v32, align 4
  store i32 %a2, ptr %v33, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = load i32, ptr %v33, align 4
  %t2 = load i32, ptr %v32, align 4
  %t3 = call i32 @"??$sum@H@@YAHHH@Z"(i32 %t2, i32 %t1)
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

$"??$sum@HH@@YAHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sum@H@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v13 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = load i32, ptr %v32, align 4
  %t2 = call i32 @"??$sum@$$V@@YAHH@Z"(i32 %t1)
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"??$sum@H@@YAHHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

