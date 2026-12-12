target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?Get@?$B@UImpl@@@@SAP6AHH@ZXZ"()
  %t1 = call i32 %t0(i32 5)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"?Get@?$B@UImpl@@@@SAP6AHH@ZXZ"() comdat {
L0:
  ret ptr @"??$Default@$03$1?Deserialize@Impl@@SAHH@Z$1?FreeDynamicState@2@SAXAEAUCtx@@AEBUFreeArgs@@@Z@@YAHH@Z"
}

$"?Get@?$B@UImpl@@@@SAP6AHH@ZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$Default@$03$1?Deserialize@Impl@@SAHH@Z$1?FreeDynamicState@2@SAXAEAUCtx@@AEBUFreeArgs@@@Z@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v40 = alloca i32, align 4
  %v43 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v40, align 4
  call void @"?FreeDynamicState@Impl@@SAXAEAUCtx@@AEBUFreeArgs@@@Z"(ptr %v43, ptr %v44)
  %t0 = load i32, ptr %v40, align 4
  %t1 = call i32 @"?Deserialize@Impl@@SAHH@Z"(i32 %t0)
  %t2 = mul nsw i32 %t1, 3
  %t3 = add i32 %t2, 4
  ret i32 %t3
}

$"??$Default@$03$1?Deserialize@Impl@@SAHH@Z$1?FreeDynamicState@2@SAXAEAUCtx@@AEBUFreeArgs@@@Z@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"?FreeDynamicState@Impl@@SAXAEAUCtx@@AEBUFreeArgs@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  ret void
}

$"?FreeDynamicState@Impl@@SAXAEAUCtx@@AEBUFreeArgs@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Deserialize@Impl@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

$"?Deserialize@Impl@@SAHH@Z" = comdat any

