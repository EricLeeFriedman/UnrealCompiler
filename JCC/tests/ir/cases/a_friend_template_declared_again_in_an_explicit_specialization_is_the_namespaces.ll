target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v52 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v52, i8 0, i64 8, i1 false)
  store double 0x3FF0000000000000, ptr %v52, align 8
  %t0 = call ptr @"?Copy@?$Map@N@N@@QEBAPEAU12@XZ"(ptr %v52)
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t3 = call ptr @"??$Make@HUArgs@N@@@N@@YAPEAU?$Map@H@0@AEBUArgs@0@@Z"(ptr %m0)
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define linkonce_odr dso_local ptr @"?Copy@?$Map@N@N@@QEBAPEAU12@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v50 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 7, ptr %v50, align 4
  %t0 = getelementptr inbounds i8, ptr %v50, i64 4
  store i32 0, ptr %t0, align 4
  %t1 = call ptr @"??$Make@NUCArgs@?$Map@N@N@@@N@@YAPEAU?$Map@N@0@AEBUCArgs@10@@Z"(ptr %v50)
  ret ptr %t1
}

$"?Copy@?$Map@N@N@@QEBAPEAU12@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Make@HUArgs@N@@@N@@YAPEAU?$Map@H@0@AEBUArgs@0@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?m@?1???$Make@HUArgs@N@@@N@@YAPEAU?$Map@H@1@AEBUArgs@1@@Z@4U21@A", align 4
  ret ptr @"?m@?1???$Make@HUArgs@N@@@N@@YAPEAU?$Map@H@1@AEBUArgs@1@@Z@4U21@A"
}

$"??$Make@HUArgs@N@@@N@@YAPEAU?$Map@H@0@AEBUArgs@0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Make@NUCArgs@?$Map@N@N@@@N@@YAPEAU?$Map@N@0@AEBUCArgs@10@@Z"(ptr %a0) comdat {
L0:
  %v32 = alloca ptr, align 8
  store ptr %a0, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sitofp i32 %t1 to double
  store double %t2, ptr @"?m@?1???$Make@NUCArgs@?$Map@N@N@@@N@@YAPEAU?$Map@N@1@AEBUCArgs@21@@Z@4U21@A", align 8
  ret ptr @"?m@?1???$Make@NUCArgs@?$Map@N@N@@@N@@YAPEAU?$Map@N@1@AEBUCArgs@21@@Z@4U21@A"
}

$"??$Make@NUCArgs@?$Map@N@N@@@N@@YAPEAU?$Map@N@0@AEBUCArgs@10@@Z" = comdat any

$"?m@?1???$Make@HUArgs@N@@@N@@YAPEAU?$Map@H@1@AEBUArgs@1@@Z@4U21@A" = comdat any

@"?m@?1???$Make@HUArgs@N@@@N@@YAPEAU?$Map@H@1@AEBUArgs@1@@Z@4U21@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?m@?1???$Make@NUCArgs@?$Map@N@N@@@N@@YAPEAU?$Map@N@1@AEBUCArgs@21@@Z@4U21@A" = comdat any

@"?m@?1???$Make@NUCArgs@?$Map@N@N@@@N@@YAPEAU?$Map@N@1@AEBUCArgs@21@@Z@4U21@A" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

