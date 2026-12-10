target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?checked@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v28, align 4
  store i32 %t2, ptr %m0, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI1H")
  unreachable
L2:
  %t3 = load i32, ptr %v28, align 4
  ret i32 %t3
}

define dso_local i32 @"?classed@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 1, ptr %m0, align 4
  %t2 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 4, i1 false)
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t3, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI3?AUC@@")
  unreachable
L2:
  %t4 = load i32, ptr %v30, align 4
  %t5 = add nsw i32 %t4, 1
  ret i32 %t5
}

define dso_local i32 @"?pointed@@YAHPEAH@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 100
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v32, align 8
  store ptr %t3, ptr %m0, align 8
  call void @_CxxThrowException(ptr %m0, ptr @"_TI2PEAH")
  unreachable
L2:
  %t4 = load ptr, ptr %v32, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 2
  ret i32 %t6
}

define dso_local i32 @"?copied@@YAHAEBUC@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t2, 100
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v34, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %t4, i64 4, i1 false)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  %t6 = getelementptr inbounds i8, ptr %t4, i64 4
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %m0, i64 8
  %t9 = getelementptr inbounds i8, ptr %t4, i64 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t8, align 4
  call void @_CxxThrowException(ptr %m0, ptr @"_TI3?AUC@@")
  unreachable
L2:
  %t11 = load ptr, ptr %v34, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load i32, ptr %t12, align 4
  ret i32 %t13
}

define dso_local i32 @"?virtually@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0Derived@@QEAA@XZ"(ptr %m0)
  call void @_CxxThrowException(ptr %m0, ptr @"_TI2?AUDerived@@")
  unreachable
L2:
  %t3 = load i32, ptr %v36, align 4
  %t4 = add nsw i32 %t3, 3
  ret i32 %t4
}

define dso_local void @"?again@@YAXH@Z"(i32 %a0) {
L0:
  %v38 = alloca i32, align 4
  store i32 %a0, ptr %v38, align 4
  %t0 = load i32, ptr %v38, align 4
  %t1 = icmp sgt i32 %t0, 100
  br i1 %t1, label %L1, label %L2
L1:
  call void @_CxxThrowException(ptr null, ptr null)
  unreachable
L2:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca [12 x i8], align 4
  store i32 4, ptr %v41, align 4
  store i32 1, ptr %v42, align 4
  %t0 = getelementptr inbounds i8, ptr %v42, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v42, i64 8
  store i32 3, ptr %t1, align 4
  call void @"?again@@YAXH@Z"(i32 1)
  %t2 = call i32 @"?checked@@YAHH@Z"(i32 1)
  %t3 = call i32 @"?classed@@YAHH@Z"(i32 2)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?pointed@@YAHPEAH@Z"(ptr %v41)
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"?copied@@YAHAEBUC@@@Z"(ptr %v42)
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"?virtually@@YAHH@Z"(i32 5)
  %t10 = add nsw i32 %t8, %t9
  %t11 = getelementptr inbounds i8, ptr %v42, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t11)
  ret i32 %t10
}

define linkonce_odr dso_local void @"??1B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Base@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Base@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 1, ptr %t1, align 4
  store ptr @"??_7Derived@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Derived@@QEAA@XZ" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GBase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GDerived@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDerived@@UEAAPEAXI@Z" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_R0H@8" = comdat any

@"??_R0H@8" = linkonce_odr global { ptr, ptr, [3 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [3 x i8] c".H\00" }, comdat

$"_CT??_R0H@84" = comdat any

@"_CT??_R0H@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0H@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA1H" = comdat any

@"_CTA1H" = linkonce_odr unnamed_addr constant { i32, [1 x i32] } { i32 1, [1 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0H@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI1H" = comdat any

@"_TI1H" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA1H" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

define linkonce_odr dso_local void @"??1C@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 4
  call void @"??1B@@QEAA@XZ"(ptr %t0)
  ret void
}

$"??1C@@QEAA@XZ" = comdat any

$"??_R0?AUC@@@8" = comdat any

@"??_R0?AUC@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUC@@\00" }, comdat

$"_CT??_R0?AUC@@@812" = comdat any

@"_CT??_R0?AUC@@@812" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUC@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 12, i32 0 }, section ".xdata", comdat

$"??_R0?AUA@@@8" = comdat any

@"??_R0?AUA@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUA@@\00" }, comdat

$"_CT??_R0?AUA@@@84" = comdat any

@"_CT??_R0?AUA@@@84" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"??_R0?AUB@@@8" = comdat any

@"??_R0?AUB@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUB@@\00" }, comdat

$"_CT??_R0?AUB@@@844" = comdat any

@"_CT??_R0?AUB@@@844" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 4, i32 -1, i32 0, i32 4, i32 0 }, section ".xdata", comdat

$"_CTA3?AUC@@" = comdat any

@"_CTA3?AUC@@" = linkonce_odr unnamed_addr constant { i32, [3 x i32] } { i32 3, [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUC@@@812" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUA@@@84" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUB@@@844" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI3?AUC@@" = comdat any

@"_TI3?AUC@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??1C@@QEAA@XZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA3?AUC@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_R0PEAH@8" = comdat any

@"??_R0PEAH@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAH\00" }, comdat

$"_CT??_R0PEAH@88" = comdat any

@"_CT??_R0PEAH@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAH@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"??_R0PEAX@8" = comdat any

@"??_R0PEAX@8" = linkonce_odr global { ptr, ptr, [6 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [6 x i8] c".PEAX\00" }, comdat

$"_CT??_R0PEAX@88" = comdat any

@"_CT??_R0PEAX@88" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0PEAX@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 8, i32 0 }, section ".xdata", comdat

$"_CTA2PEAH" = comdat any

@"_CTA2PEAH" = linkonce_odr unnamed_addr constant { i32, [2 x i32] } { i32 2, [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAH@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0PEAX@88" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI2PEAH" = comdat any

@"_TI2PEAH" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA2PEAH" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

define linkonce_odr dso_local ptr @"??0Derived@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7Derived@@6B@", ptr %this, align 8
  store ptr @"??_7Derived@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Derived@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Derived@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Derived@@6B@", ptr %this, align 8
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1Derived@@UEAA@XZ" = comdat any

$"??_R0?AUDerived@@@8" = comdat any

@"??_R0?AUDerived@@@8" = linkonce_odr global { ptr, ptr, [14 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [14 x i8] c".?AUDerived@@\00" }, comdat

$"_CT??_R0?AUDerived@@@8??0Derived@@QEAA@AEBU0@@Z16" = comdat any

@"_CT??_R0?AUDerived@@@8??0Derived@@QEAA@AEBU0@@Z16" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUDerived@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Derived@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

define linkonce_odr dso_local ptr @"??0Base@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Base@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUBase@@@8" = comdat any

@"??_R0?AUBase@@@8" = linkonce_odr global { ptr, ptr, [11 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [11 x i8] c".?AUBase@@\00" }, comdat

$"_CT??_R0?AUBase@@@8??0Base@@QEAA@AEBU0@@Z16" = comdat any

@"_CT??_R0?AUBase@@@8??0Base@@QEAA@AEBU0@@Z16" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUBase@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0Base@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA2?AUDerived@@" = comdat any

@"_CTA2?AUDerived@@" = linkonce_odr unnamed_addr constant { i32, [2 x i32] } { i32 2, [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUDerived@@@8??0Derived@@QEAA@AEBU0@@Z16" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUBase@@@8??0Base@@QEAA@AEBU0@@Z16" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI2?AUDerived@@" = comdat any

@"_TI2?AUDerived@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??1Derived@@UEAA@XZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA2?AUDerived@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

