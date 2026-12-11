target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %v109 = alloca [4 x i8], align 4
  %v110 = alloca i32, align 4
  %v111 = alloca [12 x i8], align 4
  %v113 = alloca ptr, align 8
  %v114 = alloca ptr, align 8
  %v115 = alloca ptr, align 8
  %v116 = alloca [1 x i8], align 1
  %v117 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v109, i8 0, i64 4, i1 false)
  store i32 1, ptr %v109, align 4
  store i32 2, ptr %v110, align 4
  %t0 = call ptr @"??0?$Opt@UChanges@@@@QEAA@XZ"(ptr %v111)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v109, i64 4, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m2, i64 4
  %t2 = load i32, ptr %v110, align 4
  store i32 %t2, ptr %t1, align 4
  store ptr %m2, ptr %m1, align 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t4 = call ptr @"??0Map@@QEAA@V?$initializer_list@UPair@@@std@@@Z"(ptr %m0, ptr %m3)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 4
  %t6 = call ptr @"??0Set@@QEAA@XZ"(ptr %t5)
  %t7 = call ptr @"??4?$Opt@UChanges@@@@QEAAAEAU0@$$QEAUChanges@@@Z"(ptr %v111, ptr %m0)
  store ptr @"??RPlain@@QEBAHAEAUOp@@@Z", ptr %v113, align 8
  store ptr @"??APlain@@QEBAHH@Z", ptr %v114, align 8
  store ptr @"??8Plain@@QEBA_NAEBU0@@Z", ptr %v115, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v116, i8 0, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v117, i8 0, i64 4, i1 false)
  store i32 7, ptr %v117, align 4
  %t8 = load i32, ptr %v111, align 4
  %t9 = getelementptr inbounds i8, ptr %v111, i64 8
  %t10 = load i8, ptr %t9, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  %t13 = mul nsw i32 %t12, 10
  %t14 = add nsw i32 %t8, %t13
  %t15 = load ptr, ptr %v113, align 8
  %t16 = call i32 %t15(ptr %v116, ptr %v117)
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr %v114, align 8
  %t20 = call i32 %t19(ptr %v116, i32 3)
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t18, %t21
  %t23 = load ptr, ptr %v115, align 8
  %t24 = call zeroext i1 %t23(ptr %v116, ptr %v116)
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 10000
  %t27 = add nsw i32 %t22, %t26
  %t28 = mul nsw i32 1, 100000
  %t29 = add nsw i32 %t27, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0?$Opt@UChanges@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = call ptr @"??0Map@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call ptr @"??0Set@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = zext i1 false to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0?$Opt@UChanges@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Map@@QEAA@V?$initializer_list@UPair@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = call i64 @"?size@?$initializer_list@UPair@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Map@@QEAA@V?$initializer_list@UPair@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Set@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Set@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??4?$Opt@UChanges@@@@QEAAAEAU0@$$QEAUChanges@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v74 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v74, align 8
  %t0 = load ptr, ptr %v74, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t1, ptr align 4 %t0, i64 8, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = zext i1 true to i8
  store i8 %t4, ptr %t3, align 1
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4?$Opt@UChanges@@@@QEAAAEAU0@$$QEAUChanges@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??RPlain@@QEBAHAEAUOp@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v102 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v102, align 8
  %t0 = load ptr, ptr %v102, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??RPlain@@QEBAHAEAUOp@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??APlain@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v104 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v104, align 4
  %t0 = load i32, ptr %v104, align 4
  %t1 = mul nsw i32 %t0, 2
  ret i32 %t1
}

$"??APlain@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8Plain@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v106 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v106, align 8
  ret i1 true
}

$"??8Plain@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Map@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Map@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UPair@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UPair@@@std@@QEBA_KXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

