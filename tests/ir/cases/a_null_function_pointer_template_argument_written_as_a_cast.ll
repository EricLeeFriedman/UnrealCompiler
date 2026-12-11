target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call ptr @"?get@?$B_@UImpl@@$00@@SAP6AHXZXZ"()
  %t1 = call i32 %t0()
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"?get@?$B_@UImpl@@$0A@@@SAP6AHXZXZ"()
  %t4 = call i32 %t3()
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"?get@?$B_@UImpl@@$00@@SAP6AHXZXZ"() comdat {
L0:
  ret ptr @"??$go@$01$1?Bump@Impl@@SAXAEAH@Z@@YAHXZ"
}

$"?get@?$B_@UImpl@@$00@@SAP6AHXZXZ" = comdat any

define linkonce_odr dso_local ptr @"?get@?$B_@UImpl@@$0A@@@SAP6AHXZXZ"() comdat {
L0:
  ret ptr @"??$go@$00$0A@@@YAHXZ"
}

$"?get@?$B_@UImpl@@$0A@@@SAP6AHXZXZ" = comdat any

define linkonce_odr dso_local i32 @"??$go@$01$1?Bump@Impl@@SAXAEAH@Z@@YAHXZ"() comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 2, ptr %v22, align 4
  %t0 = icmp ne ptr @"?Bump@Impl@@SAXAEAH@Z", null
  br i1 %t0, label %L1, label %L2
L1:
  call void @"?Bump@Impl@@SAXAEAH@Z"(ptr %v22)
  br label %L2
L2:
  %t1 = load i32, ptr %v22, align 4
  ret i32 %t1
}

$"??$go@$01$1?Bump@Impl@@SAXAEAH@Z@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$go@$00$0A@@@YAHXZ"() comdat {
L0:
  %v22 = alloca i32, align 4
  store i32 1, ptr %v22, align 4
  %t0 = icmp ne ptr null, null
  br i1 %t0, label %L1, label %L2
L1:
  call void null(ptr %v22)
  br label %L2
L2:
  %t1 = load i32, ptr %v22, align 4
  ret i32 %t1
}

$"??$go@$00$0A@@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"?Bump@Impl@@SAXAEAH@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr %t0, align 4
  ret void
}

$"?Bump@Impl@@SAXAEAH@Z" = comdat any

