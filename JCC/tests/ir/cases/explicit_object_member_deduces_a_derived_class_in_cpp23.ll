target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca [1 x i8], align 1
  %t0 = call i32 @"?find@base@@QEAAHH@Z"(ptr %v31, i32 1)
  %t1 = call i32 @"?find@base@@QEBAHH@Z"(ptr %v32, i32 2)
  %t2 = mul nsw i32 3, %t1
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?find2@base@@QEBAHH@Z"(ptr %v32, i32 1)
  %t5 = mul nsw i32 9, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?g@D@@QEAAHXZ"(ptr %v33)
  %t8 = mul nsw i32 27, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?h@D@@QEBAHXZ"(ptr %v34)
  %t11 = mul nsw i32 81, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"?find@base@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v15, align 4
  %t2 = call i32 @"??$F@Ubase@@@base@@SAH_VAEAU0@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?find@base@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?find@base@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = call i32 @"??$F@$$CBUbase@@@base@@SAH_VAEBU0@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?find@base@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?find2@base@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = call i32 @"??$F@$$CBUbase@@@base@@SAH_VAEBU0@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?find2@base@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@D@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$F@UD@@@base@@SAH_VAEAUD@@H@Z"(ptr %t0, i32 1)
  ret i32 %t1
}

$"?g@D@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??$F@$$CBUD@@@base@@SAH_VAEBUD@@H@Z"(ptr %t0, i32 1)
  ret i32 %t1
}

$"?h@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$F@Ubase@@@base@@SAH_VAEAU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 @"?end@base@@QEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$F@Ubase@@@base@@SAH_VAEAU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$F@$$CBUbase@@@base@@SAH_VAEBU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 @"?end@base@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$F@$$CBUbase@@@base@@SAH_VAEBU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$F@UD@@@base@@SAH_VAEAUD@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 @"?end@base@@QEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$F@UD@@@base@@SAH_VAEAUD@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$F@$$CBUD@@@base@@SAH_VAEBUD@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 @"?end@base@@QEBAHXZ"(ptr %t0)
  ret i32 %t1
}

$"??$F@$$CBUD@@@base@@SAH_VAEBUD@@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?end@base@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?end@base@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?end@base@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?end@base@@QEBAHXZ" = comdat any

