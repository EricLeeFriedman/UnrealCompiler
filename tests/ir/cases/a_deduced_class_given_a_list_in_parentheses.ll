target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [8 x i8], align 4
  %m9 = alloca [16 x i8], align 8
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca [4 x i8], align 4
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca [4 x i8], align 4
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  store i32 5, ptr %m0, align 4
  %t0 = call ptr @"??0?$Ref@H@@QEAA@AEBH@Z"(ptr %v40, ptr %m0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v40, i64 4, i1 false)
  store ptr %m2, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  %t2 = getelementptr inbounds i8, ptr %m2, i64 4
  store ptr %t2, ptr %t1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??0?$Ref@U?$Ref@H@@@@QEAA@V?$initializer_list@U?$Ref@H@@@std@@@Z"(ptr %v41, ptr %m3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v42, ptr align 4 %v40, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v40, i64 4, i1 false)
  store ptr %m5, ptr %m4, align 8
  %t4 = getelementptr inbounds i8, ptr %m4, i64 8
  %t5 = getelementptr inbounds i8, ptr %m5, i64 4
  store ptr %t5, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m4, i64 16, i1 false)
  %t6 = call ptr @"??0?$Ref@U?$Ref@H@@@@QEAA@V?$initializer_list@U?$Ref@H@@@std@@@Z"(ptr %v43, ptr %m6)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v44, ptr align 4 %v40, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %v40, i64 4, i1 false)
  %t7 = getelementptr inbounds i8, ptr %m8, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t7, ptr align 4 %v40, i64 4, i1 false)
  store ptr %m8, ptr %m7, align 8
  %t8 = getelementptr inbounds i8, ptr %m7, i64 8
  %t9 = getelementptr inbounds i8, ptr %m8, i64 8
  store ptr %t9, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m9, ptr align 8 %m7, i64 16, i1 false)
  %t10 = call ptr @"??0?$Ref@U?$Ref@H@@@@QEAA@V?$initializer_list@U?$Ref@H@@@std@@@Z"(ptr %v45, ptr %m9)
  %t11 = call i32 @"??$kind@H@@YAHAEBU?$Ref@U?$Ref@H@@@@@Z"(ptr %v41)
  %t12 = mul nsw i32 %t11, 1000
  %t13 = load i32, ptr %v41, align 4
  %t14 = add i32 %t12, %t13
  %t15 = call i32 @"??$kind@H@@YAHAEBU?$Ref@H@@@Z"(ptr %v42)
  %t16 = mul nsw i32 %t15, 10000
  %t17 = add i32 %t14, %t16
  %t18 = call i32 @"??$kind@H@@YAHAEBU?$Ref@U?$Ref@H@@@@@Z"(ptr %v43)
  %t19 = mul nsw i32 %t18, 100000
  %t20 = add i32 %t17, %t19
  %t21 = call i32 @"??$kind@H@@YAHAEBU?$Ref@H@@@Z"(ptr %v44)
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = add i32 %t20, %t22
  %t24 = call i32 @"??$kind@H@@YAHAEBU?$Ref@U?$Ref@H@@@@@Z"(ptr %v45)
  %t25 = mul nsw i32 %t24, 10000000
  %t26 = add i32 %t23, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0?$Ref@H@@QEAA@AEBH@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Ref@H@@QEAA@AEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ref@U?$Ref@H@@@@QEAA@V?$initializer_list@U?$Ref@H@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v29, align 8
  %t3 = call i64 @"?size@?$initializer_list@U?$Ref@H@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  %t5 = add i32 100, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Ref@U?$Ref@H@@@@QEAA@V?$initializer_list@U?$Ref@H@@@std@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kind@H@@YAHAEBU?$Ref@U?$Ref@H@@@@@Z"(ptr %a0) comdat {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  ret i32 2
}

$"??$kind@H@@YAHAEBU?$Ref@U?$Ref@H@@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kind@H@@YAHAEBU?$Ref@H@@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  ret i32 1
}

$"??$kind@H@@YAHAEBU?$Ref@H@@@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@U?$Ref@H@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  %t8 = sdiv exact i64 %t7, 4
  ret i64 %t8
}

$"?size@?$initializer_list@U?$Ref@H@@@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

