target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [1 x i8], align 1
  %t0 = sub nsw i32 0, 3
  %t1 = call i32 @"??$clamp_up@H@MathLib@@SAHH@Z"(i32 %t0)
  %t2 = call i32 @"??$clamp_up@H@MathLib@@SAHH@Z"(i32 4)
  %t3 = add nsw i32 %t1, %t2
  %t4 = call i32 @"??$twice@H@MathLib@@QEBAHH@Z"(ptr %v49, i32 5)
  %t5 = add nsw i32 %t3, %t4
  %t6 = trunc i32 6 to i16
  %t7 = call i16 @"??$square@F@@YAFF@Z"(i16 %t6)
  %t8 = sext i16 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = call double @"??$convert@NH@@YANH@Z"(i32 8)
  %t11 = fptosi double %t10 to i32
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define weak_odr dso_local dllexport i32 @"??$clamp_up@H@MathLib@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = icmp slt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = load i32, ptr %v22, align 4
  %t3 = add nsw i32 %t2, 1
  br label %L3
L3:
  %t4 = phi i32 [ 0, %L1 ], [ %t3, %L2 ]
  ret i32 %t4
}

$"??$clamp_up@H@MathLib@@SAHH@Z" = comdat any

define weak_odr dso_local i32 @"??$twice@H@MathLib@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"??$twice@H@MathLib@@QEBAHH@Z" = comdat any

define weak_odr dso_local dllexport i16 @"??$square@F@@YAFF@Z"(i16 %a0) comdat {
L0:
  %v32 = alloca i16, align 2
  store i16 %a0, ptr %v32, align 2
  %t0 = load i16, ptr %v32, align 2
  %t1 = load i16, ptr %v32, align 2
  %t2 = sext i16 %t0 to i32
  %t3 = sext i16 %t1 to i32
  %t4 = mul nsw i32 %t2, %t3
  %t5 = trunc i32 %t4 to i16
  ret i16 %t5
}

$"??$square@F@@YAFF@Z" = comdat any

define weak_odr dso_local double @"??$convert@NH@@YANH@Z"(i32 %a0) comdat {
L0:
  %v43 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = sitofp i32 %t0 to double
  %t2 = sitofp i32 1 to double
  %t3 = fadd double %t1, %t2
  ret double %t3
}

$"??$convert@NH@@YANH@Z" = comdat any

define weak_odr dso_local i32 @"??$clamp_up@J@MathLib@@SAJJ@Z"(i32 %a0) comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = icmp slt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = load i32, ptr %v22, align 4
  %t3 = add nsw i32 %t2, 1
  br label %L3
L3:
  %t4 = phi i32 [ 0, %L1 ], [ %t3, %L2 ]
  ret i32 %t4
}

$"??$clamp_up@J@MathLib@@SAJJ@Z" = comdat any

define weak_odr dso_local i8 @"??$square@D@@YADD@Z"(i8 %a0) comdat {
L0:
  %v32 = alloca i8, align 1
  store i8 %a0, ptr %v32, align 1
  %t0 = load i8, ptr %v32, align 1
  %t1 = load i8, ptr %v32, align 1
  %t2 = sext i8 %t0 to i32
  %t3 = sext i8 %t1 to i32
  %t4 = mul nsw i32 %t2, %t3
  %t5 = trunc i32 %t4 to i8
  ret i8 %t5
}

$"??$square@D@@YADD@Z" = comdat any

