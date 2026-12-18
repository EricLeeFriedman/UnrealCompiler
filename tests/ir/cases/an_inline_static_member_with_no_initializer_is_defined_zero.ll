target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?Set@FSerializer@Net@UE@@SAXHI@Z"(i32 1, i32 6)
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?Changemasks@FSerializer@Net@UE@@2PAIA", i64 %t1
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr @"?Count@FSerializer@Net@UE@@2HA", align 4
  %t5 = add nsw i32 %t3, %t4
  %t6 = load ptr, ptr @"?Last@FSerializer@Net@UE@@2PEAHEA", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define linkonce_odr dso_local void @"?Set@FSerializer@Net@UE@@SAXHI@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  store i32 %a1, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = load i32, ptr %v23, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr @"?Changemasks@FSerializer@Net@UE@@2PAIA", i64 %t3
  store i32 %t0, ptr %t4, align 4
  %t5 = load i32, ptr @"?Count@FSerializer@Net@UE@@2HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?Count@FSerializer@Net@UE@@2HA", align 4
  store ptr @"?Count@FSerializer@Net@UE@@2HA", ptr @"?Last@FSerializer@Net@UE@@2PEAHEA", align 8
  ret void
}

$"?Set@FSerializer@Net@UE@@SAXHI@Z" = comdat any

$"?Changemasks@FSerializer@Net@UE@@2PAIA" = comdat any

@"?Changemasks@FSerializer@Net@UE@@2PAIA" = linkonce_odr dso_local global [3 x i32] zeroinitializer, comdat, align 4

$"?Count@FSerializer@Net@UE@@2HA" = comdat any

@"?Count@FSerializer@Net@UE@@2HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

$"?Last@FSerializer@Net@UE@@2PEAHEA" = comdat any

@"?Last@FSerializer@Net@UE@@2PEAHEA" = linkonce_odr dso_local global ptr zeroinitializer, comdat, align 8

