target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?set@C@@SAXPEBH@Z"(ptr @"static.32.0")
  %t0 = call ptr @"?get@C@@SAPEBHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?get@?$State@$02@@SAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr @"?StaticResource@?$State@$03@@2U?$Res@$03@@A", align 4
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define linkonce_odr dso_local void @"?set@C@@SAXPEBH@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = load ptr, ptr %v15, align 8
  store ptr %t0, ptr @"?Current@C@@2PEBHEB", align 8
  ret void
}

$"?set@C@@SAXPEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@C@@SAPEBHXZ"() comdat {
L0:
  %t0 = load ptr, ptr @"?Current@C@@2PEBHEB", align 8
  ret ptr %t0
}

$"?get@C@@SAPEBHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$State@$02@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?StaticResource@?$State@$02@@2U?$Res@$02@@A", align 4
  ret i32 %t0
}

$"?get@?$State@$02@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Res@$03@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = mul nsw i32 4, 2
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Res@$03@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Res@$02@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = mul nsw i32 3, 2
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Res@$02@@QEAA@XZ" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?StaticResource@?$State@$03@@2U?$Res@$03@@A@@YAXXZ", ptr @"?StaticResource@?$State@$03@@2U?$Res@$03@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?StaticResource@?$State@$02@@2U?$Res@$02@@A@@YAXXZ", ptr @"?StaticResource@?$State@$02@@2U?$Res@$02@@A" }]

@llvm.used = appending global [2 x ptr] [ptr @"?StaticResource@?$State@$03@@2U?$Res@$03@@A", ptr @"?StaticResource@?$State@$02@@2U?$Res@$02@@A"], section "llvm.metadata"

@"static.32.0" = internal global i32 5, align 4

define linkonce_odr dso_local void @"??__E?StaticResource@?$State@$03@@2U?$Res@$03@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0?$Res@$03@@QEAA@XZ"(ptr @"?StaticResource@?$State@$03@@2U?$Res@$03@@A")
  ret void
}

$"??__E?StaticResource@?$State@$03@@2U?$Res@$03@@A@@YAXXZ" = comdat any

$"?StaticResource@?$State@$03@@2U?$Res@$03@@A" = comdat any

@"?StaticResource@?$State@$03@@2U?$Res@$03@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?Current@C@@2PEBHEB" = comdat any

@"?Current@C@@2PEBHEB" = linkonce_odr dso_local global [8 x i8] c"\00\00\00\00\00\00\00\00", comdat, align 8

define linkonce_odr dso_local void @"??__E?StaticResource@?$State@$02@@2U?$Res@$02@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0?$Res@$02@@QEAA@XZ"(ptr @"?StaticResource@?$State@$02@@2U?$Res@$02@@A")
  ret void
}

$"??__E?StaticResource@?$State@$02@@2U?$Res@$02@@A@@YAXXZ" = comdat any

$"?StaticResource@?$State@$02@@2U?$Res@$02@@A" = comdat any

@"?StaticResource@?$State@$02@@2U?$Res@$02@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

