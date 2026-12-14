target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f@@YAHAEAVArchive@@@Z"(ptr %a0) {
L0:
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v31, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = sext i32 1 to i64
  %t2 = sext i32 2 to i64
  %t3 = load ptr, ptr %t0, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  call void %t5(ptr %t0, i64 %t1, i64 %t2)
  %t6 = load ptr, ptr %v31, align 8
  %t7 = call zeroext i1 @"?IsLoading@State@@QEBA_NXZ"(ptr %t6)
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load ptr, ptr %v31, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 12
  %t10 = load i32, ptr %t9, align 4
  %t11 = load ptr, ptr %v31, align 8
  %t12 = call i32 @"?own@Archive@@QEAAHXZ"(ptr %t11)
  %t13 = add nsw i32 %t10, %t12
  %t14 = load ptr, ptr %v31, align 8
  %t15 = call i32 @"?shared@State@@SAHH@Z"(i32 2)
  %t16 = add nsw i32 %t13, %t15
  %t17 = load ptr, ptr %v31, align 8
  %t18 = call zeroext i1 @"?IsLoading@State@@QEBA_NH@Z"(ptr %t17, i32 1)
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t16, %t19
  br label %L3
L2:
  %t21 = load ptr, ptr %v31, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 12
  %t23 = load i32, ptr %t22, align 4
  br label %L3
L3:
  %t24 = phi i32 [ %t20, %L1 ], [ %t23, %L2 ]
  ret i32 %t24
}

define dso_local i32 @"?sparse@@YAHXZ"() {
L0:
  %v63 = alloca [40 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr %v63, i64 16
  call void @"?Empty@?$Sparse@HD@@QEAAXH@Z"(ptr %v63, i32 4)
  %t1 = call i32 @"?Num@?$Sparse@HD@@QEBAHXZ"(ptr %v63)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v65 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Archive@@QEAA@XZ"(ptr %v65)
  %t1 = call i32 @"?f@@YAHAEAVArchive@@@Z"(ptr %v65)
  %t2 = call i32 @"?sparse@@YAHXZ"()
  %t3 = mul nsw i32 %t2, 1000
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define linkonce_odr dso_local zeroext i1 @"?IsLoading@State@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  ret i1 %t3
}

$"?IsLoading@State@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?own@Archive@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 1 to i64
  %t2 = sext i32 1 to i64
  %t3 = load ptr, ptr %t0, align 8
  %t4 = getelementptr inbounds ptr, ptr %t3, i64 0
  %t5 = load ptr, ptr %t4, align 8
  call void %t5(ptr %t0, i64 %t1, i64 %t2)
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = call zeroext i1 @"?IsLoading@State@@QEBA_NXZ"(ptr %t6)
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 12
  %t10 = load i32, ptr %t9, align 4
  br label %L3
L2:
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 12
  %t13 = load i32, ptr %t12, align 4
  %t14 = call i32 @"?shared@State@@SAHH@Z"(i32 %t13)
  br label %L3
L3:
  %t15 = phi i32 [ %t10, %L1 ], [ %t14, %L2 ]
  ret i32 %t15
}

$"?own@Archive@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?shared@State@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

$"?shared@State@@SAHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsLoading@State@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v14, align 4
  %t5 = icmp ne i32 %t4, 0
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  ret i1 %t6
}

$"?IsLoading@State@@QEBA_NH@Z" = comdat any

define linkonce_odr dso_local void @"?Empty@?$Sparse@HD@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v59, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v59, align 4
  call void @"?Empty@?$Arr@D@@QEAAXH@Z"(ptr %t0, i32 %t1)
  %t2 = sub nsw i32 0, 1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 32
  store i32 %t2, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  %t7 = load i32, ptr %v59, align 4
  %t8 = add nsw i32 %t7, 1
  call void @"?Empty@?$Arr@H@@QEAAXH@Z"(ptr %t6, i32 %t8)
  ret void
}

$"?Empty@?$Sparse@HD@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Sparse@HD@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?Num@?$Arr@D@@QEBAHXZ"(ptr %t0)
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = call i32 @"?Num@?$Arr@H@@QEBAHXZ"(ptr %t4)
  %t6 = sub nsw i32 %t2, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 32
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

$"?Num@?$Sparse@HD@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Archive@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7State@@6B@", ptr %t0, align 8
  store ptr @"??_7Archive@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 12
  store i32 7, ptr %t6, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Archive@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Empty@?$Arr@D@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 %t0, ptr %t2, align 4
  ret void
}

$"?Empty@?$Arr@D@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?Empty@?$Arr@H@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v39 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v39, align 4
  %t0 = load i32, ptr %v39, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 %t0, ptr %t2, align 4
  ret void
}

$"?Empty@?$Arr@H@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Arr@D@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Num@?$Arr@D@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?Num@?$Arr@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?Num@?$Arr@H@@QEBAHXZ" = comdat any

@"??_7State@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?CountBytes@State@@UEAAX_K0@Z"], comdat, align 8

$"??_7State@@6B@" = comdat any

@"??_7Archive@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?CountBytes@State@@UEAAX_K0@Z"], comdat, align 8

$"??_7Archive@@6B@" = comdat any

define linkonce_odr dso_local void @"?CountBytes@State@@UEAAX_K0@Z"(ptr %this, i64 %a0, i64 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i64, align 8
  %v17 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v16, align 8
  store i64 %a1, ptr %v17, align 8
  %t0 = load i64, ptr %v16, align 8
  %t1 = load i64, ptr %v17, align 8
  %t2 = add i64 %t0, %t1
  %t3 = trunc i64 %t2 to i32
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 12
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t6, %t3
  store i32 %t7, ptr %t5, align 4
  ret void
}

$"?CountBytes@State@@UEAAX_K0@Z" = comdat any

