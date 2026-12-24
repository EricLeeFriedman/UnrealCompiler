target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?over@@YAHH@Z"(i32 %a0) {
L0:
  %v11 = alloca i32, align 4
  store i32 %a0, ptr %v11, align 4
  ret i32 1
}

define dso_local i32 @"?over@@YAHD@Z"(i8 %a0) {
L0:
  %v13 = alloca i8, align 1
  store i8 %a0, ptr %v13, align 1
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca [1 x i8], align 1
  %v78 = alloca [4 x i8], align 4
  store i32 0, ptr %v78, align 4
  call void @"?clear@?$Tree@H@@QEAAXXZ"(ptr %v78)
  %t0 = call i32 @"?over@@YAHH@Z"(i32 1)
  %t1 = call i32 @"?over@@YAHH@Z"(i32 1)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?over@@YAHH@Z"(i32 1)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call ptr @"?a@S@@QEAAP6AHH@ZXZ"(ptr %v76)
  %t6 = call i32 %t5(i32 1)
  %t7 = add nsw i32 %t4, %t6
  %t8 = call ptr @"?b@S@@QEAAP6AHH@ZXZ"(ptr %v76)
  %t9 = call i32 %t8(i32 1)
  %t10 = add nsw i32 %t7, %t9
  call void @"?c@S@@QEAA?AU?$Kept@P6AHH@Z@@XZ"(ptr %v76, ptr sret([8 x i8]) align 8 %m0)
  %t11 = load ptr, ptr %m0, align 8
  %t12 = call i32 %t11(i32 1)
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"??$size_of@D$0A@@@YAHXZ"()
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"??$size_of@H$0A@@@YAHXZ"()
  %t17 = add nsw i32 %t15, %t16
  %t18 = call i32 @"?f@M@@QEAAHD@Z"(ptr %v77, i8 97)
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i32, ptr %v78, align 4
  %t21 = mul nsw i32 1000, %t20
  %t22 = add nsw i32 %t19, %t21
  ret i32 %t22
}

define linkonce_odr dso_local void @"?clear@?$Tree@H@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @"?visit@?$Tree@H@@QEAAXP81@EAAXHI@Z@Z"(ptr %t0, ptr @"?drop@?$Tree@H@@QEAAXHI@Z")
  ret void
}

$"?clear@?$Tree@H@@QEAAXXZ" = comdat any

define linkonce_odr dso_local ptr @"?a@S@@QEAAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?part@S@@SAHH@Z"
}

$"?a@S@@QEAAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"?b@S@@QEAAP6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?part@S@@SAHH@Z"
}

$"?b@S@@QEAAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local void @"?c@S@@QEAA?AU?$Kept@P6AHH@Z@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0?$Kept@P6AHH@Z@@QEAA@HP6AHH@Z@Z"(ptr %ret, i32 1, ptr @"?part@S@@SAHH@Z")
  ret void
}

$"?c@S@@QEAA?AU?$Kept@P6AHH@Z@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@D$0A@@@YAHXZ"() comdat {
L0:
  ret i32 50
}

$"??$size_of@D$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@H$0A@@@YAHXZ"() comdat {
L0:
  ret i32 40
}

$"??$size_of@H$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@M@@QEAAHD@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v54, align 1
  ret i32 6
}

$"?f@M@@QEAAHD@Z" = comdat any

define linkonce_odr dso_local void @"?drop@?$Tree@H@@QEAAXHI@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v67, align 4
  store i32 %a1, ptr %v68, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = load i32, ptr %v68, align 4
  %t2 = mul nsw i32 %t0, %t1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

$"?drop@?$Tree@H@@QEAAXHI@Z" = comdat any

define linkonce_odr dso_local void @"?visit@?$Tree@H@@QEAAXP81@EAAXHI@Z@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v72 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v72, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v72, align 8
  call void %t1(ptr %t0, i32 2, i32 3)
  ret void
}

$"?visit@?$Tree@H@@QEAAXP81@EAAXHI@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?part@S@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v27 = alloca i32, align 4
  store i32 %a0, ptr %v27, align 4
  ret i32 3
}

$"?part@S@@SAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Kept@P6AHH@Z@@QEAA@HP6AHH@Z@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v23, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Kept@P6AHH@Z@@QEAA@HP6AHH@Z@Z" = comdat any

