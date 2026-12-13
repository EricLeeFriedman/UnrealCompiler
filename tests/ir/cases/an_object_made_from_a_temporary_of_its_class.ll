target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v69 = alloca [8 x i8], align 4
  %v70 = alloca [8 x i8], align 4
  %v71 = alloca [16 x i8], align 8
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca [8 x i8], align 8
  %v74 = alloca [16 x i8], align 8
  %t0 = call ptr @"??0Two@@QEAA@HH@Z"(ptr %v69, i32 7, i32 8)
  %t1 = call ptr @"??0Holds@@QEAA@H@Z"(ptr %v70, i32 1)
  %t2 = load i32, ptr %v69, align 4
  %t3 = getelementptr inbounds i8, ptr %v69, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v70, align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = getelementptr inbounds i8, ptr %v70, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = icmp ne i32 %t10, 18
  br i1 %t11, label %L1, label %L2
L1:
  %t12 = sub nsw i32 0, 5
  ret i32 %t12
L2:
  %t13 = call ptr @"??0?$Handle@UBase@@@@QEAA@XZ"(ptr %v71)
  store i32 4, ptr %v72, align 4
  %t14 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 5, ptr %t14, align 4
  %t15 = call ptr @"??0?$Ser@UDerived@@@@QEAA@XZ"(ptr %v73)
  call void @"?Set@?$Ser@UDerived@@@@QEAAXPEBUDerived@@@Z"(ptr %v73, ptr %v72)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v73, i64 8, i1 false)
  %t16 = load i64, ptr %m0, align 8
  %t17 = call ptr @"??$?0UDerived@@@?$Handle@UBase@@@@QEAA@V?$Ser@UDerived@@@@H@Z"(ptr %v74, i64 %t16, i32 3)
  %t18 = call zeroext i1 @"??B?$Ser@UBase@@@@QEBA_NXZ"(ptr %v71)
  br i1 %t18, label %L3, label %L4
L3:
  br label %L5
L4:
  br label %L5
L5:
  %t19 = phi i32 [ 100, %L3 ], [ 7, %L4 ]
  %t20 = call ptr @"?Get@?$Ser@UBase@@@@QEBAPEBUBase@@XZ"(ptr %v74)
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t19, %t22
  %t24 = getelementptr inbounds i8, ptr %v74, i64 8
  %t25 = load i32, ptr %t24, align 4
  %t26 = mul nsw i32 %t25, 1000
  %t27 = add nsw i32 %t23, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??0Two@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v60 = alloca i32, align 4
  %v61 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v60, align 4
  store i32 %a1, ptr %v61, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v60, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v61, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Two@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Holds@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v66, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v66, align 4
  %t3 = load i32, ptr %v66, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0Two@@QEAA@HH@Z"(ptr %t1, i32 %t2, i32 %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Holds@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Handle@UBase@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0?$Ser@UBase@@@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Handle@UBase@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ser@UDerived@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Ser@UDerived@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?Set@?$Ser@UDerived@@@@QEAAXPEBUDerived@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  ret void
}

$"?Set@?$Ser@UDerived@@@@QEAAXPEBUDerived@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UDerived@@@?$Handle@UBase@@@@QEAA@V?$Ser@UDerived@@@@H@Z"(ptr %this, i64 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca [8 x i8], align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v52, align 8
  store i32 %a1, ptr %v53, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"??$?BUBase@@@?$Ser@UDerived@@@@QEBA?AV?$Ser@UBase@@@@XZ"(ptr %v52, ptr sret([8 x i8]) align 8 %t1)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v53, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0UDerived@@@?$Handle@UBase@@@@QEAA@V?$Ser@UDerived@@@@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$Ser@UBase@@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"??B?$Ser@UBase@@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$Ser@UBase@@@@QEBAPEBUBase@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?Get@?$Ser@UBase@@@@QEBAPEBUBase@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Ser@UBase@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Ser@UBase@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??$?BUBase@@@?$Ser@UDerived@@@@QEBA?AV?$Ser@UBase@@@@XZ"(ptr %this, ptr sret([8 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr %v36, align 8
  %t2 = call ptr @"??0?$Ser@UBase@@@@QEAA@XZ"(ptr %v37)
  %t3 = load ptr, ptr %v36, align 8
  call void @"?Set@?$Ser@UBase@@@@QEAAXPEBUBase@@@Z"(ptr %v37, ptr %t3)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v37, i64 8, i1 false)
  ret void
}

$"??$?BUBase@@@?$Ser@UDerived@@@@QEBA?AV?$Ser@UBase@@@@XZ" = comdat any

define linkonce_odr dso_local void @"?Set@?$Ser@UBase@@@@QEAAXPEBUBase@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr %t0, ptr %t1, align 8
  ret void
}

$"?Set@?$Ser@UBase@@@@QEAAXPEBUBase@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

