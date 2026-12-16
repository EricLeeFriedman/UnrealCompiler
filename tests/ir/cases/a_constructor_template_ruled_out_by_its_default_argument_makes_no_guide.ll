target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0?$Tu@U?$Sub@$00@@U?$Sub@$01@@@@QEAA@AEBU?$Sub@$00@@AEBU?$Sub@$01@@@Z"(ptr %v52, ptr %m0, ptr %m1)
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t1 = phi i32 [ 7, %L1 ], [ 1, %L2 ]
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0?$Tu@U?$Sub@$00@@U?$Sub@$01@@@@QEAA@AEBU?$Sub@$00@@AEBU?$Sub@$01@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v54, align 8
  store ptr %a1, ptr %v55, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Tu@U?$Sub@$00@@U?$Sub@$01@@@@QEAA@AEBU?$Sub@$00@@AEBU?$Sub@$01@@@Z" = comdat any

