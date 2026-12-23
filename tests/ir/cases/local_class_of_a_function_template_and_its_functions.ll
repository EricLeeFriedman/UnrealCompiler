target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$swapped@UTT@@@@YAHXZ"()
  %t1 = call i32 @"??$assigned@H@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$swapped@UTT@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v63 = alloca [4 x i8], align 4
  %v64 = alloca [4 x i8], align 4
  %v65 = alloca i32, align 4
  %t0 = call ptr @"??0?$Vec@H@@QEAA@H@Z"(ptr %m0, i32 3)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??0?$Base@Vac@?1???$swapped@UTT@@@@YAHXZ@@@QEAA@Vac@?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %v63, i32 %t1)
  %t3 = call ptr @"??0?$Vec@H@@QEAA@H@Z"(ptr %m1, i32 4)
  %t4 = load i32, ptr %m1, align 4
  %t5 = call ptr @"??0?$Base@Vac@?1???$swapped@UTT@@@@YAHXZ@@@QEAA@Vac@?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %v64, i32 %t4)
  call void @"?swap@?$Base@Vac@?1???$swapped@UTT@@@@YAHXZ@@@QEAAXAEAU1@@Z"(ptr %v63, ptr %v64)
  %t6 = load i32, ptr %v63, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = load i32, ptr %v64, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v65, align 4
  %t10 = call ptr @"??4?$Base@Vac@?1???$swapped@UTT@@@@YAHXZ@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v64, ptr %v63)
  %t11 = load i32, ptr %v65, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = load i32, ptr %v64, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v63, align 4
  %t17 = add nsw i32 %t15, %t16
  %t18 = sub nsw i32 %t17, 4000
  ret i32 %t18
}

$"??$swapped@UTT@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@H@@YAHXZ"() comdat {
L0:
  %v90 = alloca [4 x i8], align 4
  %v91 = alloca [4 x i8], align 4
  %v92 = alloca i32, align 4
  %t0 = call ptr @"??0Plain@@QEAA@H@Z"(ptr %v90, i32 3)
  %t1 = call ptr @"??0Plain@@QEAA@H@Z"(ptr %v91, i32 4)
  %t2 = call i32 @"??$assign@Uac@?1???$assigned@H@@YAHXZ@@@YAHAEAUac@?1???$assigned@H@@YAHXZ@0@Z"(ptr %v90, ptr %v91)
  store i32 %t2, ptr %v92, align 4
  %t3 = load i32, ptr %v90, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v92, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

$"??$assigned@H@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Vec@H@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Vec@H@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Base@Vac@?1???$swapped@UTT@@@@YAHXZ@@@QEAA@Vac@?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v41 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v41, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v41, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Base@Vac@?1???$swapped@UTT@@@@YAHXZ@@@QEAA@Vac@?1???$swapped@UTT@@@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"?swap@?$Base@Vac@?1???$swapped@UTT@@@@YAHXZ@@@QEAAXAEAU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v45, align 8
  call void @"??$sw@Vac@?1???$swapped@UTT@@@@YAHXZ@@@YAXAEAVac@?1???$swapped@UTT@@@@YAHXZ@0@Z"(ptr %t0, ptr %t1)
  ret void
}

$"?swap@?$Base@Vac@?1???$swapped@UTT@@@@YAHXZ@@@QEAAXAEAU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4?$Base@Vac@?1???$swapped@UTT@@@@YAHXZ@@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??4ac@?1???$swapped@UTT@@@@YAHXZ@QEAAAEAV0?1???$swapped@UTT@@@@YAHXZ@$$QEAV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %t1, ptr %t0)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??4?$Base@Vac@?1???$swapped@UTT@@@@YAHXZ@@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Plain@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v69, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v69, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Plain@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"??$assign@Uac@?1???$assigned@H@@YAHXZ@@@YAHAEAUac@?1???$assigned@H@@YAHXZ@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v76 = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  store ptr %a1, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load ptr, ptr %v76, align 8
  %t2 = call ptr @"??4ac@?1???$assigned@H@@YAHXZ@QEAAAEAU0?1???$assigned@H@@YAHXZ@AEBU0?1???$assigned@H@@YAHXZ@@Z"(ptr %t1, ptr %t0)
  %t3 = load ptr, ptr %v76, align 8
  %t4 = load ptr, ptr %v77, align 8
  %t5 = call i32 @"?f@ac@?1???$assigned@H@@YAHXZ@QEAAHAEBU1?1???$assigned@H@@YAHXZ@@Z"(ptr %t3, ptr %t4)
  ret i32 %t5
}

$"??$assign@Uac@?1???$assigned@H@@YAHXZ@@@YAHAEAUac@?1???$assigned@H@@YAHXZ@0@Z" = comdat any

define linkonce_odr dso_local void @"??$sw@Vac@?1???$swapped@UTT@@@@YAHXZ@@@YAXAEAVac@?1???$swapped@UTT@@@@YAHXZ@0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v35 = alloca [4 x i8], align 4
  store ptr %a0, ptr %v31, align 8
  store ptr %a1, ptr %v32, align 8
  %t0 = load ptr, ptr %v31, align 8
  %t1 = call ptr @"??$mv@Vac@?1???$swapped@UTT@@@@YAHXZ@@@YA$$QEAVac@?1???$swapped@UTT@@@@YAHXZ@AEAV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %t0)
  %t2 = call ptr @"??0ac@?1???$swapped@UTT@@@@YAHXZ@QEAA@$$QEAV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %v35, ptr %t1)
  %t3 = load ptr, ptr %v32, align 8
  %t4 = call ptr @"??$mv@Vac@?1???$swapped@UTT@@@@YAHXZ@@@YA$$QEAVac@?1???$swapped@UTT@@@@YAHXZ@AEAV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %t3)
  %t5 = load ptr, ptr %v31, align 8
  %t6 = call ptr @"??4ac@?1???$swapped@UTT@@@@YAHXZ@QEAAAEAV0?1???$swapped@UTT@@@@YAHXZ@$$QEAV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %t5, ptr %t4)
  %t7 = call ptr @"??$mv@Vac@?1???$swapped@UTT@@@@YAHXZ@@@YA$$QEAVac@?1???$swapped@UTT@@@@YAHXZ@AEAV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %v35)
  %t8 = load ptr, ptr %v32, align 8
  %t9 = call ptr @"??4ac@?1???$swapped@UTT@@@@YAHXZ@QEAAAEAV0?1???$swapped@UTT@@@@YAHXZ@$$QEAV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %t8, ptr %t7)
  ret void
}

$"??$sw@Vac@?1???$swapped@UTT@@@@YAHXZ@@@YAXAEAVac@?1???$swapped@UTT@@@@YAHXZ@0@Z" = comdat any

define linkonce_odr dso_local ptr @"??4ac@?1???$swapped@UTT@@@@YAHXZ@QEAAAEAV0?1???$swapped@UTT@@@@YAHXZ@$$QEAV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v61 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v61, align 8
  %t2 = call ptr @"??4ac@?1???$swapped@UTT@@@@YAHXZ@QEAAAEAV0?1???$swapped@UTT@@@@YAHXZ@AEBV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %t0, ptr %t1)
  ret ptr %t2
}

$"??4ac@?1???$swapped@UTT@@@@YAHXZ@QEAAAEAV0?1???$swapped@UTT@@@@YAHXZ@$$QEAV0?1???$swapped@UTT@@@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4ac@?1???$assigned@H@@YAHXZ@QEAAAEAU0?1???$assigned@H@@YAHXZ@AEBU0?1???$assigned@H@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v86, align 8
  %t0 = load ptr, ptr %v86, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??4ac@?1???$assigned@H@@YAHXZ@QEAAAEAU0?1???$assigned@H@@YAHXZ@AEBU0?1???$assigned@H@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@ac@?1???$assigned@H@@YAHXZ@QEAAHAEBU1?1???$assigned@H@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v88, align 8
  ret i32 2
}

$"?f@ac@?1???$assigned@H@@YAHXZ@QEAAHAEBU1?1???$assigned@H@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$mv@Vac@?1???$swapped@UTT@@@@YAHXZ@@@YA$$QEAVac@?1???$swapped@UTT@@@@YAHXZ@AEAV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  ret ptr %t0
}

$"??$mv@Vac@?1???$swapped@UTT@@@@YAHXZ@@@YA$$QEAVac@?1???$swapped@UTT@@@@YAHXZ@AEAV0?1???$swapped@UTT@@@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ac@?1???$swapped@UTT@@@@YAHXZ@QEAA@$$QEAV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v59, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v59, align 8
  %t2 = load i32, ptr %t1, align 4
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0ac@?1???$swapped@UTT@@@@YAHXZ@QEAA@$$QEAV0?1???$swapped@UTT@@@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4ac@?1???$swapped@UTT@@@@YAHXZ@QEAAAEAV0?1???$swapped@UTT@@@@YAHXZ@AEBV0?1???$swapped@UTT@@@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t0, align 4
  store i32 %t2, ptr %t1, align 4
  ret ptr %t1
}

$"??4ac@?1???$swapped@UTT@@@@YAHXZ@QEAAAEAV0?1???$swapped@UTT@@@@YAHXZ@AEBV0?1???$swapped@UTT@@@@YAHXZ@@Z" = comdat any

