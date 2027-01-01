target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [3 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [1 x i8], align 1
  %v44 = alloca [4 x i8], align 4
  %v45 = alloca [4 x i8], align 4
  store i8 97, ptr %m1, align 1
  %t0 = getelementptr inbounds i8, ptr %m1, i64 1
  store i8 98, ptr %t0, align 1
  %t1 = getelementptr inbounds i8, ptr %m1, i64 2
  store i8 99, ptr %t1, align 1
  store ptr %m1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  %t3 = getelementptr inbounds i8, ptr %m1, i64 3
  store ptr %t3, ptr %t2, align 8
  %t4 = load i8, ptr %m2, align 1
  %t5 = call ptr @"??$?0$03D$$VH@var@@QEAA@U?$idx@$03@@V?$initializer_list@D@std@@@Z"(ptr %v44, i8 %t4, ptr %m0)
  store i32 7, ptr %m3, align 4
  %t6 = load i8, ptr %m4, align 1
  %t7 = call ptr @"??$?0$01H@var@@QEAA@U?$idx@$01@@$$QEAH@Z"(ptr %v45, i8 %t6, ptr %m3)
  %t8 = load i32, ptr %v44, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = load i32, ptr %v45, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"??$?0$03D$$VH@var@@QEAA@U?$idx@$03@@V?$initializer_list@D@std@@@Z"(ptr %this, i8 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v31, align 1
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = mul nsw i32 4, 10
  %t3 = load ptr, ptr %v32, align 8
  %t4 = call ptr @"?end@?$initializer_list@D@std@@QEBAPEBDXZ"(ptr %t3)
  %t5 = load ptr, ptr %v32, align 8
  %t6 = call ptr @"?begin@?$initializer_list@D@std@@QEBAPEBDXZ"(ptr %t5)
  %t7 = ptrtoint ptr %t4 to i64
  %t8 = ptrtoint ptr %t6 to i64
  %t9 = sub i64 %t7, %t8
  %t10 = trunc i64 %t9 to i32
  %t11 = add nsw i32 %t2, %t10
  store i32 %t11, ptr %t1, align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?0$03D$$VH@var@@QEAA@U?$idx@$03@@V?$initializer_list@D@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0$01H@var@@QEAA@U?$idx@$01@@$$QEAH@Z"(ptr %this, i8 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca [1 x i8], align 1
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v38, align 1
  store ptr %a1, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = add nsw i32 100, 2
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$01H@var@@QEAA@U?$idx@$01@@$$QEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@D@std@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@D@std@@QEBAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@D@std@@QEBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@D@std@@QEBAPEBDXZ" = comdat any

