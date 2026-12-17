target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?never@@3HC" = dso_local global i32 0, align 4

define dso_local void @"?throw_bad@@YAXXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0?$Bad@H@@QEAA@H@Z"(ptr %m0, i32 1)
  call void @_CxxThrowException(ptr %m0, ptr @"_TI3?AV?$Bad@H@@")
  unreachable
}

define dso_local void @"?throw_d@@YAXXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr @"??_7Exc@@6B@", ptr %m0, align 8
  store ptr @"??_7A@@6B@", ptr %m0, align 8
  store ptr @"??_7D@@6B@", ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 1, ptr %t0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI3?AUD@@")
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %m0 = alloca [64 x i8], align 32
  %v44 = alloca ptr, align 8
  %t0 = load atomic volatile i32, ptr @"?never@@3HC" acquire, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L3, label %L4
L3:
  invoke void @"?throw_bad@@YAXXZ"()
          to label %L9 unwind label %L1
L9:
  br label %L4
L4:
  %t2 = load atomic volatile i32, ptr @"?never@@3HC" acquire, align 4
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L5, label %L6
L5:
  invoke void @"?throw_d@@YAXXZ"()
          to label %L10 unwind label %L1
L10:
  br label %L6
L6:
  br label %L2
L1:
  %cs1 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs1 [ptr @"??_R0?AUExc@@@8", i32 8, ptr %v44]
  store i32 1, ptr %m0
  catchret from %cp7 to label %L8
L8:
  %t4 = load i32, ptr %m0
  ret i32 %t4
L2:
  ret i32 42
}

define linkonce_odr dso_local void @"??1Exc@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Exc@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Exc@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Bad@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v29, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Exc@@6B@", ptr %t0, align 8
  store ptr @"??_7?$Bad@X@@6B@", ptr %t0, align 8
  store ptr @"??_7?$Bad@H@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v29, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Bad@H@@QEAA@H@Z" = comdat any

@"??_7Exc@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GExc@@UEAAPEAXI@Z", ptr @"?what@Exc@@UEBAPEBDXZ"], comdat, align 8

$"??_7Exc@@6B@" = comdat any

@"??_7?$Bad@X@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$Bad@X@@UEAAPEAXI@Z", ptr @"?what@Exc@@UEBAPEBDXZ"], comdat, align 8

$"??_7?$Bad@X@@6B@" = comdat any

@"??_7?$Bad@H@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$Bad@H@@UEAAPEAXI@Z", ptr @"?what@Exc@@UEBAPEBDXZ"], comdat, align 8

$"??_7?$Bad@H@@6B@" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GA@@UEAAPEAXI@Z", ptr @"?what@Exc@@UEBAPEBDXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GD@@UEAAPEAXI@Z", ptr @"?what@Exc@@UEBAPEBDXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GExc@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Exc@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GExc@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Bad@X@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Exc@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Bad@X@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Bad@H@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Exc@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Bad@H@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Exc@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Exc@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"?what@Exc@@UEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.0
}

$"?what@Exc@@UEBAPEBDXZ" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@.str.0 = private unnamed_addr constant [4 x i8] c"exc\00", align 1

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

define linkonce_odr dso_local ptr @"??0?$Bad@H@@QEAA@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Exc@@6B@", ptr %this, align 8
  store ptr @"??_7?$Bad@X@@6B@", ptr %this, align 8
  store ptr @"??_7?$Bad@H@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7?$Bad@H@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$Bad@H@@QEAA@AEBV0@@Z" = comdat any

define linkonce_odr dso_local void @"??1?$Bad@H@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$Bad@H@@6B@", ptr %this, align 8
  call void @"??1Exc@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1?$Bad@H@@UEAA@XZ" = comdat any

$"??_R0?AV?$Bad@H@@@8" = comdat any

@"??_R0?AV?$Bad@H@@@8" = linkonce_odr global { ptr, ptr, [14 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [14 x i8] c".?AV?$Bad@H@@\00" }, comdat

$"_CT??_R0?AV?$Bad@H@@@8??0?$Bad@H@@QEAA@AEBV0@@Z16" = comdat any

@"_CT??_R0?AV?$Bad@H@@@8??0?$Bad@H@@QEAA@AEBV0@@Z16" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV?$Bad@H@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0?$Bad@H@@QEAA@AEBV0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

define linkonce_odr dso_local ptr @"??0?$Bad@X@@IEAA@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Exc@@6B@", ptr %this, align 8
  store ptr @"??_7?$Bad@X@@6B@", ptr %this, align 8
  store ptr @"??_7?$Bad@X@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$Bad@X@@IEAA@AEBV0@@Z" = comdat any

$"??_R0?AV?$Bad@X@@@8" = comdat any

@"??_R0?AV?$Bad@X@@@8" = linkonce_odr global { ptr, ptr, [14 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [14 x i8] c".?AV?$Bad@X@@\00" }, comdat

$"_CT??_R0?AV?$Bad@X@@@8??0?$Bad@X@@IEAA@AEBV0@@Z8" = comdat any

@"_CT??_R0?AV?$Bad@X@@@8??0?$Bad@X@@IEAA@AEBV0@@Z8" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AV?$Bad@X@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0?$Bad@X@@IEAA@AEBV0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

define linkonce_odr dso_local ptr @"??0Exc@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Exc@@6B@", ptr %this, align 8
  store ptr @"??_7Exc@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Exc@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUExc@@@8" = comdat any

@"??_R0?AUExc@@@8" = linkonce_odr global { ptr, ptr, [10 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [10 x i8] c".?AUExc@@\00" }, comdat

$"_CT??_R0?AUExc@@@8??0Exc@@QEAA@AEBU0@@Z8" = comdat any

@"_CT??_R0?AUExc@@@8??0Exc@@QEAA@AEBU0@@Z8" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUExc@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Exc@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA3?AV?$Bad@H@@" = comdat any

@"_CTA3?AV?$Bad@H@@" = linkonce_odr unnamed_addr constant { i32, [3 x i32] } { i32 3, [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AV?$Bad@H@@@8??0?$Bad@H@@QEAA@AEBV0@@Z16" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AV?$Bad@X@@@8??0?$Bad@X@@IEAA@AEBV0@@Z8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUExc@@@8??0Exc@@QEAA@AEBU0@@Z8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI3?AV?$Bad@H@@" = comdat any

@"_TI3?AV?$Bad@H@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??1?$Bad@H@@UEAA@XZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA3?AV?$Bad@H@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

define linkonce_odr dso_local ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Exc@@6B@", ptr %this, align 8
  store ptr @"??_7A@@6B@", ptr %this, align 8
  store ptr @"??_7D@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7D@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0D@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1D@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7D@@6B@", ptr %this, align 8
  call void @"??1Exc@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1D@@UEAA@XZ" = comdat any

$"??_R0?AUD@@@8" = comdat any

@"??_R0?AUD@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUD@@\00" }, comdat

$"_CT??_R0?AUD@@@8??0D@@QEAA@AEBU0@@Z16" = comdat any

@"_CT??_R0?AUD@@@8??0D@@QEAA@AEBU0@@Z16" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0D@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

define linkonce_odr dso_local ptr @"??0A@@IEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Exc@@6B@", ptr %this, align 8
  store ptr @"??_7A@@6B@", ptr %this, align 8
  store ptr @"??_7A@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0A@@IEAA@AEBU0@@Z" = comdat any

$"??_R0?AUA@@@8" = comdat any

@"??_R0?AUA@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUA@@\00" }, comdat

$"_CT??_R0?AUA@@@8??0A@@IEAA@AEBU0@@Z8" = comdat any

@"_CT??_R0?AUA@@@8??0A@@IEAA@AEBU0@@Z8" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0A@@IEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA3?AUD@@" = comdat any

@"_CTA3?AUD@@" = linkonce_odr unnamed_addr constant { i32, [3 x i32] } { i32 3, [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUD@@@8??0D@@QEAA@AEBU0@@Z16" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUA@@@8??0A@@IEAA@AEBU0@@Z8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUExc@@@8??0Exc@@QEAA@AEBU0@@Z8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI3?AUD@@" = comdat any

@"_TI3?AUD@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??1D@@UEAA@XZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA3?AUD@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

