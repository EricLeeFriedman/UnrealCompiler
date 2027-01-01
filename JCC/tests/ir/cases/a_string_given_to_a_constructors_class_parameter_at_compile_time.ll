target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v31 = alloca ptr, align 8
  %t0 = call i32 @"??$constant@$0JFPHCJJD@@@YAIXZ"()
  %t1 = urem i32 %t0, 1000
  %t2 = call i32 @"??$constant@$0FHGHPLHF@@@YAIXZ"()
  %t3 = urem i32 %t2, 7
  %t4 = add i32 %t1, %t3
  %t5 = call ptr @"??0Wrapper@@QEAA@PEBD@Z"(ptr %m1, ptr @.str.0)
  %t6 = call ptr @"??0Referred@@QEAA@AEBUWrapper@@@Z"(ptr %m0, ptr %m1)
  %t7 = load i32, ptr %m0, align 4
  %t8 = add i32 %t4, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$constant@$0JFPHCJJD@@@YAIXZ"() comdat {
L0:
  ret i32 2516003219
}

$"??$constant@$0JFPHCJJD@@@YAIXZ" = comdat any

define linkonce_odr dso_local i32 @"??$constant@$0FHGHPLHF@@@YAIXZ"() comdat {
L0:
  ret i32 1466432373
}

$"??$constant@$0FHGHPLHF@@@YAIXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Wrapper@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v13, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Wrapper@@QEAA@PEBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Referred@@QEAA@AEBUWrapper@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v25, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = sext i32 0 to i64
  %t5 = getelementptr inbounds i8, ptr %t3, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  store i32 %t7, ptr %t1, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Referred@@QEAA@AEBUWrapper@@@Z" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"q\00", align 1

