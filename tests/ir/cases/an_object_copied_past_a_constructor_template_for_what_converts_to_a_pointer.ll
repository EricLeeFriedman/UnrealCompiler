target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?f1@@YAHAEAUHolder@@@Z"(ptr %a0) {
L0:
  %v68 = alloca ptr, align 8
  %v70 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v68, align 8
  %t0 = load ptr, ptr %v68, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v70, ptr align 8 %t0, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v70, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = call zeroext i1 @"?IsValid@?$Weak@UObject@@@@QEBA_NXZ"(ptr %v70)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?f2@@YAHAEAUHolder@@@Z"(ptr %a0) {
L0:
  %v71 = alloca ptr, align 8
  %v73 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v71, align 8
  %t0 = load ptr, ptr %v71, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v73, ptr align 8 %t0, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr %v73, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = call zeroext i1 @"?IsValid@?$Weak@UObject@@@@QEBA_NXZ"(ptr %v73)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define dso_local i32 @"?f3@@YAHAEAUHolder@@@Z"(ptr %a0) {
L0:
  %v74 = alloca ptr, align 8
  %v76 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call ptr @"??$?0PEAUObject@@$0A@@?$Weak@UObject@@@@QEAA@PEAUObject@@@Z"(ptr %v76, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %v76, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call zeroext i1 @"?IsValid@?$Weak@UObject@@@@QEBA_NXZ"(ptr %v76)
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?f4@@YAHAEAUHolder@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v77 = alloca ptr, align 8
  %v79 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 24
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %t1, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 8
  %t3 = call ptr @"??$?0U?$ObjPtr@UDerived@@@@$0A@@?$Weak@UObject@@@@QEAA@U?$ObjPtr@UDerived@@@@@Z"(ptr %v79, i64 %t2)
  %t4 = getelementptr inbounds i8, ptr %v79, i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 10
  %t7 = call zeroext i1 @"?IsValid@?$Weak@UObject@@@@QEBA_NXZ"(ptr %v79)
  %t8 = zext i1 %t7 to i32
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define dso_local i32 @"?f5@@YAHAEAUHolder@@@Z"(ptr %a0) {
L0:
  %v80 = alloca ptr, align 8
  %v82 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v80, align 8
  %t0 = load ptr, ptr %v80, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = call ptr @"??$?0UDerived@@$0A@@?$Weak@UObject@@@@QEAA@AEBU?$Weak@UDerived@@@@@Z"(ptr %v82, ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %v82, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10
  %t6 = call zeroext i1 @"?IsValid@?$Weak@UObject@@@@QEBA_NXZ"(ptr %v82)
  %t7 = zext i1 %t6 to i32
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local i32 @"?f6@@YAHAEBU?$ObjPtr@UDerived@@@@@Z"(ptr %a0) {
L0:
  %v83 = alloca ptr, align 8
  store ptr %a0, ptr %v83, align 8
  %t0 = load ptr, ptr %v83, align 8
  %t1 = call ptr @"??B?$ObjPtr@UDerived@@@@QEBAPEAUDerived@@XZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %v83, align 8
  %t4 = call zeroext i1 @"??B?$ObjPtr@UDerived@@@@QEBA_NXZ"(ptr %t3)
  %t5 = zext i1 %t4 to i32
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v86 = alloca [8 x i8], align 4
  %v87 = alloca [48 x i8], align 8
  %t0 = getelementptr inbounds i8, ptr %v86, i64 4
  store i32 0, ptr %t0, align 4
  store i32 4, ptr %v86, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v87, i8 0, i64 48, i1 false)
  %t1 = call ptr @"??0WeakBase@@QEAA@XZ"(ptr %v87)
  %t2 = getelementptr inbounds i8, ptr %v87, i64 24
  %t3 = getelementptr inbounds i8, ptr %v87, i64 32
  %t4 = call ptr @"??0WeakBase@@QEAA@XZ"(ptr %t3)
  %t5 = call ptr @"??$?0PEAUDerived@@$0A@@?$Weak@UObject@@@@QEAA@PEAUDerived@@@Z"(ptr %m0, ptr %v86)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v87, ptr align 8 %m0, i64 16, i1 false)
  %t6 = getelementptr inbounds i8, ptr %v87, i64 16
  store ptr %v86, ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v87, i64 24
  store ptr %v86, ptr %t7, align 8
  %t8 = call ptr @"??$?0PEAUDerived@@$0A@@?$Weak@UDerived@@@@QEAA@PEAUDerived@@@Z"(ptr %m1, ptr %v86)
  %t9 = getelementptr inbounds i8, ptr %v87, i64 32
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t9, ptr align 8 %m1, i64 16, i1 false)
  %t10 = call i32 @"?f1@@YAHAEAUHolder@@@Z"(ptr %v87)
  %t11 = call i32 @"?f2@@YAHAEAUHolder@@@Z"(ptr %v87)
  %t12 = mul nsw i32 3, %t11
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?f3@@YAHAEAUHolder@@@Z"(ptr %v87)
  %t15 = mul nsw i32 5, %t14
  %t16 = add nsw i32 %t13, %t15
  %t17 = call i32 @"?f4@@YAHAEAUHolder@@@Z"(ptr %v87)
  %t18 = mul nsw i32 7, %t17
  %t19 = add nsw i32 %t16, %t18
  %t20 = call i32 @"?f5@@YAHAEAUHolder@@@Z"(ptr %v87)
  %t21 = mul nsw i32 11, %t20
  %t22 = add nsw i32 %t19, %t21
  %t23 = getelementptr inbounds i8, ptr %v87, i64 24
  %t24 = call i32 @"?f6@@YAHAEBU?$ObjPtr@UDerived@@@@@Z"(ptr %t23)
  %t25 = mul nsw i32 1000, %t24
  %t26 = add nsw i32 %t22, %t25
  %t27 = zext i1 true to i32
  %t28 = mul nsw i32 2, %t27
  %t29 = zext i1 false to i32
  %t30 = add nsw i32 %t29, %t28
  %t31 = mul nsw i32 100000, %t30
  %t32 = add nsw i32 %t26, %t31
  ret i32 %t32
}

define linkonce_odr dso_local zeroext i1 @"?IsValid@?$Weak@UObject@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"?IsValid@?$Weak@UObject@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAUObject@@$0A@@?$Weak@UObject@@@@QEAA@PEAUObject@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v52, align 8
  %t3 = call ptr @"??0WeakBase@@QEAA@PEBUObject@@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 2, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0PEAUObject@@$0A@@?$Weak@UObject@@@@QEAA@PEAUObject@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0U?$ObjPtr@UDerived@@@@$0A@@?$Weak@UObject@@@@QEAA@U?$ObjPtr@UDerived@@@@@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??B?$ObjPtr@UDerived@@@@QEBAPEAUDerived@@XZ"(ptr %v52)
  %t3 = call ptr @"??0WeakBase@@QEAA@PEBUObject@@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 2, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0U?$ObjPtr@UDerived@@@@$0A@@?$Weak@UObject@@@@QEAA@U?$ObjPtr@UDerived@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UDerived@@$0A@@?$Weak@UObject@@@@QEAA@AEBU?$Weak@UDerived@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v57, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %t1, ptr align 8 %t2, i64 16, i1 false)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 8
  store i32 3, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??$?0UDerived@@$0A@@?$Weak@UObject@@@@QEAA@AEBU?$Weak@UDerived@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??B?$ObjPtr@UDerived@@@@QEBAPEAUDerived@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$ObjPtr@UDerived@@@@QEBAPEAUDerived@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$ObjPtr@UDerived@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??B?$ObjPtr@UDerived@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??0WeakBase@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0WeakBase@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAUDerived@@$0A@@?$Weak@UObject@@@@QEAA@PEAUDerived@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v52, align 8
  %t3 = call ptr @"??0WeakBase@@QEAA@PEBUObject@@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 2, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0PEAUDerived@@$0A@@?$Weak@UObject@@@@QEAA@PEAUDerived@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0PEAUDerived@@$0A@@?$Weak@UDerived@@@@QEAA@PEAUDerived@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v52, align 8
  %t3 = call ptr @"??0WeakBase@@QEAA@PEBUObject@@@Z"(ptr %t1, ptr %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  store i32 2, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??$?0PEAUDerived@@$0A@@?$Weak@UDerived@@@@QEAA@PEAUDerived@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0WeakBase@@QEAA@PEBUObject@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v38, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0WeakBase@@QEAA@PEBUObject@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

