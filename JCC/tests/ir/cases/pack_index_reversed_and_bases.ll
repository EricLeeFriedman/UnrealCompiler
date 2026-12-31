target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v53 = alloca [8 x i8], align 4
  store i32 2, ptr %v53, align 4
  %t0 = getelementptr inbounds i8, ptr %v53, i64 4
  store i32 1, ptr %t0, align 4
  %t1 = mul nsw i32 11, 1000
  %t2 = call i32 @"?f@?$S@UA@@UB@@@@QEAAHXZ"(ptr %v53)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"??$g@HN@@YAHHN@Z"(i32 1, double 0x4004000000000000)
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"?f@?$S@UA@@UB@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call i32 @"?k@A@@SAHXZ"()
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

$"?f@?$S@UA@@UB@@@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@HN@@YAHHN@Z"(i32 %a0, double %a1) comdat {
L0:
  %v55 = alloca i32, align 4
  %v56 = alloca double, align 8
  store i32 %a0, ptr %v55, align 4
  store double %a1, ptr %v56, align 8
  %t0 = load double, ptr %v56, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = load i32, ptr %v55, align 4
  %t3 = call i32 @"??$h@HH@@YAHHH@Z"(i32 %t2, i32 %t1)
  ret i32 %t3
}

$"??$g@HN@@YAHHN@Z" = comdat any

define linkonce_odr dso_local i32 @"?k@A@@SAHXZ"() comdat {
L0:
  ret i32 7
}

$"?k@A@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@HH@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v55 = alloca i32, align 4
  %v56 = alloca i32, align 4
  store i32 %a0, ptr %v55, align 4
  store i32 %a1, ptr %v56, align 4
  %t0 = load i32, ptr %v55, align 4
  %t1 = add nsw i32 0, %t0
  %t2 = load i32, ptr %v56, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$h@HH@@YAHHH@Z" = comdat any

