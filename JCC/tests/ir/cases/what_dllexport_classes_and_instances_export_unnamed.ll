target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?sd@?$N@H@@2HA" = comdat any

@"?sd@?$N@H@@2HA" = weak_odr dso_local dllexport global i32 2, comdat, align 4

define weak_odr dso_local dllexport i32 @"?inl@?$N@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?inl@?$N@H@@QEAAHXZ" = comdat any

define weak_odr dso_local dllexport void @"??1?$N@H@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$N@H@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$N@H@@UEAA@XZ" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [1 x i8], align 1
  %t0 = load i32, ptr @"?made@K@@2UM@@A", align 4
  %t1 = call i32 @"?get@?$B@H@@QEAAHXZ"(ptr %v49)
  %t2 = add nsw i32 %t0, %t1
  %t3 = add nsw i32 %t2, 5
  ret i32 %t3
}

define weak_odr dso_local dllexport ptr @"??4K@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4K@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4K@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4K@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$N@H@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$N@H@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$N@H@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$N@H@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$N@H@@6B@", ptr %this, align 8
  store ptr @"??_7?$N@H@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$N@H@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$N@H@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4?$N@H@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0M@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport i32 @"?get@?$B@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?bi@?$B@H@@2HA", align 4
  ret i32 %t0
}

$"?get@?$B@H@@QEAAHXZ" = comdat any

define weak_odr dso_local dllexport i32 @"?a@?$W@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?a@?$W@H@@QEAAHXZ" = comdat any

@"??_7?$N@H@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [1 x ptr] [ptr @"??_G?$N@H@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$N@H@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$N@H@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$N@H@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$N@H@@UEAAPEAXI@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$W@H@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4?$W@H@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$W@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4?$W@H@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$B@H@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4?$B@H@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$B@H@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4?$B@H@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?made@K@@2UM@@A@@YAXXZ", ptr @"?made@K@@2UM@@A" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?sm@?$W@H@@2UM@@A@@YAXXZ", ptr @"?sm@?$W@H@@2UM@@A" }]

@llvm.used = appending global [2 x ptr] [ptr @"?made@K@@2UM@@A", ptr @"?sm@?$W@H@@2UM@@A"], section "llvm.metadata"

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

define linkonce_odr dso_local void @"??__E?made@K@@2UM@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0M@@QEAA@XZ"(ptr @"?made@K@@2UM@@A")
  ret void
}

$"??__E?made@K@@2UM@@A@@YAXXZ" = comdat any

$"?made@K@@2UM@@A" = comdat any

@"?made@K@@2UM@@A" = weak_odr dso_local dllexport global [4 x i8] zeroinitializer, comdat, align 4

$"?sd@?$W@H@@2HA" = comdat any

@"?sd@?$W@H@@2HA" = weak_odr dso_local dllexport global [4 x i8] c"\08\00\00\00", comdat, align 4

define linkonce_odr dso_local void @"??__E?sm@?$W@H@@2UM@@A@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"??0M@@QEAA@XZ"(ptr @"?sm@?$W@H@@2UM@@A")
  ret void
}

$"??__E?sm@?$W@H@@2UM@@A@@YAXXZ" = comdat any

$"?sm@?$W@H@@2UM@@A" = comdat any

@"?sm@?$W@H@@2UM@@A" = weak_odr dso_local dllexport global [4 x i8] zeroinitializer, comdat, align 4

$"?arr@?$B@H@@2PAHA" = comdat any

@"?arr@?$B@H@@2PAHA" = weak_odr dso_local dllexport global [12 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00", comdat, align 4

$"?bi@?$B@H@@2HA" = comdat any

@"?bi@?$B@H@@2HA" = weak_odr dso_local dllexport global i32 4, comdat, align 4

$"?k@?$B@H@@2HB" = comdat any

@"?k@?$B@H@@2HB" = weak_odr dso_local dllexport constant i32 5, comdat, align 4

