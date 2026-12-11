target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca ptr, align 8
  %v67 = alloca ptr, align 8
  %v68 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 4, i1 false)
  store i32 5, ptr %v63, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 4, i1 false)
  store i32 1, ptr %v64, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 4, i1 false)
  store i32 21, ptr %v65, align 4
  %t0 = call ptr @"?Get@?$Adapter@UBoth@@@@SAP6AXPEAXAEBUParams@@@ZXZ"()
  store ptr %t0, ptr %v66, align 8
  %t1 = load ptr, ptr %v66, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v66, align 8
  call void %t3(ptr %v63, ptr %v65)
  br label %L2
L2:
  %t4 = call ptr @"?Get@?$Adapter@UOnly@@@@SAP6AXPEAXAEBUParams@@@ZXZ"()
  store ptr %t4, ptr %v67, align 8
  %t5 = load ptr, ptr %v67, align 8
  %t6 = icmp ne ptr %t5, null
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load ptr, ptr %v67, align 8
  call void %t7(ptr %v64, ptr %v65)
  br label %L4
L4:
  %t8 = load i32, ptr %v63, align 4
  %t9 = load i32, ptr %v64, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v68, align 4
  %t12 = call ptr @"?Get@?$Adapter@UPlain@@@@SAP6AXPEAXAEBUParams@@@ZXZ"()
  %t13 = icmp eq ptr %t12, null
  br i1 %t13, label %L5, label %L6
L5:
  %t14 = load i32, ptr %v68, align 4
  %t15 = add nsw i32 %t14, 10000
  store i32 %t15, ptr %v68, align 4
  br label %L6
L6:
  %t16 = xor i1 false, true
  br i1 %t16, label %L7, label %L8
L7:
  %t17 = load i32, ptr %v68, align 4
  %t18 = add nsw i32 %t17, 100000
  store i32 %t18, ptr %v68, align 4
  br label %L8
L8:
  %t19 = load i32, ptr %v68, align 4
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"?Get@?$Adapter@UBoth@@@@SAP6AXPEAXAEBUParams@@@ZXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  ret ptr @"?Call@?$Adapter@UBoth@@@@SAXPEAXAEBUParams@@@Z"
L2:
  ret ptr null
}

$"?Get@?$Adapter@UBoth@@@@SAP6AXPEAXAEBUParams@@@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$Adapter@UOnly@@@@SAP6AXPEAXAEBUParams@@@ZXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  ret ptr @"?Call@?$Adapter@UOnly@@@@SAXPEAXAEBUParams@@@Z"
L2:
  ret ptr null
}

$"?Get@?$Adapter@UOnly@@@@SAP6AXPEAXAEBUParams@@@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$Adapter@UPlain@@@@SAP6AXPEAXAEBUParams@@@ZXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  ret ptr @"?Call@?$Adapter@UPlain@@@@SAXPEAXAEBUParams@@@Z"
L2:
  ret ptr null
}

$"?Get@?$Adapter@UPlain@@@@SAP6AXPEAXAEBUParams@@@ZXZ" = comdat any

define linkonce_odr dso_local void @"?Call@?$Adapter@UBoth@@@@SAXPEAXAEBUParams@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load ptr, ptr %v60, align 8
  call void @"?Reset@Both@@QEAAXAEBUParams@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?Call@?$Adapter@UBoth@@@@SAXPEAXAEBUParams@@@Z" = comdat any

define linkonce_odr dso_local void @"?Call@?$Adapter@UOnly@@@@SAXPEAXAEBUParams@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load ptr, ptr %v60, align 8
  call void @"?Reset@Only@@QEAAXAEBUParams@@@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?Call@?$Adapter@UOnly@@@@SAXPEAXAEBUParams@@@Z" = comdat any

define linkonce_odr dso_local void @"?Call@?$Adapter@UPlain@@@@SAXPEAXAEBUParams@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v59 = alloca ptr, align 8
  %v60 = alloca ptr, align 8
  store ptr %a0, ptr %v59, align 8
  store ptr %a1, ptr %v60, align 8
  ret void
}

$"?Call@?$Adapter@UPlain@@@@SAXPEAXAEBUParams@@@Z" = comdat any

define linkonce_odr dso_local void @"?Reset@Both@@QEAAXAEBUParams@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

$"?Reset@Both@@QEAAXAEBUParams@@@Z" = comdat any

define linkonce_odr dso_local void @"?Reset@Only@@QEAAXAEBUParams@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  ret void
}

$"?Reset@Only@@QEAAXAEBUParams@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

