target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v78 = alloca i32, align 4
  %v79 = alloca [16 x i8], align 8
  %v80 = alloca [16 x i8], align 8
  store i32 5, ptr %v78, align 4
  %t0 = call ptr @"??0Er@@QEAA@PEAH@Z"(ptr %m0, ptr %v78)
  %t1 = call ptr @"??0EA@@QEAA@$$QEAUEr@@@Z"(ptr %v79, ptr %m0)
  call void @"??1Er@@QEAA@XZ"(ptr %m0)
  %t2 = call ptr @"??$mv@AEAVEA@@@std@@YA$$QEAVEA@@AEAV1@@Z"(ptr %v79)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v80, ptr align 8 %t2, i64 8, i1 false)
  store ptr @"??_7fa@@6B@", ptr %v80, align 8
  store ptr @"??_7?$FA@UEr@@@@6B@", ptr %v80, align 8
  %t3 = getelementptr inbounds i8, ptr %v80, i64 8
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  %t5 = call ptr @"??0Er@@QEAA@$$QEAU0@@Z"(ptr %t3, ptr %t4)
  store ptr @"??_7EA@@6B@", ptr %v80, align 8
  %t6 = call i32 @"??$k@VEA@@@@YAHXZ"()
  %t7 = call i32 @"??$k@V?$AA@AEAY03$$CBD@@@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr %v80, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 2
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr %v80, i32 1)
  %t14 = mul nsw i32 %t13, 1000000
  %t15 = add nsw i32 %t9, %t14
  call void @"??1EA@@UEAA@XZ"(ptr %v80)
  call void @"??1EA@@UEAA@XZ"(ptr %v79)
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0Er@@QEAA@PEAH@Z"(ptr %this, ptr %a0) comdat {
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

$"??0Er@@QEAA@PEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0EA@@QEAA@$$QEAUEr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v57, align 8
  %t2 = call ptr @"??$mv@AEAUEr@@@std@@YA$$QEAUEr@@AEAU1@@Z"(ptr %t1)
  %t3 = call ptr @"??0?$FA@UEr@@@@IEAA@$$QEAUEr@@@Z"(ptr %t0, ptr %t2)
  store ptr @"??_7EA@@6B@", ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0EA@@QEAA@$$QEAUEr@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Er@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Er@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@AEAVEA@@@std@@YA$$QEAVEA@@AEAV1@@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$mv@AEAVEA@@@std@@YA$$QEAVEA@@AEAV1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Er@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %v35, align 8
  store ptr null, ptr %t4, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Er@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$k@VEA@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 false to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$k@VEA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$k@V?$AA@AEAY03$$CBD@@@@YAHXZ"() comdat {
L0:
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = zext i1 false to i32
  %t11 = mul nsw i32 16, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = zext i1 true to i32
  %t14 = mul nsw i32 32, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = zext i1 false to i32
  %t17 = mul nsw i32 64, %t16
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

$"??$k@V?$AA@AEAY03$$CBD@@@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??1EA@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7EA@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  call void @"??1Er@@QEAA@XZ"(ptr %t2)
  ret void
}

$"??1EA@@UEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$mv@AEAUEr@@@std@@YA$$QEAUEr@@AEAU1@@Z"(ptr %a0) comdat {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  ret ptr %t0
}

$"??$mv@AEAUEr@@@std@@YA$$QEAUEr@@AEAU1@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$FA@UEr@@@@IEAA@$$QEAUEr@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7fa@@6B@", ptr %t0, align 8
  store ptr @"??_7?$FA@UEr@@@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v52, align 8
  %t4 = call ptr @"??$fwd@UEr@@@std@@YA$$QEAUEr@@AEAU1@@Z"(ptr %t3)
  %t5 = call ptr @"??0Er@@QEAA@$$QEAU0@@Z"(ptr %t2, ptr %t4)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$FA@UEr@@@@IEAA@$$QEAUEr@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$fwd@UEr@@@std@@YA$$QEAUEr@@AEAU1@@Z"(ptr %a0) comdat {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

$"??$fwd@UEr@@@std@@YA$$QEAUEr@@AEAU1@@Z" = comdat any

@"??_7fa@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?anch@fa@@UEAAXXZ", ptr @"??_Gfa@@MEAAPEAXI@Z", ptr @"_purecall"], comdat, align 8

$"??_7fa@@6B@" = comdat any

@"??_7?$FA@UEr@@@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?anch@fa@@UEAAXXZ", ptr @"??_G?$FA@UEr@@@@UEAAPEAXI@Z", ptr @"_purecall"], comdat, align 8

$"??_7?$FA@UEr@@@@6B@" = comdat any

@"??_7EA@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"?anch@fa@@UEAAXXZ", ptr @"??_GEA@@UEAAPEAXI@Z", ptr @"?format@EA@@UEAAHH@Z"], comdat, align 8

$"??_7EA@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_Gfa@@MEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 8)
  br label %L2
L2:
  ret ptr %this
}

$"??_Gfa@@MEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$FA@UEr@@@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  call void @"??1Er@@QEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$FA@UEr@@@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GEA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1EA@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GEA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"?anch@fa@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?anch@fa@@UEAAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?format@EA@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v62 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v62, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v62, align 4
  %t9 = add nsw i32 %t7, %t8
  br label %L3
L2:
  %t10 = load i32, ptr %v62, align 4
  br label %L3
L3:
  %t11 = phi i32 [ %t9, %L1 ], [ %t10, %L2 ]
  ret i32 %t11
}

$"?format@EA@@UEAAHH@Z" = comdat any

declare dso_local void @_purecall()

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

