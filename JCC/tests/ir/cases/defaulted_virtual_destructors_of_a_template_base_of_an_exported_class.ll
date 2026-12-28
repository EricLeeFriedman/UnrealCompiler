target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define weak_odr dso_local dllexport ptr @"??0Mine@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$Commands@VMine@@@@QEAA@XZ"(ptr %t0)
  store ptr @"??_7Mine@@6B@", ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Mine@@QEAA@XZ" = comdat any

define weak_odr dso_local dllexport i32 @"?id@Mine@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?id@Mine@@UEBAHXZ" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  store i32 0, ptr %v34, align 4
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  %t1 = call ptr @"??0Mine@@QEAA@XZ"(ptr %t0)
  store ptr %t0, ptr %v35, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call i32 %t5(ptr %t2)
  store i32 %t6, ptr %v34, align 4
  %t7 = load ptr, ptr %v35, align 8
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L1, label %L2
L1:
  %t9 = load ptr, ptr %t7, align 8
  %t10 = getelementptr inbounds ptr, ptr %t9, i64 1
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call ptr %t11(ptr %t7, i32 1)
  br label %L2
L2:
  %t13 = load i32, ptr %v34, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = load i32, ptr @"?ended@@3HA", align 4
  %t16 = add nsw i32 %t14, %t15
  ret i32 %t16
}

define weak_odr dso_local dllexport ptr @"??0Mine@@QEAA@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  store ptr @"??_7?$Commands@VMine@@@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = getelementptr inbounds i8, ptr %other, i64 16
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  store ptr @"??_7Mine@@6B@", ptr %this, align 8
  store ptr @"??_7Mine@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Mine@@QEAA@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??0Mine@@QEAA@$$QEAV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  store ptr @"??_7?$Commands@VMine@@@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = getelementptr inbounds i8, ptr %other, i64 16
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  store ptr @"??_7Mine@@6B@", ptr %this, align 8
  store ptr @"??_7Mine@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0Mine@@QEAA@$$QEAV0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Mine@@QEAAAEAV0@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = getelementptr inbounds i8, ptr %other, i64 16
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  ret ptr %this
}

$"??4Mine@@QEAAAEAV0@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4Mine@@QEAAAEAV0@$$QEAV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = getelementptr inbounds i8, ptr %other, i64 16
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  ret ptr %this
}

$"??4Mine@@QEAAAEAV0@$$QEAV0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??1Mine@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Mine@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Mem@@QEAA@XZ"(ptr %t0)
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1Mine@@UEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Commands@VMine@@@@QEAA@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %this, align 8
  store ptr @"??_7?$Commands@VMine@@@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = getelementptr inbounds i8, ptr %other, i64 16
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  store ptr @"??_7?$Commands@VMine@@@@6B@", ptr %this, align 8
  ret ptr %this
}

$"??0?$Commands@VMine@@@@QEAA@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport ptr @"??4?$Commands@VMine@@@@QEAAAEAV0@AEBV0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  %t1 = getelementptr inbounds i8, ptr %other, i64 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 16
  %t4 = getelementptr inbounds i8, ptr %other, i64 16
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  ret ptr %this
}

$"??4?$Commands@VMine@@@@QEAAAEAV0@AEBV0@@Z" = comdat any

define weak_odr dso_local dllexport void @"??1?$Commands@VMine@@@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr @"??_7?$Commands@VMine@@@@6B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Mem@@QEAA@XZ"(ptr %t0)
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  ret void
}

$"??1?$Commands@VMine@@@@UEAA@XZ" = comdat any

define weak_odr dso_local dllexport ptr @"??0?$Commands@VMine@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Base@@6B@", ptr %t0, align 8
  store ptr @"??_7?$Commands@VMine@@@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 7, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 8, i1 false)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store ptr %t5, ptr %t3, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Commands@VMine@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Mem@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Mem@@QEAA@XZ" = comdat any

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

define weak_odr dso_local dllexport i32 @"?id@?$Commands@VMine@@@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?id@?$Commands@VMine@@@@UEBAHXZ" = comdat any

@"??_7Mine@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [2 x ptr] [ptr @"?id@Mine@@UEBAHXZ", ptr @"??_GMine@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Mine@@6B@" = comdat any

@"??_7Base@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?id@Base@@UEBAHXZ", ptr @"??_GBase@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Base@@6B@" = comdat any

@"??_7?$Commands@VMine@@@@6B@" = weak_odr dso_local dllexport unnamed_addr constant [2 x ptr] [ptr @"?id@?$Commands@VMine@@@@UEBAHXZ", ptr @"??_G?$Commands@VMine@@@@UEAAPEAXI@Z"], comdat, align 8

$"??_7?$Commands@VMine@@@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GMine@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Mem@@QEAA@XZ"(ptr %t0)
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GMine@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GBase@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBase@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$Commands@VMine@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1Mem@@QEAA@XZ"(ptr %t0)
  call void @"??1Base@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$Commands@VMine@@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?id@Base@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?id@Base@@UEBAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

