target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  store ptr @"??_7Obj@@6B@", ptr %t0, align 8
  store ptr @"??_7Derived@@6B@", ptr %t0, align 8
  store ptr %t0, ptr %v34, align 8
  %t1 = load ptr, ptr %v34, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %t1, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  %t6 = call ptr %t5(ptr %t1, i32 1)
  br label %L2
L2:
  %t7 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 24)
  store ptr @"??_7Sized@@6B@", ptr %t7, align 8
  store ptr %t7, ptr %v35, align 8
  %t8 = load ptr, ptr %v35, align 8
  %t9 = icmp ne ptr %t8, null
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load ptr, ptr %t8, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 0
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call ptr %t12(ptr %t8, i32 1)
  br label %L4
L4:
  %t14 = call ptr @"?freed@@YAAEAHXZ"()
  %t15 = load i32, ptr %t14, align 4
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"?freed@@YAAEAHXZ"() comdat {
L0:
  ret ptr @"?n@?1??freed@@YAAEAHXZ@4HA"
}

$"?freed@@YAAEAHXZ" = comdat any

@"??_7Obj@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GObj@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Obj@@6B@" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GDerived@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

@"??_7Sized@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GSized@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Sized@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GObj@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Obj@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Obj@@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GObj@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Derived@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Obj@@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDerived@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GSized@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Sized@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Sized@@SAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GSized@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"??1Obj@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Obj@@6B@", ptr %t0, align 8
  %t1 = call ptr @"?freed@@YAAEAHXZ"()
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Obj@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??3Obj@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v19 = alloca ptr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = call ptr @"?freed@@YAAEAHXZ"()
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %v19, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t3)
  ret void
}

$"??3Obj@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"??1Derived@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Derived@@6B@", ptr %t0, align 8
  %t1 = call ptr @"?freed@@YAAEAHXZ"()
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  call void @"??1Obj@@UEAA@XZ"(ptr %t4)
  ret void
}

$"??1Derived@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Sized@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Sized@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Sized@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??3Sized@@SAXPEAX_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca i64, align 8
  store ptr %a0, ptr %v30, align 8
  store i64 %a1, ptr %v31, align 8
  %t0 = load i64, ptr %v31, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = mul nsw i32 %t1, 1000
  %t3 = call ptr @"?freed@@YAAEAHXZ"()
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  %t6 = load ptr, ptr %v30, align 8
  call void @"??3@YAXPEAX@Z"(ptr %t6)
  ret void
}

$"??3Sized@@SAXPEAX_K@Z" = comdat any

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

$"?n@?1??freed@@YAAEAHXZ@4HA" = comdat any

@"?n@?1??freed@@YAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

