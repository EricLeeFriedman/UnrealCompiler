target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  store ptr null, ptr %v28, align 8
  store ptr null, ptr %v29, align 8
  store ptr null, ptr %v30, align 8
  store ptr null, ptr %v31, align 8
  store i32 0, ptr %v33, align 4
  br i1 true, label %L1, label %L2
L1:
  %t0 = load i32, ptr %v33, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %v33, align 4
  br label %L2
L2:
  br i1 false, label %L3, label %L4
L3:
  %t2 = load i32, ptr %v33, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %v33, align 4
  br label %L4
L4:
  br i1 false, label %L5, label %L6
L5:
  %t4 = load i32, ptr %v33, align 4
  %t5 = add nsw i32 %t4, 100
  store i32 %t5, ptr %v33, align 4
  br label %L6
L6:
  br i1 true, label %L7, label %L8
L7:
  %t6 = load i32, ptr %v33, align 4
  %t7 = add nsw i32 %t6, 1000
  store i32 %t7, ptr %v33, align 4
  br label %L8
L8:
  br i1 true, label %L9, label %L10
L9:
  %t8 = load i32, ptr %v33, align 4
  %t9 = add nsw i32 %t8, 10000
  store i32 %t9, ptr %v33, align 4
  br label %L10
L10:
  %t10 = load ptr, ptr %v28, align 8
  %t11 = call zeroext i1 @"??$ends_quietly@UPlain@@@@YA_NPEAUPlain@@@Z"(ptr %t10)
  br i1 %t11, label %L11, label %L12
L11:
  %t12 = load i32, ptr %v33, align 4
  %t13 = add nsw i32 %t12, 100000
  store i32 %t13, ptr %v33, align 4
  br label %L12
L12:
  %t14 = load ptr, ptr %v29, align 8
  %t15 = call zeroext i1 @"??$ends_quietly@UThrowing@@@@YA_NPEAUThrowing@@@Z"(ptr %t14)
  br i1 %t15, label %L13, label %L14
L13:
  %t16 = load i32, ptr %v33, align 4
  %t17 = add nsw i32 %t16, 1000000
  store i32 %t17, ptr %v33, align 4
  br label %L14
L14:
  %t18 = load i32, ptr %v33, align 4
  ret i32 %t18
}

define linkonce_odr dso_local zeroext i1 @"??$ends_quietly@UPlain@@@@YA_NPEAUPlain@@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i1 true
}

$"??$ends_quietly@UPlain@@@@YA_NPEAUPlain@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$ends_quietly@UThrowing@@@@YA_NPEAUThrowing@@@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  ret i1 false
}

$"??$ends_quietly@UThrowing@@@@YA_NPEAUThrowing@@@Z" = comdat any

