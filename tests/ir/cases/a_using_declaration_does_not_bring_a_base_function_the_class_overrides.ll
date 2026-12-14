target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v37 = alloca [8 x i8], align 8
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca ptr, align 8
  store ptr @"??_7Builder@@6B@", ptr %v37, align 8
  store ptr @"??_7Concrete@@6B@", ptr %v37, align 8
  store ptr @"??_7Builder@@6B@", ptr %v38, align 8
  store ptr @"??_7Open@@6B@", ptr %v38, align 8
  store ptr %v38, ptr %v39, align 8
  store i32 2, ptr %m0, align 4
  %t0 = call i32 @"?add@Concrete@@UEAAHH$$QEAH@Z"(ptr %v37, i32 1, ptr %m0)
  %t1 = call i32 @"?add@Builder@@QEAAHH@Z"(ptr %v37, i32 3)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?other@Concrete@@UEAAHH@Z"(ptr %v37, i32 1)
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = load ptr, ptr %v39, align 8
  store i32 1, ptr %m1, align 4
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds ptr, ptr %t8, i64 1
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 %t10(ptr %t7, i32 1, ptr %m1)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t6, %t12
  call void @"??1Builder@@UEAA@XZ"(ptr %v38)
  call void @"??1Builder@@UEAA@XZ"(ptr %v37)
  ret i32 %t13
}

define linkonce_odr dso_local i32 @"?add@Concrete@@UEAAHH$$QEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  store ptr %a1, ptr %v24, align 8
  %t0 = load i32, ptr %v23, align 4
  %t1 = load ptr, ptr %v24, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 1000
  ret i32 %t4
}

$"?add@Concrete@@UEAAHH$$QEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"?add@Builder@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  store i32 100, ptr %m0, align 4
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 1
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(ptr %t0, i32 %t1, ptr %m0)
  ret i32 %t5
}

$"?add@Builder@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?other@Concrete@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load i32, ptr %v27, align 4
  %t1 = add nsw i32 %t0, 7
  ret i32 %t1
}

$"?other@Concrete@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1Builder@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Builder@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Builder@@UEAA@XZ" = comdat any

@"??_7Builder@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GBuilder@@UEAAPEAXI@Z", ptr @"_purecall", ptr @"?other@Builder@@UEAAHH@Z"], comdat, align 8

$"??_7Builder@@6B@" = comdat any

@"??_7Concrete@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GConcrete@@UEAAPEAXI@Z", ptr @"?add@Concrete@@UEAAHH$$QEAH@Z", ptr @"?other@Concrete@@UEAAHH@Z"], comdat, align 8

$"??_7Concrete@@6B@" = comdat any

@"??_7Open@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GOpen@@UEAAPEAXI@Z", ptr @"?add@Open@@UEAAHH$$QEAH@Z", ptr @"?other@Builder@@UEAAHH@Z"], comdat, align 8

$"??_7Open@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBuilder@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Builder@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBuilder@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GConcrete@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Builder@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GConcrete@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GOpen@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Builder@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_GOpen@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?other@Builder@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  ret i32 %t0
}

$"?other@Builder@@UEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?add@Open@@UEAAHH$$QEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v32 = alloca i32, align 4
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v32, align 4
  store ptr %a1, ptr %v33, align 8
  %t0 = load i32, ptr %v32, align 4
  %t1 = load ptr, ptr %v33, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  %t4 = add nsw i32 %t3, 2000
  ret i32 %t4
}

$"?add@Open@@UEAAHH$$QEAH@Z" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

