target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?reg@@YAHHUConditions@@@Z"(i32 %a0, i32 %a1) {
L0:
  %v43 = alloca i32, align 4
  %v44 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v43, align 4
  store i32 %a1, ptr %v44, align 4
  %t0 = load i32, ptr %v43, align 4
  %t1 = load i32, ptr %v44, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define dso_local i32 @"?column@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0?$TColumn@UA@@$2U?$TVariantName@$0A@@@3D0A@@@@@@QEAA@XZ"(ptr %m2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %m2, i64 4, i1 false)
  %t1 = load i32, ptr %m1, align 4
  %t2 = call ptr @"??0Conditions@@QEAA@UBase@@@Z"(ptr %m0, i32 %t1)
  %t3 = load i32, ptr %m0, align 4
  %t4 = call i32 @"?reg@@YAHHUConditions@@@Z"(i32 1, i32 %t3)
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v92 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 4, i1 false)
  %t0 = call i32 @"??$f@$2UV@@H02@@@YAHXZ"()
  %t1 = call i32 @"??$f@$2UV@@H0?1@@@YAHXZ"()
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$f@$2UV@@H0A@@@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$g@$2UW@@3D0GB@@0A@@0A@@@_N00@@@YAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  %t7 = call i32 @"??$h@$2UE@@@@@YAHXZ"()
  %t8 = add nsw i32 %t6, %t7
  %t9 = call i32 @"??$j@$2UN@@2UV@@H0A@@2UE@@@@@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  %t11 = call i32 @"??$j@$2UN@@2UV@@H03@2UE@@@@@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  %t13 = call i32 @"??$k@$2UM@@I01_J02C0?0@@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v92, i64 4, i1 false)
  %t15 = load i32, ptr %m0, align 4
  %t16 = call i32 @"??$held@H$2UV@@H06@@@YAHU?$Holder@H$2UV@@H06@@@@Z"(i32 %t15)
  %t17 = add nsw i32 %t14, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??0?$TColumn@UA@@$2U?$TVariantName@$0A@@@3D0A@@@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"?Get@A@@SAHXZ"()
  %t2 = call ptr @"??0Base@@IEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$TColumn@UA@@$2U?$TVariantName@$0A@@@3D0A@@@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Conditions@@QEAA@UBase@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v37, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Conditions@@QEAA@UBase@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$f@$2UV@@H02@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$f@$2UV@@H02@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$2UV@@H0?1@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$f@$2UV@@H0?1@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$f@$2UV@@H0A@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$f@$2UV@@H0A@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$g@$2UW@@3D0GB@@0A@@0A@@@_N00@@@YAHXZ"() comdat {
L0:
  ret i32 2
}

$"??$g@$2UW@@3D0GB@@0A@@0A@@@_N00@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$h@$2UE@@@@@YAHXZ"() comdat {
L0:
  ret i32 3
}

$"??$h@$2UE@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$j@$2UN@@2UV@@H0A@@2UE@@@@@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$j@$2UN@@2UV@@H0A@@2UE@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$j@$2UN@@2UV@@H03@2UE@@@@@@YAHXZ"() comdat {
L0:
  ret i32 4
}

$"??$j@$2UN@@2UV@@H03@2UE@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@$2UM@@I01_J02C0?0@@@YAHXZ"() comdat {
L0:
  ret i32 5
}

$"??$k@$2UM@@I01_J02C0?0@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$held@H$2UV@@H06@@@YAHU?$Holder@H$2UV@@H06@@@@Z"(i32 %a0) comdat {
L0:
  %v88 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v88, align 4
  ret i32 6
}

$"??$held@H$2UV@@H06@@@YAHU?$Holder@H$2UV@@H06@@@@Z" = comdat any

define linkonce_odr dso_local i32 @"?Get@A@@SAHXZ"() comdat {
L0:
  ret i32 5
}

$"?Get@A@@SAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@IEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@IEAA@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

