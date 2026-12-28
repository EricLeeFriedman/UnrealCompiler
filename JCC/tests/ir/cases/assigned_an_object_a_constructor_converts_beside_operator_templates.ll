target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0PM@@QEAA@XZ"(ptr %v78)
  %t1 = call ptr @"??0PM@@QEAA@XZ"(ptr %v79)
  store i32 3, ptr %v78, align 4
  call void @"?inverse@?$PBase@UPM@@@@QEBA?AU?$Inverse@UPM@@@@XZ"(ptr %v78, ptr sret([8 x i8]) align 8 %m1)
  %t2 = call ptr @"??$?0UPM@@@PM@@QEAA@AEBU?$InvImpl@UPM@@UStorage@@@@@Z"(ptr %m0, ptr %m1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v79, ptr align 4 %m0, i64 4, i1 false)
  %t3 = call ptr @"??0PM2@@QEAA@XZ"(ptr %v80)
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 4, i1 false)
  store i32 9, ptr %v81, align 4
  %t4 = call ptr @"??$?0H@PM2@@QEAA@AEBU?$Inv2@H@@@Z"(ptr %m2, ptr %v81)
  %t5 = load i32, ptr %m2, align 4
  store i32 %t5, ptr %v80, align 4
  %t6 = load i32, ptr %v79, align 4
  %t7 = mul nsw i32 %t6, 1000
  %t8 = load i32, ptr %v80, align 4
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0PM@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0PM@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?inverse@?$PBase@UPM@@@@QEBA?AU?$Inverse@UPM@@@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"?derived@?$EBase@UPM@@@@QEBAAEBUPM@@XZ"(ptr %t0)
  %t2 = call ptr @"??0?$Inverse@UPM@@@@QEAA@AEBUPM@@@Z"(ptr %ret, ptr %t1)
  ret void
}

$"?inverse@?$PBase@UPM@@@@QEBA?AU?$Inverse@UPM@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UPM@@@PM@@QEAA@AEBU?$InvImpl@UPM@@UStorage@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v49, align 8
  %t3 = call ptr @"?derived@?$EBase@U?$Inverse@UPM@@@@@@QEBAAEBU?$Inverse@UPM@@@@XZ"(ptr %t2)
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = sub nsw i32 0, %t5
  store i32 %t6, ptr %t1, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??$?0UPM@@@PM@@QEAA@AEBU?$InvImpl@UPM@@UStorage@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0PM2@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0PM2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0H@PM2@@QEAA@AEBU?$Inv2@H@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v70, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v70, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0H@PM2@@QEAA@AEBU?$Inv2@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?derived@?$EBase@UPM@@@@QEBAAEBUPM@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?derived@?$EBase@UPM@@@@QEBAAEBUPM@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Inverse@UPM@@@@QEAA@AEBUPM@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Inverse@UPM@@@@QEAA@AEBUPM@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?derived@?$EBase@U?$Inverse@UPM@@@@@@QEBAAEBU?$Inverse@UPM@@@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?derived@?$EBase@U?$Inverse@UPM@@@@@@QEBAAEBU?$Inverse@UPM@@@@XZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

