target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?take@@YAHUView@@@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 2
  %t5 = load ptr, ptr %v29, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = sext i32 1 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t4, %t10
  ret i32 %t11
}

define dso_local i32 @"?r1@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v32 = alloca [16 x i8], align 8
  call void @"??__K_v@@YA?AUView@@PEBD_K@Z"(ptr sret([16 x i8]) align 8 %m0, ptr @.str.0, i64 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v32, ptr align 8 %m0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v32, i64 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %v32, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t2, %t7
  ret i32 %t8
}

define dso_local i32 @"?r2@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  call void @"??__K_v@@YA?AUView@@PEBD_K@Z"(ptr sret([16 x i8]) align 8 %m1, ptr @.str.1, i64 3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 16, i1 false)
  %t0 = call i32 @"?take@@YAHUView@@@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?r3@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v35 = alloca [16 x i8], align 8
  call void @"??__K_v@@YA?AUWView@@PEB_W_K@Z"(ptr sret([16 x i8]) align 8 %m0, ptr @.str.2, i64 5)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v35, ptr align 8 %m0, i64 16, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v35, i64 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = trunc i64 %t1 to i32
  %t3 = load ptr, ptr %v35, align 8
  %t4 = sext i32 4 to i64
  %t5 = mul i64 %t4, 2
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i16, ptr %t6, align 2
  %t8 = zext i16 %t7 to i32
  %t9 = add nsw i32 %t2, %t8
  ret i32 %t9
}

define dso_local i32 @"?r4@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %t0 = call i64 @"??__K_len@@YA_KPEBD_K@Z"(ptr @.str.3, i64 1)
  %t1 = trunc i64 %t0 to i32
  call void @"??__K_v@@YA?AUView@@PEBD_K@Z"(ptr sret([16 x i8]) align 8 %m0, ptr @.str.4, i64 4)
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = load i64, ptr %t2, align 8
  %t4 = trunc i64 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?r1@@YAHXZ"()
  %t1 = call i32 @"?r2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?r3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?r4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define linkonce_odr dso_local void @"??__K_v@@YA?AUView@@PEBD_K@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i64 %a1) comdat {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca i64, align 8
  %v22 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v19, align 8
  store i64 %a1, ptr %v20, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v22, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v19, align 8
  store ptr %t0, ptr %v22, align 8
  %t1 = getelementptr inbounds i8, ptr %v22, i64 8
  %t2 = load i64, ptr %v20, align 8
  store i64 %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v22, i64 16, i1 false)
  ret void
}

$"??__K_v@@YA?AUView@@PEBD_K@Z" = comdat any

define linkonce_odr dso_local void @"??__K_v@@YA?AUWView@@PEB_W_K@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, i64 %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i64, align 8
  store ptr %a0, ptr %v23, align 8
  store i64 %a1, ptr %v24, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr %v23, align 8
  store ptr %t0, ptr %ret, align 8
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load i64, ptr %v24, align 8
  store i64 %t2, ptr %t1, align 8
  ret void
}

$"??__K_v@@YA?AUWView@@PEB_W_K@Z" = comdat any

define linkonce_odr dso_local i64 @"??__K_len@@YA_KPEBD_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca i64, align 8
  store ptr %a0, ptr %v26, align 8
  store i64 %a1, ptr %v27, align 8
  %t0 = load i64, ptr %v27, align 8
  %t1 = load ptr, ptr %v26, align 8
  %t2 = sext i32 0 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i64
  %t6 = add i64 %t0, %t5
  ret i64 %t6
}

$"??__K_len@@YA_KPEBD_K@Z" = comdat any

@.str.0 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

@.str.2 = private unnamed_addr constant [6 x i16] [i16 119, i16 105, i16 100, i16 101, i16 10, i16 0], align 2

@.str.3 = private unnamed_addr constant [2 x i8] c"q\00", align 1

@.str.4 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

