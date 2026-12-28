target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca [1 x i8], align 1
  %v47 = alloca i32, align 4
  %v54 = alloca ptr, align 8
  store i32 0, ptr %v47, align 4
  store ptr @"??$fn@$04@@YAHXZ", ptr %v54, align 8
  %t0 = call i32 @"??$fn@$02@@YAHXZ"()
  %t1 = call i32 @"??$fn@$03@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load ptr, ptr %v54, align 8
  %t5 = call i32 %t4()
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t3, %t6
  %t8 = call i32 @"??$Ap@$02$0A@$00AEAUL@@AEAH@@YAHAEAUL@@AEAH@Z"(ptr %v46, ptr %v47)
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"??$Ap@$03$SUL@@AEAH@@YAH$$QEAUL@@AEAH@Z"(ptr %v46, ptr %v47)
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$Ap@$01$SAEAUL@@AEAH@@YAHAEAUL@@AEAH@Z"(ptr %v46, ptr %v47)
  %t15 = mul nsw i32 %t14, 100000
  %t16 = add nsw i32 %t13, %t15
  ret i32 %t16
}

define linkonce_odr dso_local i32 @"??$fn@$04@@YAHXZ"() comdat {
L0:
  ret i32 5
}

$"??$fn@$04@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$fn@$02@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$fn@$02@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$fn@$03@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$fn@$03@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Ap@$02$0A@$00AEAUL@@AEAH@@YAHAEAUL@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = mul nsw i32 3, 10
  %t1 = trunc i64 2 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 1 to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$Ap@$02$0A@$00AEAUL@@AEAH@@YAHAEAUL@@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Ap@$03$SUL@@AEAH@@YAH$$QEAUL@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = mul nsw i32 4, 10
  %t1 = trunc i64 0 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 1 to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$Ap@$03$SUL@@AEAH@@YAH$$QEAUL@@AEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$Ap@$01$SAEAUL@@AEAH@@YAHAEAUL@@AEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v15 = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  store ptr %a1, ptr %v56, align 8
  %t0 = mul nsw i32 2, 10
  %t1 = trunc i64 0 to i32
  %t2 = add nsw i32 %t0, %t1
  %t3 = trunc i64 1 to i32
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

$"??$Ap@$01$SAEAUL@@AEAH@@YAHAEAUL@@AEAH@Z" = comdat any

