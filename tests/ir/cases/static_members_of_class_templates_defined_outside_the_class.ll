target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Min@?$Box@D@@2HB" = comdat any

@"?Min@?$Box@D@@2HB" = weak_odr dso_local constant i32 9, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Min@?$Box@N@@2HB", align 4
  %t1 = load i32, ptr @"?Count@?$Box@N@@2HA", align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = load i32, ptr @"?Undetermined@?$Box@N@@2ULabel@@B", align 4
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load i32, ptr @"?Min@?$Box@D@@2HB", align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr @"?Undetermined@?$Box@M@@2ULabel@@B", align 4
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

$"?Min@?$Box@M@@2HB" = comdat any

@"?Min@?$Box@M@@2HB" = weak_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"?Count@?$Box@M@@2HA" = comdat any

@"?Count@?$Box@M@@2HA" = weak_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

define linkonce_odr dso_local void @"??__E?Undetermined@?$Box@M@@2ULabel@@B@@YAXXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  %t1 = add nsw i32 7, %t0
  %t2 = call ptr @"??0Label@@QEAA@H@Z"(ptr @"?Undetermined@?$Box@M@@2ULabel@@B", i32 %t1)
  ret void
}

$"??__E?Undetermined@?$Box@M@@2ULabel@@B@@YAXXZ" = comdat any

$"?Undetermined@?$Box@M@@2ULabel@@B" = comdat any

@"?Undetermined@?$Box@M@@2ULabel@@B" = weak_odr dso_local dllexport global [4 x i8] zeroinitializer, comdat, align 4

define linkonce_odr dso_local ptr @"??0Label@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Label@@QEAA@H@Z" = comdat any

$"?Min@?$Box@N@@2HB" = comdat any

@"?Min@?$Box@N@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\03\00\00\00", comdat, align 4

$"?Count@?$Box@N@@2HA" = comdat any

@"?Count@?$Box@N@@2HA" = linkonce_odr dso_local global [4 x i8] c"\04\00\00\00", comdat, align 4

define linkonce_odr dso_local void @"??__E?Undetermined@?$Box@N@@2ULabel@@B@@YAXXZ"() comdat {
L0:
  %t0 = trunc i64 8 to i32
  %t1 = add nsw i32 7, %t0
  %t2 = call ptr @"??0Label@@QEAA@H@Z"(ptr @"?Undetermined@?$Box@N@@2ULabel@@B", i32 %t1)
  ret void
}

$"??__E?Undetermined@?$Box@N@@2ULabel@@B@@YAXXZ" = comdat any

$"?Undetermined@?$Box@N@@2ULabel@@B" = comdat any

@"?Undetermined@?$Box@N@@2ULabel@@B" = linkonce_odr dso_local dllexport global [4 x i8] zeroinitializer, comdat, align 4

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?Undetermined@?$Box@M@@2ULabel@@B@@YAXXZ", ptr @"?Undetermined@?$Box@M@@2ULabel@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?Undetermined@?$Box@N@@2ULabel@@B@@YAXXZ", ptr @"?Undetermined@?$Box@N@@2ULabel@@B" }]

