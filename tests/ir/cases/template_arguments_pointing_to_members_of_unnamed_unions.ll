target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?pm@@YAPEQFProperty@@HXZ"() {
L0:
  ret i32 24
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [32 x i8], align 8
  %v31 = alloca i32, align 4
  store ptr @"??_7FField@@6B@", ptr %v30, align 8
  store ptr @"??_7FProperty@@6B@", ptr %v30, align 8
  %t0 = getelementptr inbounds i8, ptr %v30, i64 16
  store ptr null, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v30, i64 24
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v30, i64 16
  store ptr %v30, ptr %t2, align 8
  %t3 = call ptr @"?get@?$Acc@VFProperty@@$0BI@@@SAPEAPEAVFProperty@@AEAV2@@Z"(ptr %v30)
  store ptr %v30, ptr %t3, align 8
  %t4 = call i32 @"?pm@@YAPEQFProperty@@HXZ"()
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %v30, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %v31, align 4
  %t8 = call ptr @"?get@?$Acc@VFProperty@@$0BA@@@SAPEAPEAVFProperty@@AEAV2@@Z"(ptr %v30)
  %t9 = load ptr, ptr %t8, align 8
  %t10 = icmp eq ptr %t9, %v30
  %t11 = getelementptr inbounds i8, ptr %v30, i64 24
  %t12 = load ptr, ptr %t11, align 8
  %t13 = icmp eq ptr %t12, %v30
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 2
  %t16 = zext i1 %t10 to i32
  %t17 = add nsw i32 %t16, %t15
  %t18 = load i32, ptr %v31, align 4
  %t19 = icmp ne i32 %t18, 0
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 4
  %t22 = add nsw i32 %t17, %t21
  call void @"??1FField@@UEAA@XZ"(ptr %v30)
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"?get@?$Acc@VFProperty@@$0BI@@@SAPEAPEAVFProperty@@AEAV2@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = sext i32 24 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

$"?get@?$Acc@VFProperty@@$0BI@@@SAPEAPEAVFProperty@@AEAV2@@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@?$Acc@VFProperty@@$0BA@@@SAPEAPEAVFProperty@@AEAV2@@Z"(ptr %a0) comdat {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = sext i32 16 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  ret ptr %t2
}

$"?get@?$Acc@VFProperty@@$0BA@@@SAPEAPEAVFProperty@@AEAV2@@Z" = comdat any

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
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 32)
  br label %L2
L2:
  ret ptr %this
}

$"??_GFProperty@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

