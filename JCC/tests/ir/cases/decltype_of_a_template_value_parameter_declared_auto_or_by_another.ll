target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$sizes@$MH0A@$0A@$00@@YAHXZ"()
  %t1 = call i32 @"??$widths@$MH0A@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$widths@$MI0A@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$widths@$M_J0BCKAFPCAA@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$sizes@$MH0A@$0A@$00@@YAHXZ"() comdat {
L0:
  %v23 = alloca [4 x i8], align 4
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  %t0 = call ptr @"??0?$W@H@@QEAA@H@Z"(ptr %v23, i32 1)
  %t1 = call ptr @"??0?$W@H@@QEAA@H@Z"(ptr %v24, i32 1)
  store i32 1, ptr %v25, align 4
  %t2 = trunc i64 4 to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = trunc i64 4 to i32
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr %v25, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

$"??$sizes@$MH0A@$0A@$00@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$widths@$MH0A@@@YAHXZ"() comdat {
L0:
  %v29 = alloca i32, align 4
  store i32 0, ptr %v29, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$widths@$MH0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$widths@$MI0A@@@YAHXZ"() comdat {
L0:
  %v29 = alloca i32, align 4
  store i32 0, ptr %v29, align 4
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$widths@$MI0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$widths@$M_J0BCKAFPCAA@@@YAHXZ"() comdat {
L0:
  %v29 = alloca i64, align 8
  store i64 5000000000, ptr %v29, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$widths@$M_J0BCKAFPCAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$W@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$W@H@@QEAA@H@Z" = comdat any

