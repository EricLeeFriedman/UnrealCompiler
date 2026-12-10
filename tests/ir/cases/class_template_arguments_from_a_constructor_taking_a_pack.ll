target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [8 x i8], align 4
  %v44 = alloca [8 x i8], align 4
  %v45 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 4, i1 false)
  store i32 3, ptr %v42, align 4
  %t0 = call ptr @"??0?$Combo@UGA@@@@QEAA@AEBUGA@@@Z"(ptr %v43, ptr %v42)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 4, ptr %m0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 5, ptr %m1, align 4
  %t1 = call ptr @"??0?$Combo@UGA@@UGB@@@@QEAA@$$QEAUGA@@$$QEAUGB@@@Z"(ptr %v44, ptr %m0, ptr %m1)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 1, ptr %m2, align 4
  %t2 = call ptr @"??0?$Combo@UGA@@UGB@@U1@@@QEAA@AEBUGA@@AEBUGB@@0@Z"(ptr %v45, ptr %v42, ptr %m2, ptr %v42)
  %t3 = load i32, ptr %v43, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = getelementptr inbounds i8, ptr %v43, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr %v44, align 4
  %t9 = mul nsw i32 %t8, 100000
  %t10 = add nsw i32 %t7, %t9
  %t11 = getelementptr inbounds i8, ptr %v44, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t10, %t13
  %t15 = call i32 @"?size@?$Combo@UGA@@UGB@@U1@@@QEBAHXZ"(ptr %v45)
  %t16 = mul nsw i32 %t15, 1000000
  %t17 = add nsw i32 %t14, %t16
  %t18 = load i32, ptr %v45, align 4
  %t19 = mul nsw i32 %t18, 10000000
  %t20 = add nsw i32 %t17, %t19
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??0?$Combo@UGA@@@@QEAA@AEBUGA@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v47, align 8
  %t4 = call i32 @"?get@GA@@QEBAHXZ"(ptr %t3)
  %t5 = add nsw i32 0, %t4
  store i32 %t5, ptr %t2, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Combo@UGA@@@@QEAA@AEBUGA@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Combo@UGA@@UGB@@@@QEAA@$$QEAUGA@@$$QEAUGB@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v47, align 8
  %t4 = call i32 @"?get@GA@@QEBAHXZ"(ptr %t3)
  %t5 = add nsw i32 0, %t4
  %t6 = load ptr, ptr %v48, align 8
  %t7 = call i32 @"?get@GB@@QEBAHXZ"(ptr %t6)
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %t2, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0?$Combo@UGA@@UGB@@@@QEAA@$$QEAUGA@@$$QEAUGB@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Combo@UGA@@UGB@@U1@@@QEAA@AEBUGA@@AEBUGB@@0@Z"(ptr %this, ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  store ptr %a1, ptr %v48, align 8
  store ptr %a2, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load ptr, ptr %v47, align 8
  %t4 = call i32 @"?get@GA@@QEBAHXZ"(ptr %t3)
  %t5 = add nsw i32 0, %t4
  %t6 = load ptr, ptr %v48, align 8
  %t7 = call i32 @"?get@GB@@QEBAHXZ"(ptr %t6)
  %t8 = add nsw i32 %t5, %t7
  %t9 = load ptr, ptr %v49, align 8
  %t10 = call i32 @"?get@GA@@QEBAHXZ"(ptr %t9)
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %t2, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0?$Combo@UGA@@UGB@@U1@@@QEAA@AEBUGA@@AEBUGB@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"?size@?$Combo@UGA@@UGB@@U1@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?size@?$Combo@UGA@@UGB@@U1@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@GA@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@GA@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@GB@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  ret i32 %t2
}

$"?get@GB@@QEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

