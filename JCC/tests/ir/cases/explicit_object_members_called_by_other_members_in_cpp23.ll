target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [4 x i8], align 4
  store i32 1, ptr %v43, align 4
  %t0 = call i32 @"?a@base@@QEAAHH@Z"(ptr %v43, i32 1)
  %t1 = call i32 @"?b@base@@QEAAHH@Z"(ptr %v43, i32 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?c@base@@QEAAHH@Z"(ptr %v43, i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?d@base@@QEAAHH@Z"(ptr %v43, i32 1)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?e@base@@QEAAHH@Z"(ptr %v43, i32 1)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?g@base@@QEBAHH@Z"(ptr %v43, i32 3)
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"?h@base@@QEBAHPEAU1@H@Z"(ptr %v43, ptr %v43, i32 2)
  %t12 = add nsw i32 %t10, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"?a@base@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v27, align 4
  %t2 = call i32 @"?f@base@@SAH_VAEAU1@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?a@base@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?b@base@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v29, align 4
  %t2 = call i32 @"??$F@Ubase@@@base@@SAH_VAEAU0@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?b@base@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?c@base@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v31, align 4
  %t2 = call i32 @"?f@base@@SAH_VAEAU1@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?c@base@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?d@base@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v33, align 4
  %t2 = call i32 @"??$F@Ubase@@@base@@SAH_VAEAU0@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?d@base@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?e@base@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v35, align 4
  %t2 = call i32 @"??$F@Ubase@@@base@@SAH_VAEAU0@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?e@base@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?g@base@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v37, align 4
  %t2 = call i32 @"??$G@AEBUbase@@@base@@SAH_VAEBU0@H@Z"(ptr %t0, i32 %t1)
  ret i32 %t2
}

$"?g@base@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@base@@QEBAHPEAU1@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v39, align 8
  store i32 %a1, ptr %v40, align 4
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %v40, align 4
  %t2 = call i32 @"??$F@Ubase@@@base@@SAH_VAEAU0@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %v39, align 8
  %t4 = load i32, ptr %v40, align 4
  %t5 = call i32 @"?f@base@@SAH_VAEAU1@H@Z"(ptr %t3, i32 %t4)
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

$"?h@base@@QEBAHPEAU1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@base@@SAH_VAEAU1@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v14 = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %a0, ptr %v14, align 8
  store i32 %a1, ptr %v15, align 4
  %t0 = load ptr, ptr %v14, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v15, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?f@base@@SAH_VAEAU1@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$F@Ubase@@@base@@SAH_VAEAU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v19, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$F@Ubase@@@base@@SAH_VAEAU0@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$G@AEBUbase@@@base@@SAH_VAEBU0@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca i32, align 4
  store ptr %a0, ptr %v23, align 8
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v24, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$G@AEBUbase@@@base@@SAH_VAEBU0@H@Z" = comdat any

