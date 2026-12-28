target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %t0 = call ptr @"??$made_from_false@PEAUN@@@@YAPEAUN@@XZ"()
  store ptr %t0, ptr %v22, align 8
  %t1 = call ptr @"??$made_from@PEAUN@@@@YAPEAUN@@_N@Z"(i1 zeroext false)
  store ptr %t1, ptr %v23, align 8
  %t2 = call ptr @"??$made_from@PEAUN@@@@YAPEAUN@@_N@Z"(i1 zeroext true)
  store ptr %t2, ptr %v24, align 8
  %t3 = load ptr, ptr %v22, align 8
  %t4 = icmp eq ptr %t3, null
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t6 = load ptr, ptr %v23, align 8
  %t7 = icmp eq ptr %t6, null
  br i1 %t7, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t8 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr %v24, align 8
  %t11 = icmp ne ptr %t10, null
  br i1 %t11, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t12 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

define linkonce_odr dso_local ptr @"??$made_from_false@PEAUN@@@@YAPEAUN@@XZ"() comdat {
L0:
  ret ptr null
}

$"??$made_from_false@PEAUN@@@@YAPEAUN@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$made_from@PEAUN@@@@YAPEAUN@@_N@Z"(i1 zeroext %a0) comdat {
L0:
  %v18 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v18, align 1
  %t1 = load i8, ptr %v18, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i64
  %t4 = inttoptr i64 %t3 to ptr
  ret ptr %t4
}

$"??$made_from@PEAUN@@@@YAPEAUN@@_N@Z" = comdat any

