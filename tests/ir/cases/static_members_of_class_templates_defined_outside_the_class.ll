target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?Min@?$Box@D@@2HB" = comdat any

@"?Min@?$Box@D@@2HB" = weak_odr dso_local constant i32 9, comdat, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?Count@?$Box@N@@2HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 3, %t1
  %t3 = load i32, ptr @"?Undetermined@?$Box@N@@2ULabel@@B", align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = mul nsw i32 9, 1000
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr @"?Undetermined@?$Box@M@@2ULabel@@B", align 4
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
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

