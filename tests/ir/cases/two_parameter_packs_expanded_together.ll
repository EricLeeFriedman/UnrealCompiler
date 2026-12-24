target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"??$go@HH@?$S@HH@@SAXHHHH@Z"(i32 1, i32 2, i32 3, i32 4)
  call void @"??$captured_and_own@HH@@YAXHH@Z"(i32 5, i32 7)
  call void @"??$folded@HH@@YAXHH@Z"(i32 2, i32 3)
  %t0 = load i32, ptr @"?g@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$go@HH@?$S@HH@@SAXHHHH@Z"(i32 %a0, i32 %a1, i32 %a2, i32 %a3) comdat {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v135 = alloca i32, align 4
  %v136 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  store i32 %a2, ptr %v135, align 4
  store i32 %a3, ptr %v136, align 4
  %t0 = load i32, ptr %v40, align 4
  %t1 = load i32, ptr %v136, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = load i32, ptr %v39, align 4
  %t4 = load i32, ptr %v135, align 4
  %t5 = add nsw i32 %t3, %t4
  call void @"??$sink@HH@@YAXHH@Z"(i32 %t5, i32 %t2)
  ret void
}

$"??$go@HH@?$S@HH@@SAXHHHH@Z" = comdat any

define internal void @"lambda.1"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v135 = alloca i32, align 4
  %v136 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v39, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 4
  store ptr %c1, ptr %v40, align 8
  store i32 %a0, ptr %v135, align 4
  store i32 %a1, ptr %v136, align 4
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v136, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = load ptr, ptr %v39, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load i32, ptr %v135, align 4
  %t7 = mul nsw i32 %t5, %t6
  call void @"??$sink@HH@@YAXHH@Z"(i32 %t7, i32 %t3)
  ret void
}

define linkonce_odr dso_local void @"??$captured_and_own@HH@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v29 = alloca [8 x i8], align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  %t0 = load i32, ptr %v39, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 4
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v29, ptr align 4 %m0, i64 8, i1 false)
  %t3 = load i32, ptr %v40, align 4
  %t4 = load i32, ptr %v39, align 4
  call void @"lambda.1"(ptr %v29, i32 %t4, i32 %t3)
  ret void
}

$"??$captured_and_own@HH@@YAXHH@Z" = comdat any

define internal void @"lambda.3"(ptr %closure, i32 %a0, i32 %a1) {
L0:
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v135 = alloca i32, align 4
  %v136 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v40, align 8
  store i32 %a0, ptr %v135, align 4
  store i32 %a1, ptr %v136, align 4
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v135, align 4
  %t3 = mul nsw i32 %t1, %t2
  %t4 = add nsw i32 0, %t3
  %t5 = load ptr, ptr %v40, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v136, align 4
  %t8 = mul nsw i32 %t6, %t7
  %t9 = add nsw i32 %t4, %t8
  %t10 = sext i32 %t9 to i64
  %t11 = add i64 %t10, 2
  %t12 = load i32, ptr @"?g@@3HA", align 4
  %t13 = sext i32 %t12 to i64
  %t14 = add i64 %t13, %t11
  %t15 = trunc i64 %t14 to i32
  store i32 %t15, ptr @"?g@@3HA", align 4
  ret void
}

define linkonce_odr dso_local void @"??$folded@HH@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  %v35 = alloca [16 x i8], align 8
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  store ptr %v39, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v40, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v35, ptr align 8 %m0, i64 16, i1 false)
  %t1 = load i32, ptr %v40, align 4
  %t2 = load i32, ptr %v39, align 4
  call void @"lambda.3"(ptr %v35, i32 %t2, i32 %t1)
  ret void
}

$"??$folded@HH@@YAXHH@Z" = comdat any

define linkonce_odr dso_local void @"??$sink@HH@@YAXHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v39 = alloca i32, align 4
  %v40 = alloca i32, align 4
  store i32 %a0, ptr %v39, align 4
  store i32 %a1, ptr %v40, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v40, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr @"?g@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?g@@3HA", align 4
  ret void
}

$"??$sink@HH@@YAXHH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

