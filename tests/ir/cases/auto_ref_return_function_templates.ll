target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 3, ptr %v36, align 4
  %t0 = call ptr @"??$g2@$0A@HJ@@YA$$QEA_PAEAU?$tup@HJ@@@Z"(ptr %v36)
  %t1 = load i32, ptr %t0, align 4
  %t2 = call ptr @"??$g4@$0A@HJ@@YAAEA_PAEAU?$tup@HJ@@@Z"(ptr %v36)
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = call ptr @"??$g3@U?$tup@HJ@@@@YA$$QEA_P$$QEAU?$tup@HJ@@@Z"(ptr %v36)
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = call ptr @"??$g1@$0A@HJ@@YA$$QEA_P$$QEAU?$tup@HJ@@@Z"(ptr %v36)
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??$g2@$0A@HJ@@YA$$QEA_PAEAU?$tup@HJ@@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

$"??$g2@$0A@HJ@@YA$$QEA_PAEAU?$tup@HJ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$g4@$0A@HJ@@YAAEA_PAEAU?$tup@HJ@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  ret ptr %t0
}

$"??$g4@$0A@HJ@@YAAEA_PAEAU?$tup@HJ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$g3@U?$tup@HJ@@@@YA$$QEA_P$$QEAU?$tup@HJ@@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  ret ptr %t0
}

$"??$g3@U?$tup@HJ@@@@YA$$QEA_P$$QEAU?$tup@HJ@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$g1@$0A@HJ@@YA$$QEA_P$$QEAU?$tup@HJ@@@Z"(ptr %a0) comdat {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  ret ptr %t0
}

$"??$g1@$0A@HJ@@YA$$QEA_P$$QEAU?$tup@HJ@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

