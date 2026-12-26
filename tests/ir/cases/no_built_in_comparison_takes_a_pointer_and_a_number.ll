target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [1 x i8], align 1
  store i32 0, ptr @"?h@@3IA", align 4
  store i32 8, ptr %v27, align 4
  %t0 = call double @"??BC1@@QEBANXZ"(ptr %v28)
  %t1 = fptosi double %t0 to i32
  %t2 = call zeroext i1 @"??8@YA_NAEBUC0@@H@Z"(ptr %v27, i32 %t1)
  %t3 = zext i1 %t2 to i32
  call void @"?note@@YAXH@Z"(i32 %t3)
  %t4 = call double @"??BC1@@QEBANXZ"(ptr %v28)
  %t5 = fptosi double %t4 to i32
  %t6 = call zeroext i1 @"??8@YA_NAEBUC0@@H@Z"(ptr %v27, i32 %t5)
  %t7 = xor i1 %t6, true
  %t8 = zext i1 %t7 to i32
  call void @"?note@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr @"?h@@3IA", align 4
  %t10 = urem i32 %t9, 100000007
  ret i32 %t10
}

define linkonce_odr dso_local double @"??BC1@@QEBANXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 122)
  ret double 0x4021000000000000
}

$"??BC1@@QEBANXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8@YA_NAEBUC0@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  call void @"?note@@YAXH@Z"(i32 51)
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = icmp eq i32 %t1, %t2
  ret i1 %t3
}

$"??8@YA_NAEBUC0@@H@Z" = comdat any

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 131
  %t2 = load i32, ptr %v12, align 4
  %t3 = add i32 %t1, %t2
  %t4 = add i32 %t3, 1
  store i32 %t4, ptr @"?h@@3IA", align 4
  ret void
}

