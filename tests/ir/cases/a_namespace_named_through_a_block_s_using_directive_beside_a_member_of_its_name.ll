target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Everything@FlushState@M@UE@@3W4E@23@A" = dso_local global i32 7, align 4

define dso_local i32 @"?Go@Runner@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?Everything@FlushState@M@UE@@3W4E@23@A", align 4
  %t1 = call i32 @"??UM@UE@@YA?AW4E@01@W4201@0@Z"(i32 1, i32 4)
  %t2 = call i32 @"??SM@UE@@YA?AW4E@01@W4201@@Z"(i32 %t1)
  %t3 = call i32 @"??IM@UE@@YA?AW4E@01@W4201@0@Z"(i32 %t0, i32 %t2)
  store i32 %t3, ptr %v35, align 4
  %t4 = load i32, ptr @"?Everything@FlushState@M@UE@@3W4E@23@A", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load i32, ptr %v35, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [4 x i8], align 4
  store i32 2, ptr %v37, align 4
  %t0 = call i32 @"?Go@Runner@@QEAAHXZ"(ptr %v37)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??UM@UE@@YA?AW4E@01@W4201@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v17 = alloca i32, align 4
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  store i32 %a1, ptr %v18, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = load i32, ptr %v18, align 4
  %t2 = or i32 %t0, %t1
  ret i32 %t2
}

$"??UM@UE@@YA?AW4E@01@W4201@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??SM@UE@@YA?AW4E@01@W4201@@Z"(i32 %a0) comdat {
L0:
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = xor i32 %t0, -1
  ret i32 %t1
}

$"??SM@UE@@YA?AW4E@01@W4201@@Z" = comdat any

define linkonce_odr dso_local i32 @"??IM@UE@@YA?AW4E@01@W4201@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v20 = alloca i32, align 4
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  store i32 %a1, ptr %v21, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = load i32, ptr %v21, align 4
  %t2 = and i32 %t0, %t1
  ret i32 %t2
}

$"??IM@UE@@YA?AW4E@01@W4201@0@Z" = comdat any

