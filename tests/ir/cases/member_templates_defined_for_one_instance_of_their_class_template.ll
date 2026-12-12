target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca [1 x i8], align 1
  %v53 = alloca i32, align 4
  store i32 0, ptr %v53, align 4
  store i32 4, ptr %m0, align 4
  call void @"??$compute@HH@?$Scheme@$00@@QEBAXAEBHAEAH@Z"(ptr %v52, ptr %m0, ptr %v53)
  %t0 = load i32, ptr %v53, align 4
  ret i32 %t0
}

define linkonce_odr dso_local void @"??$compute@HH@?$Scheme@$00@@QEBAXAEBHAEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v37 = alloca [2 x i32], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v37, i8 0, i64 8, i1 false)
  store i32 1, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v37, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load ptr, ptr %v34, align 8
  call void @"??$crease@HH@?$Scheme@$00@@QEBAXAEBHAEAHQEBH@Z"(ptr %t1, ptr %t2, ptr %t3, ptr %v37)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %v33, align 8
  %t6 = load ptr, ptr %v34, align 8
  call void @"??$smooth@HH@?$Scheme@$00@@QEBAXAEBHAEAH@Z"(ptr %t4, ptr %t5, ptr %t6)
  ret void
}

$"??$compute@HH@?$Scheme@$00@@QEBAXAEBHAEAH@Z" = comdat any

define linkonce_odr dso_local void @"??$crease@HH@?$Scheme@$00@@QEBAXAEBHAEAHQEBH@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  store ptr %a1, ptr %v41, align 8
  store ptr %a2, ptr %v42, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v42, align 8
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t1, %t6
  %t8 = load ptr, ptr %v42, align 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t7, %t12
  %t14 = load ptr, ptr %v41, align 8
  store i32 %t13, ptr %t14, align 4
  ret void
}

$"??$crease@HH@?$Scheme@$00@@QEBAXAEBHAEAHQEBH@Z" = comdat any

define linkonce_odr dso_local void @"??$smooth@HH@?$Scheme@$00@@QEBAXAEBHAEAH@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v48, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

$"??$smooth@HH@?$Scheme@$00@@QEBAXAEBHAEAH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

