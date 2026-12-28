target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?order@@3IA" = dso_local global i32 0, align 4

define dso_local void @"?toss@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [32 x i8], align 8
  %m1 = alloca [56 x i8], align 8
  %v27 = alloca i32, align 4
  %v29 = alloca [32 x i8], align 8
  %v30 = alloca [56 x i8], align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call ptr @"??0B@@QEAA@XZ"(ptr %v29, i32 1)
  %t3 = getelementptr inbounds i8, ptr %v29, i64 8
  store i32 5, ptr %t3, align 4
  %t4 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %m0, ptr %v29, i32 1)
  call void @_CxxThrowException(ptr %m0, ptr @"_TI2?AUB@@")
  unreachable
L2:
  %t5 = call ptr @"??0D@@QEAA@XZ"(ptr %v30, i32 1)
  %t6 = call ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v30, i32 1)
  call void @_CxxThrowException(ptr %m1, ptr @"_TI4?AUD@@")
  unreachable
}

define dso_local i32 @"?run@@YAHXZ"() personality ptr @__CxxFrameHandler3 {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  %v34 = alloca ptr, align 8
  store i32 0, ptr %v32, align 4
  store i32 0, ptr %v33, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v33, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v33, align 4
  invoke void @"?toss@@YAXH@Z"(i32 %t2)
          to label %L8 unwind label %L5
L8:
  br label %L6
L5:
  %cs5 = catchswitch within none [label %L7] unwind to caller
L7:
  %cp7 = catchpad within %cs5 [ptr @"??_R0?AUB@@@8", i32 8, ptr %v34]
  %t3 = load i32, ptr %v32, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load ptr, ptr %v34, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t4, %t8
  %t10 = load ptr, ptr %v34, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t10, i64 %t14
  %t16 = getelementptr inbounds i8, ptr %t15, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t9, %t17
  store i32 %t18, ptr %v32, align 4
  catchret from %cp7 to label %L6
L6:
  br label %L3
L3:
  %t19 = load i32, ptr %v33, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %v33, align 4
  br label %L1
L4:
  %t21 = load i32, ptr %v32, align 4
  %t22 = mul i32 %t21, 1000
  %t23 = load i32, ptr @"?order@@3IA", align 4
  %t24 = add i32 %t22, %t23
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8B@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 1, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7B@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 2, ptr %t7, align 4
  ret ptr %this
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8D@@7BB@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8D@@7BC@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  br label %L2
L2:
  %t3 = call ptr @"??0B@@QEAA@XZ"(ptr %this, i32 0)
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  %t5 = call ptr @"??0C@@QEAA@XZ"(ptr %t4, i32 0)
  %t6 = load ptr, ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 4
  %t8 = load i32, ptr %t7, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %this, i64 %t9
  store ptr @"??_7D@@6B@", ptr %t10, align 8
  %t11 = getelementptr inbounds i8, ptr %this, i64 32
  store i32 4, ptr %t11, align 4
  ret ptr %this
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8C@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  store i32 1, ptr %t1, align 4
  br label %L2
L2:
  %t2 = load ptr, ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %this, i64 %t5
  store ptr @"??_7C@@6B@", ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 3, ptr %t7, align 4
  ret ptr %this
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7B@@6B@", ptr %t5, align 8
  %t6 = load i32, ptr @"?order@@3IA", align 4
  %t7 = mul i32 %t6, 10
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add i32 %t7, %t10
  store i32 %t11, ptr @"?order@@3IA", align 4
  br label %L1
L1:
  %t12 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1A@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?order@@3IA", align 4
  %t2 = mul i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add i32 %t2, %t5
  store i32 %t6, ptr @"?order@@3IA", align 4
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1D@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr i8, ptr %this, i64 -40
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr @"??_7D@@6B@", ptr %t5, align 8
  %t6 = load i32, ptr @"?order@@3IA", align 4
  %t7 = mul i32 %t6, 10
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 32
  %t10 = load i32, ptr %t9, align 4
  %t11 = add i32 %t7, %t10
  store i32 %t11, ptr @"?order@@3IA", align 4
  br label %L1
L1:
  %t12 = load ptr, ptr %this.addr, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 16
  %t14 = getelementptr i8, ptr %t12, i64 16
  call void @"??1B@@UEAA@XZ"(ptr %t14)
  ret void
}

$"??1D@@UEAA@XZ" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GA@@UEAAPEAXI@Z"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GB@@UEAAPEAXI@Z"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GD@@UEAAPEAXI@Z"], comdat, align 8

$"??_7D@@6B@" = comdat any

@"??_7C@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GC@@UEAAPEAXI@Z"], comdat, align 8

$"??_7C@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -16
  %t0 = getelementptr i8, ptr %start, i64 16
  call void @"??1B@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1A@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -40
  %t0 = getelementptr i8, ptr %start, i64 40
  call void @"??1D@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %start, i64 40
  call void @"??1A@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 56)
  br label %L2
L2:
  ret ptr %start
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GC@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr i8, ptr %this, i64 -16
  %t0 = getelementptr inbounds i8, ptr %start, i64 16
  call void @"??1A@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 32)
  br label %L2
L2:
  ret ptr %start
}

$"??_GC@@UEAAPEAXI@Z" = comdat any

declare void @_CxxThrowException(ptr, ptr)

declare i32 @__CxxFrameHandler3(...)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@__ImageBase = external dso_local constant i8

@"??_7type_info@@6B@" = external constant ptr

$"??_8B@@7B@" = comdat any

@"??_8B@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

define linkonce_odr dso_local ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8B@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t6 = getelementptr inbounds i8, ptr %t0, i64 8
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  br label %L2
L2:
  %t9 = load ptr, ptr %this, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %this, i64 %t12
  store ptr @"??_7B@@6B@", ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %this, i64 8
  %t15 = getelementptr inbounds i8, ptr %other, i64 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %t14, align 4
  %t17 = load ptr, ptr %this, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %this, i64 %t20
  store ptr @"??_7B@@6B@", ptr %t21, align 8
  ret ptr %this
}

$"??0B@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??_DB@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr i8, ptr %this, i64 16
  call void @"??1B@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1A@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??_DB@@QEAAXXZ" = comdat any

$"??_R0?AUB@@@8" = comdat any

@"??_R0?AUB@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUB@@\00" }, comdat

$"_CT??_R0?AUB@@@8??0B@@QEAA@AEBU0@@Z32" = comdat any

@"_CT??_R0?AUB@@@8??0B@@QEAA@AEBU0@@Z32" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 32, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0B@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

define linkonce_odr dso_local ptr @"??0A@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  store ptr @"??_7A@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0A@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUA@@@8" = comdat any

@"??_R0?AUA@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUA@@\00" }, comdat

$"_CT??_R0?AUA@@@8??0A@@QEAA@AEBU0@@Z16004" = comdat any

@"_CT??_R0?AUA@@@8??0A@@QEAA@AEBU0@@Z16004" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 4, i32 16, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0A@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA2?AUB@@" = comdat any

@"_CTA2?AUB@@" = linkonce_odr unnamed_addr constant { i32, [2 x i32] } { i32 2, [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUB@@@8??0B@@QEAA@AEBU0@@Z32" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUA@@@8??0A@@QEAA@AEBU0@@Z16004" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI2?AUB@@" = comdat any

@"_TI2?AUB@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_DB@@QEAAXXZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA2?AUB@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_8D@@7BB@@@" = comdat any

@"??_8D@@7BB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 40], comdat, align 4

$"??_8D@@7BC@@@" = comdat any

@"??_8D@@7BC@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

define linkonce_odr dso_local ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8D@@7BB@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8D@@7BC@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  %t2 = load ptr, ptr %other, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %other, i64 %t5
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  %t7 = getelementptr inbounds i8, ptr %t1, i64 8
  %t8 = getelementptr inbounds i8, ptr %t6, i64 8
  %t9 = load i32, ptr %t8, align 4
  store i32 %t9, ptr %t7, align 4
  br label %L2
L2:
  %t10 = call ptr @"??0B@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 0)
  %t11 = getelementptr inbounds i8, ptr %this, i64 16
  %t12 = getelementptr inbounds i8, ptr %other, i64 16
  %t13 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t11, ptr %t12, i32 0)
  %t14 = load ptr, ptr %this, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = getelementptr inbounds i8, ptr %this, i64 %t17
  store ptr @"??_7D@@6B@", ptr %t18, align 8
  %t19 = getelementptr inbounds i8, ptr %this, i64 32
  %t20 = getelementptr inbounds i8, ptr %other, i64 32
  %t21 = load i32, ptr %t20, align 4
  store i32 %t21, ptr %t19, align 4
  %t22 = load ptr, ptr %this, align 8
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = sext i32 %t24 to i64
  %t26 = getelementptr inbounds i8, ptr %this, i64 %t25
  store ptr @"??_7D@@6B@", ptr %t26, align 8
  ret ptr %this
}

$"??0D@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??_DD@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr i8, ptr %this, i64 40
  call void @"??1D@@UEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  call void @"??1A@@UEAA@XZ"(ptr %t1)
  ret void
}

$"??_DD@@QEAAXXZ" = comdat any

$"??_R0?AUD@@@8" = comdat any

@"??_R0?AUD@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUD@@\00" }, comdat

$"_CT??_R0?AUD@@@8??0D@@QEAA@AEBU0@@Z56" = comdat any

@"_CT??_R0?AUD@@@8??0D@@QEAA@AEBU0@@Z56" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 -1, i32 0, i32 56, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0D@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"??_8C@@7B@" = comdat any

@"??_8C@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8C@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t6 = getelementptr inbounds i8, ptr %t0, i64 8
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  br label %L2
L2:
  %t9 = load ptr, ptr %this, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %this, i64 %t12
  store ptr @"??_7C@@6B@", ptr %t13, align 8
  %t14 = getelementptr inbounds i8, ptr %this, i64 8
  %t15 = getelementptr inbounds i8, ptr %other, i64 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %t14, align 4
  %t17 = load ptr, ptr %this, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %this, i64 %t20
  store ptr @"??_7C@@6B@", ptr %t21, align 8
  ret ptr %this
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

$"??_R0?AUC@@@8" = comdat any

@"??_R0?AUC@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUC@@\00" }, comdat

$"_CT??_R0?AUC@@@8??0C@@QEAA@AEBU0@@Z3216" = comdat any

@"_CT??_R0?AUC@@@8??0C@@QEAA@AEBU0@@Z3216" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUC@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 16, i32 -1, i32 0, i32 32, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??0C@@QEAA@AEBU0@@Z" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

$"_CTA4?AUD@@" = comdat any

@"_CTA4?AUD@@" = linkonce_odr unnamed_addr constant { i32, [4 x i32] } { i32 4, [4 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUD@@@8??0D@@QEAA@AEBU0@@Z56" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUB@@@8??0B@@QEAA@AEBU0@@Z32" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUC@@@8??0C@@QEAA@AEBU0@@Z3216" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CT??_R0?AUA@@@8??0A@@QEAA@AEBU0@@Z16004" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32)] }, section ".xdata", comdat

$"_TI4?AUD@@" = comdat any

@"_TI4?AUD@@" = linkonce_odr unnamed_addr constant { i32, i32, i32, i32 } { i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_DD@@QEAAXXZ" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"_CTA4?AUD@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, section ".xdata", comdat

