target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [8 x i8], align 4
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v38, align 1
  %t1 = getelementptr inbounds i8, ptr %v38, i64 4
  store i32 0, ptr %t1, align 4
  call void @"??$Write@US@@H@@YAXPEQS@@HHPEAU0@@Z"(i32 4, i32 7, ptr %v38)
  call void @"??$Write@US@@_N@@YAXPEQS@@_N_NPEAU0@@Z"(i32 0, i1 zeroext true, ptr %v38)
  %t2 = getelementptr inbounds i8, ptr %v38, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = call i32 @"??$Call@US@@@@YAHP8S@@EBAHXZPEAU0@@Z"(ptr @"?twice@S@@QEBAHXZ", ptr %v38)
  %t5 = add nsw i32 %t3, %t4
  %t6 = load i8, ptr %v38, align 1
  %t7 = trunc i8 %t6 to i1
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define linkonce_odr dso_local void @"??$Write@US@@H@@YAXPEQS@@HHPEAU0@@Z"(i32 %a0, i32 %a1, ptr %a2) comdat {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  %v27 = alloca ptr, align 8
  %v30 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v25, align 4
  store i32 %a1, ptr %v26, align 4
  store ptr %a2, ptr %v27, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v27, align 8
  store ptr %t0, ptr %v30, align 8
  %t1 = load i32, ptr %v26, align 4
  %t2 = call ptr @"??B?$NotNull@PEAUS@@@@QEBAPEAUS@@XZ"(ptr %v30)
  %t3 = load i32, ptr %v25, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  store i32 %t1, ptr %t5, align 4
  ret void
}

$"??$Write@US@@H@@YAXPEQS@@HHPEAU0@@Z" = comdat any

define linkonce_odr dso_local void @"??$Write@US@@_N@@YAXPEQS@@_N_NPEAU0@@Z"(i32 %a0, i1 zeroext %a1, ptr %a2) comdat {
L0:
  %v25 = alloca i32, align 4
  %v26 = alloca i8, align 1
  %v27 = alloca ptr, align 8
  %v30 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v26, align 1
  store ptr %a2, ptr %v27, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v30, i8 0, i64 8, i1 false)
  %t1 = load ptr, ptr %v27, align 8
  store ptr %t1, ptr %v30, align 8
  %t2 = load i8, ptr %v26, align 1
  %t3 = trunc i8 %t2 to i1
  %t4 = call ptr @"??B?$NotNull@PEAUS@@@@QEBAPEAUS@@XZ"(ptr %v30)
  %t5 = load i32, ptr %v25, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = zext i1 %t3 to i8
  store i8 %t8, ptr %t7, align 1
  ret void
}

$"??$Write@US@@_N@@YAXPEQS@@_N_NPEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"?twice@S@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?twice@S@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Call@US@@@@YAHP8S@@EBAHXZPEAU0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v36 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %v36, align 8
  %t1 = call ptr @"??B?$NotNull@PEAUS@@@@QEBAPEAUS@@XZ"(ptr %v36)
  %t2 = load ptr, ptr %v32, align 8
  %t3 = call i32 %t2(ptr %t1)
  ret i32 %t3
}

$"??$Call@US@@@@YAHP8S@@EBAHXZPEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$NotNull@PEAUS@@@@QEBAPEAUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$NotNull@PEAUS@@@@QEBAPEAUS@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

