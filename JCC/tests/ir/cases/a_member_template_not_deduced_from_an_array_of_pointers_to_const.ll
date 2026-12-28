target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v49 = alloca [36 x i8], align 4
  %v50 = alloca [40 x i8], align 8
  %v51 = alloca [40 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr %v49, i64 32
  store i32 0, ptr %t0, align 4
  call void @"?Add@?$MultiMap@HI@@QEAAXHI@Z"(ptr %v49, i32 1, i32 5)
  call void @"?Add@?$MultiMap@HI@@QEAAXHI@Z"(ptr %v49, i32 2, i32 6)
  call void @"?Add@?$MultiMap@HI@@QEAAXHI@Z"(ptr %v49, i32 1, i32 7)
  %t1 = getelementptr inbounds i8, ptr %v50, i64 32
  store i32 0, ptr %t1, align 4
  call void @"??$MultiFindPointer@UDefAlloc@@@?$MultiMap@HI@@QEBAXHAEAU?$Arr@PEBIUDefAlloc@@@@_N@Z"(ptr %v49, i32 1, ptr %v50, i1 zeroext false)
  %t2 = getelementptr inbounds i8, ptr %v51, i64 32
  store i32 0, ptr %t2, align 4
  call void @"??$MultiFindPointer@UDefAlloc@@@?$MultiMap@HI@@QEAAXHAEAU?$Arr@PEAIUDefAlloc@@@@_N@Z"(ptr %v49, i32 1, ptr %v51, i1 zeroext false)
  %t3 = call i32 @"?Num@?$Arr@PEBIUDefAlloc@@@@QEBAHXZ"(ptr %v50)
  %t4 = mul nsw i32 %t3, 10
  %t5 = call i32 @"?Num@?$Arr@PEAIUDefAlloc@@@@QEBAHXZ"(ptr %v51)
  %t6 = add nsw i32 %t4, %t5
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v50, i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

define linkonce_odr dso_local void @"?Add@?$MultiMap@HI@@QEAAXHI@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  store i32 %a1, ptr %v32, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 32
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 %t6
  store i32 %t0, ptr %t7, align 4
  %t8 = load i32, ptr %v32, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 16
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 32
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t10, i64 %t15
  store i32 %t8, ptr %t16, align 4
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 32
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %t18, align 4
  ret void
}

$"?Add@?$MultiMap@HI@@QEAAXHI@Z" = comdat any

define linkonce_odr dso_local void @"??$MultiFindPointer@UDefAlloc@@@?$MultiMap@HI@@QEBAXHAEAU?$Arr@PEBIUDefAlloc@@@@_N@Z"(ptr %this, i32 %a0, ptr %a1, i1 zeroext %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  %v37 = alloca i8, align 1
  %v46 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  store ptr %a1, ptr %v36, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v37, align 1
  store i32 0, ptr %v46, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v46, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 32
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp slt i32 %t1, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %v46, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v35, align 4
  %t13 = icmp eq i32 %t11, %t12
  br i1 %t13, label %L5, label %L6
L5:
  %t14 = load ptr, ptr %v36, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 16
  %t17 = load i32, ptr %v46, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t16, i64 %t19
  call void @"?Add@?$Arr@PEBIUDefAlloc@@@@QEAAXPEBI@Z"(ptr %t14, ptr %t20)
  br label %L6
L6:
  br label %L3
L3:
  %t21 = load i32, ptr %v46, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v46, align 4
  br label %L1
L4:
  ret void
}

$"??$MultiFindPointer@UDefAlloc@@@?$MultiMap@HI@@QEBAXHAEAU?$Arr@PEBIUDefAlloc@@@@_N@Z" = comdat any

define linkonce_odr dso_local void @"??$MultiFindPointer@UDefAlloc@@@?$MultiMap@HI@@QEAAXHAEAU?$Arr@PEAIUDefAlloc@@@@_N@Z"(ptr %this, i32 %a0, ptr %a1, i1 zeroext %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca i32, align 4
  %v42 = alloca ptr, align 8
  %v43 = alloca i8, align 1
  %v47 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  store ptr %a1, ptr %v42, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v43, align 1
  store i32 0, ptr %v47, align 4
  br label %L1
L1:
  %t1 = load i32, ptr %v47, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 32
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp slt i32 %t1, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %v47, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t6, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v41, align 4
  %t13 = icmp eq i32 %t11, %t12
  br i1 %t13, label %L5, label %L6
L5:
  %t14 = load ptr, ptr %v42, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 16
  %t17 = load i32, ptr %v47, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %t16, i64 %t19
  call void @"?Add@?$Arr@PEAIUDefAlloc@@@@QEAAXPEAI@Z"(ptr %t14, ptr %t20)
  br label %L6
L6:
  br label %L3
L3:
  %t21 = load i32, ptr %v47, align 4
  %t22 = add nsw i32 %t21, 1
  store i32 %t22, ptr %v47, align 4
  br label %L1
L4:
  ret void
}

$"??$MultiFindPointer@UDefAlloc@@@?$MultiMap@HI@@QEAAXHAEAU?$Arr@PEAIUDefAlloc@@@@_N@Z" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Arr@PEBIUDefAlloc@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Num@?$Arr@PEBIUDefAlloc@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Arr@PEAIUDefAlloc@@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Num@?$Arr@PEAIUDefAlloc@@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"?Add@?$Arr@PEBIUDefAlloc@@@@QEAAXPEBI@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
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

$"?Add@?$Arr@PEBIUDefAlloc@@@@QEAAXPEBI@Z" = comdat any

define linkonce_odr dso_local void @"?Add@?$Arr@PEAIUDefAlloc@@@@QEAAXPEAI@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %v20, align 8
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

$"?Add@?$Arr@PEAIUDefAlloc@@@@QEAAXPEAI@Z" = comdat any

