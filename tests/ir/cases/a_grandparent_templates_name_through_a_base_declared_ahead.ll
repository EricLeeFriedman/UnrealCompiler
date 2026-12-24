target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [8 x i8], align 4
  call void @"?Build@Mine@@QEAAXH@Z"(ptr %v55, i32 3)
  %t0 = getelementptr inbounds i8, ptr %v55, i64 4
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 @"?size@Mine@@QEAAHXZ"(ptr %v55)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define linkonce_odr dso_local void @"?Build@Mine@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v51, align 4
  %t2 = call ptr @"??0FArguments@?$Row@U?$SP@UElem@@@@@@QEAA@XZ"(ptr %m0)
  %t3 = call ptr @"?Show@FArguments@?$Row@U?$SP@UElem@@@@@@QEAAAEAU12@_N@Z"(ptr %m0, i1 zeroext true)
  call void @"?Construct@?$MultiRow@U?$SP@UElem@@@@@@QEAAXAEBUFArguments@?$Row@U?$SP@UElem@@@@@@H@Z"(ptr %t0, ptr %t3, i32 %t1)
  ret void
}

$"?Build@Mine@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?size@Mine@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr null, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = icmp eq ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t3 = trunc i64 4 to i32
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?size@Mine@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0FArguments@?$Row@U?$SP@UElem@@@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 4, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0FArguments@?$Row@U?$SP@UElem@@@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"?Show@FArguments@?$Row@U?$SP@UElem@@@@@@QEAAAEAU12@_N@Z"(ptr %this, i1 zeroext %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i8, align 1
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v25, align 1
  %t1 = load i8, ptr %v25, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"?Show@FArguments@?$Row@U?$SP@UElem@@@@@@QEAAAEAU12@_N@Z" = comdat any

define linkonce_odr dso_local void @"?Construct@?$MultiRow@U?$SP@UElem@@@@@@QEAAXAEBUFArguments@?$Row@U?$SP@UElem@@@@@@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  store i32 %a1, ptr %v39, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v39, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load ptr, ptr %v38, align 8
  call void @"?Construct@?$Row@U?$SP@UElem@@@@@@QEAAXAEBUFArguments@1@H@Z"(ptr %t0, ptr %t3, i32 %t2)
  ret void
}

$"?Construct@?$MultiRow@U?$SP@UElem@@@@@@QEAAXAEBUFArguments@?$Row@U?$SP@UElem@@@@@@H@Z" = comdat any

define linkonce_odr dso_local void @"?Construct@?$Row@U?$SP@UElem@@@@@@QEAAXAEBUFArguments@1@H@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v29, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  store i32 %t3, ptr %t5, align 4
  ret void
}

$"?Construct@?$Row@U?$SP@UElem@@@@@@QEAAXAEBUFArguments@1@H@Z" = comdat any

