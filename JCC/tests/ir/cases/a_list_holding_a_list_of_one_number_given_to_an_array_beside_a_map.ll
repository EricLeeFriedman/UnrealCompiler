target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [16 x i8], align 8
  %v82 = alloca i32, align 4
  store i32 4, ptr %v82, align 4
  %t0 = load i32, ptr %v82, align 4
  %t1 = call ptr @"??0Arg@@QEAA@H@Z"(ptr %m2, i32 %t0)
  store ptr %m2, ptr %m1, align 8
  %t2 = getelementptr inbounds i8, ptr %m1, i64 8
  store i64 1, ptr %t2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m3, ptr align 8 %m1, i64 16, i1 false)
  %t3 = call ptr @"??0?$Arr@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %m0, ptr %m3)
  %t4 = call i32 @"?format@@YAHPEBDAEBU?$Arr@UArg@@@@@Z"(ptr @.str.0, ptr %m0)
  %t5 = mul nsw i32 %t4, 10
  %t6 = call ptr @"??0Arg@@QEAA@N@Z"(ptr %m6, double 0x4004000000000000)
  store ptr %m6, ptr %m5, align 8
  %t7 = getelementptr inbounds i8, ptr %m5, i64 8
  store i64 1, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m5, i64 16, i1 false)
  %t8 = call ptr @"??0?$Arr@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %m4, ptr %m7)
  %t9 = call i32 @"?format@@YAHPEBDAEBU?$Arr@UArg@@@@@Z"(ptr @.str.1, ptr %m4)
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v33, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v33, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Arg@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Arr@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v58, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v58, align 8
  %t3 = call i64 @"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ"(ptr %t2)
  %t4 = trunc i64 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr null, ptr %t5, align 8
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Arr@UArg@@@@QEAA@V?$initializer_list@UArg@@@std@@@Z" = comdat any

define internal i32 @"?format@@YAHPEBDAEBU?$Arr@UArg@@@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v78 = alloca ptr, align 8
  %v79 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  store ptr %a1, ptr %v79, align 8
  %t0 = load ptr, ptr %v79, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??0Arg@@QEAA@N@Z"(ptr %this, double %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store double %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load double, ptr %v35, align 8
  %t3 = fptosi double %t2 to i32
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Arg@@QEAA@N@Z" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UArg@@@std@@QEBA_KXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"y\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

