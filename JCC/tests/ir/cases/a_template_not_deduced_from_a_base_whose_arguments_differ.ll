target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v66 = alloca [4 x i8], align 4
  %v67 = alloca [4 x i8], align 4
  %v68 = alloca [16 x i8], align 8
  %v69 = alloca [40 x i8], align 8
  %v70 = alloca [40 x i8], align 8
  %v71 = alloca [40 x i8], align 8
  %v72 = alloca [20 x i8], align 4
  store i32 1, ptr %v66, align 4
  store i32 2, ptr %v67, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v68, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v68, i8 0, i64 16, i1 false)
  store ptr %v66, ptr %v68, align 8
  %t0 = getelementptr inbounds i8, ptr %v68, i64 8
  store ptr %v67, ptr %t0, align 8
  call void @"??$Get@UScene@@U?$Inline@$07@@@Actor@@QEBAXAEAU?$Arr@PEAUScene@@U?$Inline@$07@@@@@Z"(ptr %v68, ptr %v69)
  call void @"??$Get@UDefAlloc@@@Actor@@QEBAXAEAU?$Arr@PEAUComp@@UDefAlloc@@@@@Z"(ptr %v68, ptr %v70)
  call void @"??$Get@UScene@@UDefAlloc@@@Actor@@QEBAXAEAU?$Arr@U?$Ptr@UScene@@@@UDefAlloc@@@@@Z"(ptr %v68, ptr %v71)
  call void @"??$Get@HUDefAlloc@@@Actor@@QEBAXAEAU?$Arr@HUDefAlloc@@@@@Z"(ptr %v68, ptr %v72)
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %v69, i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v69, i64 32
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  %t10 = getelementptr inbounds i8, ptr %v70, i64 32
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t9, %t12
  %t14 = getelementptr inbounds i8, ptr %v71, i64 32
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  %t18 = getelementptr inbounds i8, ptr %v72, i64 16
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10000
  %t21 = add nsw i32 %t17, %t20
  ret i32 %t21
}

define linkonce_odr dso_local void @"??$Get@UScene@@U?$Inline@$07@@@Actor@@QEBAXAEAU?$Arr@PEAUScene@@U?$Inline@$07@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v64 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  call void @"?Reset@?$Arr@PEAUScene@@U?$Inline@$07@@@@QEAAXXZ"(ptr %t0)
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  %t7 = load ptr, ptr %t6, align 8
  store ptr %t7, ptr %v64, align 8
  %t8 = load ptr, ptr %v52, align 8
  %t9 = load ptr, ptr %v64, align 8
  call void @"?Add@?$Arr@PEAUScene@@U?$Inline@$07@@@@QEAAXPEAUScene@@@Z"(ptr %t8, ptr %t9)
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  ret void
}

$"??$Get@UScene@@U?$Inline@$07@@@Actor@@QEBAXAEAU?$Arr@PEAUScene@@U?$Inline@$07@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Get@UDefAlloc@@@Actor@@QEBAXAEAU?$Arr@PEAUComp@@UDefAlloc@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  call void @"?Reset@?$Arr@PEAUComp@@UDefAlloc@@@@QEAAXXZ"(ptr %t0)
  %t1 = load ptr, ptr %v61, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 300, ptr %t2, align 4
  ret void
}

$"??$Get@UDefAlloc@@@Actor@@QEBAXAEAU?$Arr@PEAUComp@@UDefAlloc@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Get@UScene@@UDefAlloc@@@Actor@@QEBAXAEAU?$Arr@U?$Ptr@UScene@@@@UDefAlloc@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  call void @"?Reset@?$Arr@U?$Ptr@UScene@@@@UDefAlloc@@@@QEAAXXZ"(ptr %t0)
  %t1 = load ptr, ptr %v57, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 32
  store i32 200, ptr %t2, align 4
  ret void
}

$"??$Get@UScene@@UDefAlloc@@@Actor@@QEBAXAEAU?$Arr@U?$Ptr@UScene@@@@UDefAlloc@@@@@Z" = comdat any

define linkonce_odr dso_local void @"??$Get@HUDefAlloc@@@Actor@@QEBAXAEAU?$Arr@HUDefAlloc@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  call void @"?Reset@?$Arr@HUDefAlloc@@@@QEAAXXZ"(ptr %t0)
  %t1 = load ptr, ptr %v47, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 100, ptr %t2, align 4
  ret void
}

$"??$Get@HUDefAlloc@@@Actor@@QEBAXAEAU?$Arr@HUDefAlloc@@@@@Z" = comdat any

define linkonce_odr dso_local void @"?Reset@?$Arr@PEAUScene@@U?$Inline@$07@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  store i32 0, ptr %t1, align 4
  ret void
}

$"?Reset@?$Arr@PEAUScene@@U?$Inline@$07@@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?Add@?$Arr@PEAUScene@@U?$Inline@$07@@@@QEAAXPEAUScene@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 32
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %t3, align 4
  %t6 = sext i32 %t4 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t1, i64 %t7
  store ptr %t0, ptr %t8, align 8
  ret void
}

$"?Add@?$Arr@PEAUScene@@U?$Inline@$07@@@@QEAAXPEAUScene@@@Z" = comdat any

define linkonce_odr dso_local void @"?Reset@?$Arr@PEAUComp@@UDefAlloc@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  store i32 0, ptr %t1, align 4
  ret void
}

$"?Reset@?$Arr@PEAUComp@@UDefAlloc@@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?Reset@?$Arr@U?$Ptr@UScene@@@@UDefAlloc@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  store i32 0, ptr %t1, align 4
  ret void
}

$"?Reset@?$Arr@U?$Ptr@UScene@@@@UDefAlloc@@@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"?Reset@?$Arr@HUDefAlloc@@@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store i32 0, ptr %t1, align 4
  ret void
}

$"?Reset@?$Arr@HUDefAlloc@@@@QEAAXXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

