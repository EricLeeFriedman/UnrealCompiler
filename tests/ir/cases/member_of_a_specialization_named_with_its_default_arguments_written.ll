target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local zeroext i1 @"?Inherit@?$TSpec@U?$TWeak@UFNode@@$00@@@@UEBA_NAEBU?$TWeak@UFNode@@$00@@0@Z"(ptr %this, ptr %a0, ptr %a1) {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  ret i1 false
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca [8 x i8], align 8
  store ptr @"??_7?$TSpec@U?$TWeak@UFNode@@$00@@@@6B@", ptr %v38, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v38, align 8
  %t1 = getelementptr inbounds ptr, ptr %t0, i64 1
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call zeroext i1 %t2(ptr %v38, ptr %v39, ptr %v39)
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  call void @"??1?$TSpec@U?$TWeak@UFNode@@$00@@@@UEAA@XZ"(ptr %v38)
  ret i32 %t4
}

define linkonce_odr dso_local void @"??1?$TSpec@U?$TWeak@UFNode@@$00@@@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7?$TSpec@U?$TWeak@UFNode@@$00@@@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$TSpec@U?$TWeak@UFNode@@$00@@@@UEAA@XZ" = comdat any

@"??_7?$TSpec@U?$TWeak@UFNode@@$00@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_G?$TSpec@U?$TWeak@UFNode@@$00@@@@UEAAPEAXI@Z", ptr @"?Inherit@?$TSpec@U?$TWeak@UFNode@@$00@@@@UEBA_NAEBU?$TWeak@UFNode@@$00@@0@Z"], comdat, align 8

$"??_7?$TSpec@U?$TWeak@UFNode@@$00@@@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_G?$TSpec@U?$TWeak@UFNode@@$00@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1?$TSpec@U?$TWeak@UFNode@@$00@@@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$TSpec@U?$TWeak@UFNode@@$00@@@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

