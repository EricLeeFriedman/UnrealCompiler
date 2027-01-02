target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca i32, align 4
  %v28 = alloca [1 x i8], align 1
  %v29 = alloca i32, align 4
  %t0 = call i32 @"?use@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"?use@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v27, align 4
  %t4 = call i32 @"?go@S@@QEAAHXZ"(ptr %v28)
  %t5 = mul nsw i32 %t4, 10
  %t6 = call i32 @"?go@S@@QEAAHXZ"(ptr %v28)
  %t7 = add nsw i32 %t5, %t6
  store i32 %t7, ptr %v29, align 4
  %t8 = load i32, ptr %v27, align 4
  %t9 = icmp eq i32 %t8, 12
  br i1 %t9, label %L1, label %L2
L1:
  %t10 = load i32, ptr %v29, align 4
  %t11 = icmp eq i32 %t10, 12
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  br i1 %t12, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t13 = phi i32 [ 0, %L3 ], [ 1, %L4 ]
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?use@@YAHXZ"() comdat {
L0:
  %v19 = alloca i32, align 4
  store i32 0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = call i32 @"??$count@W4<unnamed-enum-A>@?1??use@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??use@@YAHXZ@@Z"(i32 %t0)
  ret i32 %t1
}

$"?use@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?go@S@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = call i32 @"??$count@W4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@@YAHW4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@Z"(i32 %t0)
  ret i32 %t1
}

$"?go@S@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$count@W4<unnamed-enum-A>@?1??use@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??use@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?c@?1???$count@W4<unnamed-enum-A>@?1??use@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??use@@YAHXZ@@Z@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?c@?1???$count@W4<unnamed-enum-A>@?1??use@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??use@@YAHXZ@@Z@4HA", align 4
  %t2 = load i32, ptr @"?c@?1???$count@W4<unnamed-enum-A>@?1??use@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??use@@YAHXZ@@Z@4HA", align 4
  ret i32 %t2
}

$"??$count@W4<unnamed-enum-A>@?1??use@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??use@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count@W4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@@YAHW4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?c@?1???$count@W4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@@YAHW4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@Z@4HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?c@?1???$count@W4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@@YAHW4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@Z@4HA", align 4
  %t2 = load i32, ptr @"?c@?1???$count@W4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@@YAHW4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@Z@4HA", align 4
  ret i32 %t2
}

$"??$count@W4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@@YAHW4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@Z" = comdat any

$"?c@?1???$count@W4<unnamed-enum-A>@?1??use@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??use@@YAHXZ@@Z@4HA" = comdat any

@"?c@?1???$count@W4<unnamed-enum-A>@?1??use@@YAHXZ@@@YAHW4<unnamed-enum-A>@?1??use@@YAHXZ@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?c@?1???$count@W4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@@YAHW4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@Z@4HA" = comdat any

@"?c@?1???$count@W4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@@YAHW4<unnamed-enum-B>@?1??go@S@@QEAAHXZ@@Z@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

