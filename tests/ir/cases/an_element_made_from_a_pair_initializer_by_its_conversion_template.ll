target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v159 = alloca i32, align 4
  %v160 = alloca float, align 4
  %v161 = alloca [8 x i8], align 4
  %v162 = alloca [8 x i8], align 4
  %v163 = alloca [12 x i8], align 4
  store i32 3, ptr %v159, align 4
  %t0 = sitofp i32 2 to float
  store float %t0, ptr %v160, align 4
  %t1 = call ptr @"??$MoveTemp@AEAM@@YA$$QEAMAEAM@Z"(ptr %v160)
  %t2 = call ptr @"??0?$TPairInitializer@AEBH$$QEAM@@QEAA@AEBH$$QEAM@Z"(ptr %m0, ptr %v159, ptr %t1)
  %t3 = call ptr @"??$?0V?$TPairInitializer@AEBH$$QEAM@@@?$TSparseSetElementBase@U?$TTuple@H$$CBM@@@@QEAA@$$QEAV?$TPairInitializer@AEBH$$QEAM@@@Z"(ptr %v161, ptr %m0)
  call void @llvm.memset.p0.i64(ptr align 4 %v162, i8 0, i64 8, i1 false)
  store i32 4, ptr %v162, align 4
  %t4 = getelementptr inbounds i8, ptr %v162, i64 4
  store float 0x4014000000000000, ptr %t4, align 4
  %t5 = call ptr @"??$MoveTemp@AEAH@@YA$$QEAHAEAH@Z"(ptr %v159)
  %t6 = call ptr @"??0?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@QEAA@$$QEAHAEBUFSettingsIndex@@@Z"(ptr %m1, ptr %t5, ptr %v162)
  %t7 = call ptr @"??$?0V?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@@?$TSparseSetElementBase@U?$TTuple@H$$CBUFSettingsIndex@@@@@@QEAA@$$QEAV?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@@Z"(ptr %v163, ptr %m1)
  %t8 = load i32, ptr %v161, align 4
  %t9 = getelementptr inbounds i8, ptr %v161, i64 4
  %t10 = load float, ptr %t9, align 4
  %t11 = fptosi float %t10 to i32
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t8, %t12
  %t14 = getelementptr inbounds i8, ptr %v163, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t13, %t16
  %t18 = getelementptr inbounds i8, ptr %v163, i64 4
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load float, ptr %t19, align 4
  %t21 = fptosi float %t20 to i32
  %t22 = mul nsw i32 %t21, 1000
  %t23 = add nsw i32 %t17, %t22
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"??$MoveTemp@AEAM@@YA$$QEAMAEAM@Z"(ptr %a0) comdat {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %v82, align 8
  ret ptr %t0
}

$"??$MoveTemp@AEAM@@YA$$QEAMAEAM@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TPairInitializer@AEBH$$QEAM@@QEAA@AEBH$$QEAM@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v142, align 8
  store ptr %a1, ptr %v143, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v142, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v143, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$TPairInitializer@AEBH$$QEAM@@QEAA@AEBH$$QEAM@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V?$TPairInitializer@AEBH$$QEAM@@@?$TSparseSetElementBase@U?$TTuple@H$$CBM@@@@QEAA@$$QEAV?$TPairInitializer@AEBH$$QEAM@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v165, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v165, align 8
  %t3 = call ptr @"??$Forward@V?$TPairInitializer@AEBH$$QEAM@@@@YA$$QEAV?$TPairInitializer@AEBH$$QEAM@@AEAV0@@Z"(ptr %t2)
  call void @"??$?BH$$CBM@?$TPairInitializer@AEBH$$QEAM@@QEBA?AU?$TTuple@H$$CBM@@XZ"(ptr %t3, ptr sret([8 x i8]) align 4 %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V?$TPairInitializer@AEBH$$QEAM@@@?$TSparseSetElementBase@U?$TTuple@H$$CBM@@@@QEAA@$$QEAV?$TPairInitializer@AEBH$$QEAM@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$MoveTemp@AEAH@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v82, align 8
  %t0 = load ptr, ptr %v82, align 8
  ret ptr %t0
}

$"??$MoveTemp@AEAH@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@QEAA@$$QEAHAEBUFSettingsIndex@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v142 = alloca ptr, align 8
  %v143 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v142, align 8
  store ptr %a1, ptr %v143, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v142, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v143, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@QEAA@$$QEAHAEBUFSettingsIndex@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@@?$TSparseSetElementBase@U?$TTuple@H$$CBUFSettingsIndex@@@@@@QEAA@$$QEAV?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v165, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v165, align 8
  %t3 = call ptr @"??$Forward@V?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@@@YA$$QEAV?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@AEAV0@@Z"(ptr %t2)
  call void @"??$?BH$$CBUFSettingsIndex@@@?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@QEBA?AU?$TTuple@H$$CBUFSettingsIndex@@@@XZ"(ptr %t3, ptr sret([12 x i8]) align 4 %t1)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@@?$TSparseSetElementBase@U?$TTuple@H$$CBUFSettingsIndex@@@@@@QEAA@$$QEAV?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@V?$TPairInitializer@AEBH$$QEAM@@@@YA$$QEAV?$TPairInitializer@AEBH$$QEAM@@AEAV0@@Z"(ptr %a0) comdat {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  ret ptr %t0
}

$"??$Forward@V?$TPairInitializer@AEBH$$QEAM@@@@YA$$QEAV?$TPairInitializer@AEBH$$QEAM@@AEAV0@@Z" = comdat any

define linkonce_odr dso_local void @"??$?BH$$CBM@?$TPairInitializer@AEBH$$QEAM@@QEBA?AU?$TTuple@H$$CBM@@XZ"(ptr %this, ptr sret([8 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call ptr @"??$?0AEBHM@?$TTuple@H$$CBM@@QEAA@AEBH$$QEAM@Z"(ptr %ret, ptr %t1, ptr %t4)
  ret void
}

$"??$?BH$$CBM@?$TPairInitializer@AEBH$$QEAM@@QEBA?AU?$TTuple@H$$CBM@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@V?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@@@YA$$QEAV?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@AEAV0@@Z"(ptr %a0) comdat {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  ret ptr %t0
}

$"??$Forward@V?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@@@YA$$QEAV?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@AEAV0@@Z" = comdat any

define linkonce_odr dso_local void @"??$?BH$$CBUFSettingsIndex@@@?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@QEBA?AU?$TTuple@H$$CBUFSettingsIndex@@@@XZ"(ptr %this, ptr sret([12 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call ptr @"??$?0HAEBUFSettingsIndex@@@?$TTuple@H$$CBUFSettingsIndex@@@@QEAA@$$QEAHAEBUFSettingsIndex@@@Z"(ptr %ret, ptr %t1, ptr %t4)
  ret void
}

$"??$?BH$$CBUFSettingsIndex@@@?$TPairInitializer@$$QEAHAEBUFSettingsIndex@@@@QEBA?AU?$TTuple@H$$CBUFSettingsIndex@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0AEBHM@?$TTuple@H$$CBM@@QEAA@AEBH$$QEAM@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  %v166 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v165, align 8
  store ptr %a1, ptr %v166, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 8, i1 false)
  %t1 = load ptr, ptr %v165, align 8
  %t2 = call ptr @"??$Forward@AEBH@@YAAEBHAEBH@Z"(ptr %t1)
  %t3 = load ptr, ptr %v166, align 8
  %t4 = call ptr @"??$Forward@M@@YA$$QEAMAEAM@Z"(ptr %t3)
  %t5 = call ptr @"??$First@AEBHM@@YAAEBHAEBH$$QEAM@Z"(ptr %t2, ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t0, align 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 4
  %t8 = load ptr, ptr %v165, align 8
  %t9 = call ptr @"??$Forward@AEBH@@YAAEBHAEBH@Z"(ptr %t8)
  %t10 = load ptr, ptr %v166, align 8
  %t11 = call ptr @"??$Forward@M@@YA$$QEAMAEAM@Z"(ptr %t10)
  %t12 = call ptr @"??$Second@AEBHM@@YA$$QEAMAEBH$$QEAM@Z"(ptr %t9, ptr %t11)
  %t13 = load float, ptr %t12, align 4
  store float %t13, ptr %t7, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load ptr, ptr %this.addr, align 8
  ret ptr %t15
}

$"??$?0AEBHM@?$TTuple@H$$CBM@@QEAA@AEBH$$QEAM@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0HAEBUFSettingsIndex@@@?$TTuple@H$$CBUFSettingsIndex@@@@QEAA@$$QEAHAEBUFSettingsIndex@@@Z"(ptr %this, ptr %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v165 = alloca ptr, align 8
  %v166 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v165, align 8
  store ptr %a1, ptr %v166, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 12, i1 false)
  %t1 = load ptr, ptr %v165, align 8
  %t2 = call ptr @"??$Forward@H@@YA$$QEAHAEAH@Z"(ptr %t1)
  %t3 = load ptr, ptr %v166, align 8
  %t4 = call ptr @"??$Forward@AEBUFSettingsIndex@@@@YAAEBUFSettingsIndex@@AEBU0@@Z"(ptr %t3)
  %t5 = call ptr @"??$First@HAEBUFSettingsIndex@@@@YA$$QEAH$$QEAHAEBUFSettingsIndex@@@Z"(ptr %t2, ptr %t4)
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t0, align 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 4
  %t8 = load ptr, ptr %v165, align 8
  %t9 = call ptr @"??$Forward@H@@YA$$QEAHAEAH@Z"(ptr %t8)
  %t10 = load ptr, ptr %v166, align 8
  %t11 = call ptr @"??$Forward@AEBUFSettingsIndex@@@@YAAEBUFSettingsIndex@@AEBU0@@Z"(ptr %t10)
  %t12 = call ptr @"??$Second@HAEBUFSettingsIndex@@@@YAAEBUFSettingsIndex@@$$QEAHAEBU0@@Z"(ptr %t9, ptr %t11)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %t7, ptr align 4 %t12, i64 8, i1 false)
  %t13 = load ptr, ptr %this.addr, align 8
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??$?0HAEBUFSettingsIndex@@@?$TTuple@H$$CBUFSettingsIndex@@@@QEAA@$$QEAHAEBUFSettingsIndex@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@AEBH@@YAAEBHAEBH@Z"(ptr %a0) comdat {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  ret ptr %t0
}

$"??$Forward@AEBH@@YAAEBHAEBH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@M@@YA$$QEAMAEAM@Z"(ptr %a0) comdat {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  ret ptr %t0
}

$"??$Forward@M@@YA$$QEAMAEAM@Z" = comdat any

define linkonce_odr dso_local ptr @"??$First@AEBHM@@YAAEBHAEBH$$QEAM@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v90 = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v90, align 8
  store ptr %a1, ptr %v91, align 8
  %t0 = load ptr, ptr %v90, align 8
  ret ptr %t0
}

$"??$First@AEBHM@@YAAEBHAEBH$$QEAM@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Second@AEBHM@@YA$$QEAMAEBH$$QEAM@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v96 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  store ptr %a1, ptr %v97, align 8
  %t0 = load ptr, ptr %v97, align 8
  ret ptr %t0
}

$"??$Second@AEBHM@@YA$$QEAMAEBH$$QEAM@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  ret ptr %t0
}

$"??$Forward@H@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@AEBUFSettingsIndex@@@@YAAEBUFSettingsIndex@@AEBU0@@Z"(ptr %a0) comdat {
L0:
  %v78 = alloca ptr, align 8
  store ptr %a0, ptr %v78, align 8
  %t0 = load ptr, ptr %v78, align 8
  ret ptr %t0
}

$"??$Forward@AEBUFSettingsIndex@@@@YAAEBUFSettingsIndex@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$First@HAEBUFSettingsIndex@@@@YA$$QEAH$$QEAHAEBUFSettingsIndex@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v90 = alloca ptr, align 8
  %v91 = alloca ptr, align 8
  store ptr %a0, ptr %v90, align 8
  store ptr %a1, ptr %v91, align 8
  %t0 = load ptr, ptr %v90, align 8
  ret ptr %t0
}

$"??$First@HAEBUFSettingsIndex@@@@YA$$QEAH$$QEAHAEBUFSettingsIndex@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Second@HAEBUFSettingsIndex@@@@YAAEBUFSettingsIndex@@$$QEAHAEBU0@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v96 = alloca ptr, align 8
  %v97 = alloca ptr, align 8
  store ptr %a0, ptr %v96, align 8
  store ptr %a1, ptr %v97, align 8
  %t0 = load ptr, ptr %v97, align 8
  ret ptr %t0
}

$"??$Second@HAEBUFSettingsIndex@@@@YAAEBUFSettingsIndex@@$$QEAHAEBU0@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

