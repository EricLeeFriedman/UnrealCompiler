target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v36 = alloca [56 x i8], align 8
  store ptr @"??_7FField@@6B@", ptr %v36, align 8
  store ptr @"??_7FProperty@@6B@", ptr %v36, align 8
  %t0 = getelementptr inbounds i8, ptr %v36, i64 24
  store ptr %v36, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v36, i64 32
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v36, i64 48
  store ptr %v36, ptr %t2, align 8
  %t3 = call ptr @"?Get@?$Link@UFProperty@@$0BI@@@SAPEAPEAUFProperty@@AEAU2@@Z"(ptr %v36)
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp eq ptr %t4, %v36
  %t6 = call ptr @"?Get@?$Link@UFProperty@@$0CA@@@SAPEAPEAUFProperty@@AEAU2@@Z"(ptr %v36)
  %t7 = getelementptr inbounds i8, ptr %v36, i64 32
  %t8 = icmp eq ptr %t6, %t7
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 2, %t9
  %t11 = zext i1 %t5 to i32
  %t12 = add nsw i32 %t11, %t10
  %t13 = call ptr @"?Get@?$Link@UFProperty@@$0DA@@@SAPEAPEAUFProperty@@AEAU2@@Z"(ptr %v36)
  %t14 = getelementptr inbounds i8, ptr %v36, i64 48
  %t15 = icmp eq ptr %t13, %t14
  %t16 = zext i1 %t15 to i32
  %t17 = mul nsw i32 4, %t16
  %t18 = add nsw i32 %t12, %t17
  %t19 = call ptr @"?Get@?$Link@UFProperty@@$0DA@@@SAPEAPEAUFProperty@@AEAU2@@Z"(ptr %v36)
  %t20 = load ptr, ptr %t19, align 8
  %t21 = icmp eq ptr %t20, %v36
  %t22 = zext i1 %t21 to i32
  %t23 = mul nsw i32 8, %t22
  %t24 = add nsw i32 %t18, %t23
  call void @"??1FField@@UEAA@XZ"(ptr %v36)
  ret i32 %t24
}

define linkonce_odr dso_local ptr @"?Get@?$Link@UFProperty@@$0BI@@@SAPEAPEAUFProperty@@AEAU2@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = sext i32 24 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

$"?Get@?$Link@UFProperty@@$0BI@@@SAPEAPEAUFProperty@@AEAU2@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$Link@UFProperty@@$0CA@@@SAPEAPEAUFProperty@@AEAU2@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = sext i32 32 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

$"?Get@?$Link@UFProperty@@$0CA@@@SAPEAPEAUFProperty@@AEAU2@@Z" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$Link@UFProperty@@$0DA@@@SAPEAPEAUFProperty@@AEAU2@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = sext i32 48 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

$"?Get@?$Link@UFProperty@@$0DA@@@SAPEAPEAUFProperty@@AEAU2@@Z" = comdat any

define linkonce_odr dso_local void @"??1FField@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7FField@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1FField@@UEAA@XZ" = comdat any

@"??_7FField@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GFField@@UEAAPEAXI@Z"], comdat, align 8

$"??_7FField@@6B@" = comdat any

@"??_7FProperty@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GFProperty@@UEAAPEAXI@Z"], comdat, align 8

$"??_7FProperty@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GFField@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1FField@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GFField@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GFProperty@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1FField@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 56)
  br label %L2
L2:
  ret ptr %this
}

$"??_GFProperty@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

