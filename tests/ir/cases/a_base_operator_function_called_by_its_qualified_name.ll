target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v40 = alloca [8 x i8], align 4
  %v41 = alloca ptr, align 8
  %v42 = alloca [12 x i8], align 4
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr %v40, i64 %t1
  store i32 4, ptr %t2, align 4
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v40, i64 %t4
  store i32 5, ptr %t5, align 4
  store ptr %v40, ptr %v41, align 8
  %t6 = sext i32 2 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %v42, i64 %t7
  store i32 9, ptr %t8, align 4
  %t9 = call ptr @"??A?$PipeArr@H@@QEAAAEAHW4EPipe@@@Z"(ptr %v40, i32 1)
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr %v41, align 8
  %t12 = call ptr @"??A?$PipeArr@H@@QEBAAEBHW4EPipe@@@Z"(ptr %t11, i32 2)
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t10, %t14
  %t16 = call ptr @"?At@Plain@@QEAAAEAHH@Z"(ptr %v42, i32 2)
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t15, %t18
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??A?$PipeArr@H@@QEAAAEAHW4EPipe@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v31, align 4
  %t2 = call i32 @"?PipeIndex@@YAHW4EPipe@@@Z"(i32 %t1)
  %t3 = call ptr @"??A?$Arr@H$01@@QEAAAEAHH@Z"(ptr %t0, i32 %t2)
  ret ptr %t3
}

$"??A?$PipeArr@H@@QEAAAEAHW4EPipe@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$PipeArr@H@@QEBAAEBHW4EPipe@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v33, align 4
  %t2 = call i32 @"?PipeIndex@@YAHW4EPipe@@@Z"(i32 %t1)
  %t3 = call ptr @"??A?$Arr@H$01@@QEBAAEBHH@Z"(ptr %t0, i32 %t2)
  ret ptr %t3
}

$"??A?$PipeArr@H@@QEBAAEBHW4EPipe@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?At@Plain@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v37, align 4
  %t2 = call ptr @"??A?$Arr@H$02@@QEAAAEAHH@Z"(ptr %t0, i32 %t1)
  ret ptr %t2
}

$"?At@Plain@@QEAAAEAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?PipeIndex@@YAHW4EPipe@@@Z"(i32 %a0) comdat {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  %t0 = load i32, ptr %v24, align 4
  %t1 = icmp eq i32 %t0, 1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 0, %L1 ], [ 1, %L2 ]
  ret i32 %t2
}

$"?PipeIndex@@YAHW4EPipe@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$Arr@H$01@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??A?$Arr@H$01@@QEAAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$Arr@H$01@@QEBAAEBHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v19, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??A?$Arr@H$01@@QEBAAEBHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??A?$Arr@H$02@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v17, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v17, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??A?$Arr@H$02@@QEAAAEAHH@Z" = comdat any

