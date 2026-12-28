target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v57 = alloca [1 x i8], align 1
  %v58 = alloca i32, align 4
  %v59 = alloca [4 x i8], align 4
  %v60 = alloca [4 x i8], align 4
  store i32 1, ptr %v58, align 4
  %t0 = call i32 @"??$h@AEBH@@YAHAEAUC@@AEBH@Z"(ptr %v57, ptr %v58)
  %t1 = icmp ne i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  ret i32 1
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 1, ptr %v59, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  store i32 1, ptr %v60, align 4
  %t2 = call zeroext i1 @"??$?8$$CBUV@@H@@YA_NAEBUV@@AEBU?$W@H@@@Z"(ptr %v59, ptr %v60)
  %t3 = xor i1 %t2, true
  br i1 %t3, label %L3, label %L4
L3:
  ret i32 2
L4:
  %t4 = call i32 @"??$alike@HH@@YAHAEBH0@Z"(ptr %v58, ptr %v58)
  %t5 = icmp eq i32 %t4, 2
  br i1 %t5, label %L5, label %L6
L5:
  br label %L7
L6:
  br label %L7
L7:
  %t6 = phi i32 [ 0, %L5 ], [ 3, %L6 ]
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$h@AEBH@@YAHAEAUC@@AEBH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  store ptr %a1, ptr %v15, align 8
  ret i32 1
}

$"??$h@AEBH@@YAHAEAUC@@AEBH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?8$$CBUV@@H@@YA_NAEBUV@@AEBU?$W@H@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  ret i1 true
}

$"??$?8$$CBUV@@H@@YA_NAEBUV@@AEBU?$W@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$alike@HH@@YAHAEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  store ptr %a1, ptr %v53, align 8
  ret i32 2
}

$"??$alike@HH@@YAHAEBH0@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

