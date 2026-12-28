target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [32 x i8], align 8
  %v35 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v34, i8 0, i64 32, i1 false)
  store double 0x3FF8000000000000, ptr %v34, align 8
  %t0 = getelementptr inbounds i8, ptr %v34, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v34, i64 16
  store double 0x400C000000000000, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v34, i64 24
  store i32 7, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v35, i8 0, i64 16, i1 false)
  store double 0x4010000000000000, ptr %v35, align 8
  %t3 = getelementptr inbounds i8, ptr %v35, i64 8
  store double 0x4014000000000000, ptr %t3, align 8
  %t4 = call i32 @"??$Select@UV3@@$0A@@@YAHAEBUV3@@@Z"(ptr %v34)
  %t5 = call i32 @"??$Select@UV3@@$02@@YAHAEBUV3@@@Z"(ptr %v34)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"??$Select@UV2@@$00@@YAHAEBUV2@@@Z"(ptr %v35)
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define linkonce_odr dso_local i32 @"??$Select@UV3@@$0A@@@YAHAEBUV3@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v32 = alloca double, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call double @"??$Projection@UV3@@$0A@@@YA?A_TAEBUV3@@@Z"(ptr %t0)
  store double %t1, ptr %v32, align 8
  %t2 = load double, ptr %v32, align 8
  %t3 = sitofp i32 2 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i32
  %t6 = trunc i64 8 to i32
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$Select@UV3@@$0A@@@YAHAEBUV3@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Select@UV3@@$02@@YAHAEBUV3@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call i32 @"??$Projection@UV3@@$02@@YA?A_TAEBUV3@@@Z"(ptr %t0)
  store i32 %t1, ptr %v32, align 4
  %t2 = load i32, ptr %v32, align 4
  %t3 = mul nsw i32 %t2, 2
  %t4 = trunc i64 4 to i32
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"??$Select@UV3@@$02@@YAHAEBUV3@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Select@UV2@@$00@@YAHAEBUV2@@@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v32 = alloca double, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  %t1 = call double @"??$Projection@UV2@@$00@@YA?A_TAEBUV2@@@Z"(ptr %t0)
  store double %t1, ptr %v32, align 8
  %t2 = load double, ptr %v32, align 8
  %t3 = sitofp i32 2 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i32
  %t6 = trunc i64 8 to i32
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

$"??$Select@UV2@@$00@@YAHAEBUV2@@@Z" = comdat any

define linkonce_odr dso_local double @"??$Projection@UV3@@$0A@@@YA?A_TAEBUV3@@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load double, ptr %t0, align 8
  ret double %t1
}

$"??$Projection@UV3@@$0A@@@YA?A_TAEBUV3@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Projection@UV3@@$02@@YA?A_TAEBUV3@@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"??$Projection@UV3@@$02@@YA?A_TAEBUV3@@@Z" = comdat any

define linkonce_odr dso_local double @"??$Projection@UV2@@$00@@YA?A_TAEBUV2@@@Z"(ptr %a0) comdat {
L0:
  %v23 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load double, ptr %t1, align 8
  ret double %t2
}

$"??$Projection@UV2@@$00@@YA?A_TAEBUV2@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

