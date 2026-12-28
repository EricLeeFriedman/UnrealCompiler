target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?twice@@YAHH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$through_member@P8M@@EAAHH@Z@@YAHXZ"()
  %t1 = call i32 @"??$through_pointer@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr @"?twice@@YAHH@Z")
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define linkonce_odr dso_local i32 @"??$through_member@P8M@@EAAHH@Z@@YAHXZ"() comdat {
L0:
  %v21 = alloca [4 x i8], align 4
  %v22 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 4, i1 false)
  store i32 1, ptr %v21, align 4
  store ptr @"?get@M@@QEAAHH@Z", ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 %t0(ptr %v21, i32 2)
  ret i32 %t1
}

$"??$through_member@P8M@@EAAHH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$through_pointer@P6AHH@Z@@YAHP6AHH@Z@Z"(ptr %a0) comdat {
L0:
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = call i32 %t0(i32 3)
  ret i32 %t1
}

$"??$through_pointer@P6AHH@Z@@YAHP6AHH@Z@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@M@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v14, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?get@M@@QEAAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

