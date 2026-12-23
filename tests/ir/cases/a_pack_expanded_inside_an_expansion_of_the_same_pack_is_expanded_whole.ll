target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [8 x i8], align 4
  %v47 = alloca ptr, align 8
  %t0 = getelementptr inbounds i8, ptr %v46, i64 4
  store ptr %v46, ptr %v47, align 8
  %t1 = trunc i64 8 to i32
  %t2 = mul nsw i32 %t1, 10000
  %t3 = load ptr, ptr %v47, align 8
  %t4 = call i32 @"?count@?$pair@DU?$list@DH@@@@QEAAHXZ"(ptr %t3)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t2, %t5
  %t7 = mul nsw i32 5, 100
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$folded@DHF@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"?count@?$pair@DU?$list@DH@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?count@?$pair@DU?$list@DH@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$folded@DHF@@YAHXZ"() comdat {
L0:
  %t0 = add nsw i32 4, 4
  %t1 = add nsw i32 4, %t0
  ret i32 %t1
}

$"??$folded@DHF@@YAHXZ" = comdat any

