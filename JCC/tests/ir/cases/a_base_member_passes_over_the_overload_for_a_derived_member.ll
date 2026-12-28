target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [12 x i8], align 4
  store i32 3, ptr %v34, align 4
  %t0 = getelementptr inbounds i8, ptr %v34, i64 4
  store i32 4, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v34, i64 8
  store i32 5, ptr %t1, align 4
  %t2 = call i32 @"??$h@$0A@@@YAHAEAUD@@J@Z"(ptr %v34, i32 0)
  %t3 = mul nsw i32 %t2, 10000
  %t4 = call i32 @"??$h@$07@@YAHAEAUD@@H@Z"(ptr %v34, i32 0)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??$g@$03@@YAHAEAUD@@@Z"(ptr %v34)
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??$g@$0A@@@YAHAEAUD@@@Z"(ptr %v34)
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local i32 @"??$h@$0A@@@YAHAEAUD@@J@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v24, align 8
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %v24, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 200
  ret i32 %t4
}

$"??$h@$0A@@@YAHAEAUD@@J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$h@$07@@YAHAEAUD@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  store ptr %a0, ptr %v19, align 8
  store i32 %a1, ptr %v20, align 4
  %t0 = load ptr, ptr %v19, align 8
  %t1 = sext i32 8 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 100
  ret i32 %t4
}

$"??$h@$07@@YAHAEAUD@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$03@@YAHAEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = sext i32 4 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$g@$03@@YAHAEAUD@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$g@$0A@@@YAHAEAUD@@@Z"(ptr %a0) comdat {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??$g@$0A@@@YAHAEAUD@@@Z" = comdat any

