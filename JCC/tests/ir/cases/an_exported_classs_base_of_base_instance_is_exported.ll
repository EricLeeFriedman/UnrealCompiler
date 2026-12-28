target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local dllexport ptr @"??0Impl@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$Commands@UImpl@@@@6B@", ptr %t0, align 8
  store ptr @"??_7?$ToolCommands@UImpl@@@@6B@", ptr %t0, align 8
  store ptr @"??_7Impl@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [8 x i8], align 8
  %v31 = alloca ptr, align 8
  %t0 = call ptr @"??0Impl@@QEAA@XZ"(ptr %v30)
  store ptr %v30, ptr %v31, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 1
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t1)
  %t6 = call i32 @"?Register@?$Commands@UImpl@@@@SAHXZ"()
  %t7 = add nsw i32 %t5, %t6
  %t8 = call i32 @"?Get@?$Commands@UImpl@@@@QEAAHXZ"(ptr %v30)
  %t9 = add nsw i32 %t7, %t8
  call void @"??1?$Commands@UImpl@@@@UEAA@XZ"(ptr %v30)
  ret i32 %t9
}

define weak_odr dso_local dllexport ptr @"??0Impl@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$Commands@UImpl@@@@6B@", ptr %this, align 8
  store ptr @"??_7?$ToolCommands@UImpl@@@@6B@", ptr %this, align 8
  store ptr @"??_7Impl@@6B@", ptr %this, align 8
  store ptr @"??_7Impl@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Impl@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0Impl@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$Commands@UImpl@@@@6B@", ptr %this, align 8
  store ptr @"??_7?$ToolCommands@UImpl@@@@6B@", ptr %this, align 8
  store ptr @"??_7Impl@@6B@", ptr %this, align 8
  store ptr @"??_7Impl@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Impl@@QEAA@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Impl@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4Impl@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Impl@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4Impl@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??1Impl@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Impl@@6B@", ptr %this, align 8
  call void @"??1?$Commands@UImpl@@@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1Impl@@UEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$ToolCommands@UImpl@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$Commands@UImpl@@@@6B@", ptr %this, align 8
  store ptr @"??_7?$ToolCommands@UImpl@@@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$ToolCommands@UImpl@@@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$ToolCommands@UImpl@@@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$Commands@UImpl@@@@6B@", ptr %this, align 8
  store ptr @"??_7?$ToolCommands@UImpl@@@@6B@", ptr %this, align 8
  store ptr @"??_7?$ToolCommands@UImpl@@@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$ToolCommands@UImpl@@@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$ToolCommands@UImpl@@@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$Commands@UImpl@@@@6B@", ptr %this, align 8
  store ptr @"??_7?$ToolCommands@UImpl@@@@6B@", ptr %this, align 8
  store ptr @"??_7?$ToolCommands@UImpl@@@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$ToolCommands@UImpl@@@@QEAA@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$ToolCommands@UImpl@@@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4?$ToolCommands@UImpl@@@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$ToolCommands@UImpl@@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4?$ToolCommands@UImpl@@@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??1?$ToolCommands@UImpl@@@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$ToolCommands@UImpl@@@@6B@", ptr %this, align 8
  call void @"??1?$Commands@UImpl@@@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1?$ToolCommands@UImpl@@@@UEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Commands@UImpl@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$Commands@UImpl@@@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$Commands@UImpl@@@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Commands@UImpl@@@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$Commands@UImpl@@@@6B@", ptr %this, align 8
  store ptr @"??_7?$Commands@UImpl@@@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$Commands@UImpl@@@@QEAA@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Commands@UImpl@@@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr %this
}

$"??4?$Commands@UImpl@@@@QEAAAEAU0@AEBU0@@Z" = comdat any

define weak_odr dso_local dllexport i32 @"?Register@?$Commands@UImpl@@@@SAHXZ"() comdat {
L0:
  ret i32 10
}

$"?Register@?$Commands@UImpl@@@@SAHXZ" = comdat any

define weak_odr dso_local dllexport i32 @"?Get@?$Commands@UImpl@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 100
}

$"?Get@?$Commands@UImpl@@@@QEAAHXZ" = comdat any

define weak_odr dso_local dllexport void @"??1?$Commands@UImpl@@@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$Commands@UImpl@@@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$Commands@UImpl@@@@UEAA@XZ" = comdat any

define weak_odr dso_local dllexport i32 @"?Reg@?$ToolCommands@UImpl@@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?Reg@?$ToolCommands@UImpl@@@@UEAAHXZ" = comdat any

define weak_odr dso_local dllexport i32 @"?Find@?$ToolCommands@UImpl@@@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1000
}

$"?Find@?$ToolCommands@UImpl@@@@QEAAHXZ" = comdat any

define weak_odr dso_local dllexport i32 @"?Reg@?$Commands@UImpl@@@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?Reg@?$Commands@UImpl@@@@UEAAHXZ" = comdat any

@"??_7?$Commands@UImpl@@@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [2 x ptr] [ptr @"??_G?$Commands@UImpl@@@@UEAAPEAXI@Z", ptr @"?Reg@?$Commands@UImpl@@@@UEAAHXZ"], comdat, align 8

$"??_7?$Commands@UImpl@@@@6B@" = comdat any

@"??_7?$ToolCommands@UImpl@@@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [2 x ptr] [ptr @"??_G?$ToolCommands@UImpl@@@@UEAAPEAXI@Z", ptr @"?Reg@?$ToolCommands@UImpl@@@@UEAAHXZ"], comdat, align 8

$"??_7?$ToolCommands@UImpl@@@@6B@" = comdat any

@"??_7Impl@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [2 x ptr] [ptr @"??_GImpl@@UEAAPEAXI@Z", ptr @"?Reg@?$ToolCommands@UImpl@@@@UEAAHXZ"], comdat, align 8

$"??_7Impl@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Commands@UImpl@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$Commands@UImpl@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Commands@UImpl@@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$ToolCommands@UImpl@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$Commands@UImpl@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$ToolCommands@UImpl@@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GImpl@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$Commands@UImpl@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GImpl@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

