target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v73 = alloca [16 x i8], align 8
  %v74 = alloca [24 x i8], align 8
  %v75 = alloca i32, align 4
  %t0 = call ptr @"??0?$SFT@UF1@@@@IEAA@XZ"(ptr %v73)
  %t1 = getelementptr inbounds i8, ptr %v73, i64 8
  %t2 = call ptr @"??0?$MBase@$$A6AXXZ@@IEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %v73, i64 12
  store i32 7, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v74, i64 16
  %t5 = zext i1 false to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = call ptr @"??$Emplace@AEBUF1@@@?$Opt@UF1@@@@QEAAAEAUF1@@AEBU1@@Z"(ptr %v74, ptr %v73)
  %t7 = getelementptr inbounds i8, ptr %t6, i64 12
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %v75, align 4
  %t9 = call i32 @"??$c@UF1@@@@YAHXZ"()
  %t10 = mul nsw i32 %t9, 100
  %t11 = call i32 @"??$c@UF2@@@@YAHXZ"()
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t10, %t12
  %t14 = load i32, ptr %v75, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = getelementptr inbounds i8, ptr %v73, i64 8
  call void @"??1?$MBase@$$A6AXXZ@@IEAA@XZ"(ptr %t16)
  call void @"??1?$SFT@UF1@@@@IEAA@XZ"(ptr %v73)
  ret i32 %t15
}

define linkonce_odr dso_local ptr @"??0?$SFT@UF1@@@@IEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$SFT@UF1@@@@IEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$MBase@$$A6AXXZ@@IEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$MBase@$$A6AXXZ@@IEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$Emplace@AEBUF1@@@?$Opt@UF1@@@@QEAAAEAUF1@@AEBU1@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v77 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %v77, align 8
  %t5 = call ptr @"??0?$SFT@UF1@@@@IEAA@AEBU0@@Z"(ptr %t3, ptr %t4)
  %t6 = getelementptr inbounds i8, ptr %t3, i64 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 8
  %t8 = call ptr @"??0?$MD@$$A6AXXZ@@QEAA@AEBU0@@Z"(ptr %t6, ptr %t7)
  %t9 = getelementptr inbounds i8, ptr %t3, i64 12
  %t10 = getelementptr inbounds i8, ptr %t4, i64 12
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %t9, align 4
  ret ptr %t3
}

$"??$Emplace@AEBUF1@@@?$Opt@UF1@@@@QEAAAEAUF1@@AEBU1@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$c@UF1@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c@UF1@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$c@UF2@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$c@UF2@@@@YAHXZ" = comdat any

define linkonce_odr dso_local void @"??1?$MBase@$$A6AXXZ@@IEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$MBase@$$A6AXXZ@@IEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1?$SFT@UF1@@@@IEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1?$SFT@UF1@@@@IEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$SFT@UF1@@@@IEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$SFT@UF1@@@@IEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$MD@$$A6AXXZ@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$MBase@$$A6AXXZ@@IEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %v40, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$MD@$$A6AXXZ@@QEAA@AEBU0@@Z" = comdat any

