target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  %v42 = alloca [16 x i8], align 8
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [8 x i8], align 8
  %v45 = alloca [1 x i8], align 1
  %v46 = alloca [1 x i8], align 1
  store i32 5, ptr %v41, align 4
  %t0 = call ptr @"??0Launcher@@QEAA@XZ"(ptr %v42)
  %t1 = call ptr @"??0FProcHandle@@QEAA@XZ"(ptr %v43)
  %t2 = call ptr @"??0FProcHandle@@QEAA@PEAX@Z"(ptr %v44, ptr %v41)
  %t3 = call zeroext i1 @"?IsValid@?$TProcHandle@PEAX$0A@@@QEBA_NXZ"(ptr %v43)
  %t4 = call zeroext i1 @"?IsValid@?$TProcHandle@PEAX$0A@@@QEBA_NXZ"(ptr %v44)
  %t5 = zext i1 %t4 to i32
  %t6 = mul nsw i32 %t5, 10
  %t7 = zext i1 %t3 to i32
  %t8 = add nsw i32 %t7, %t6
  %t9 = call ptr @"?Get@?$TProcHandle@PEAX$0A@@@QEBAPEAXXZ"(ptr %v44)
  %t10 = icmp eq ptr %t9, %v41
  %t11 = zext i1 %t10 to i32
  %t12 = mul nsw i32 %t11, 100
  %t13 = add nsw i32 %t8, %t12
  %t14 = call zeroext i1 @"?IsValid@?$TProcHandle@PEAX$0A@@@QEBA_NXZ"(ptr %v42)
  %t15 = zext i1 %t14 to i32
  %t16 = mul nsw i32 %t15, 1000
  %t17 = add nsw i32 %t13, %t16
  %t18 = call i32 @"?get@?$Maybe@$0A@@@QEBAHXZ"(ptr %v45)
  %t19 = call i32 @"?get@?$Maybe@$0A@@@QEBAHXZ"(ptr %v46)
  %t20 = add nsw i32 %t18, %t19
  %t21 = mul nsw i32 %t20, 10000
  %t22 = add nsw i32 %t17, %t21
  call void @"??1Launcher@@QEAA@XZ"(ptr %v42)
  ret i32 %t22
}

define linkonce_odr dso_local ptr @"??0Launcher@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0FProcHandle@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Launcher@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0FProcHandle@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0?$TProcHandle@PEAX$0A@@@QEAA@XZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0FProcHandle@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0FProcHandle@@QEAA@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call ptr @"??0?$TProcHandle@PEAX$0A@@@QEAA@PEAX@Z"(ptr %t0, ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0FProcHandle@@QEAA@PEAX@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?IsValid@?$TProcHandle@PEAX$0A@@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  ret i1 %t2
}

$"?IsValid@?$TProcHandle@PEAX$0A@@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"?Get@?$TProcHandle@PEAX$0A@@@QEBAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?Get@?$TProcHandle@PEAX$0A@@@QEBAPEAXXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Maybe@$0A@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = icmp eq ptr null, null
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = sub nsw i32 0, 1
  br label %L3
L2:
  %t2 = load i32, ptr null, align 4
  br label %L3
L3:
  %t3 = phi i32 [ %t1, %L1 ], [ %t2, %L2 ]
  ret i32 %t3
}

$"?get@?$Maybe@$0A@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Launcher@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 1
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 %t0, ptr %t2, align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Launcher@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TProcHandle@PEAX$0A@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$TProcHandle@PEAX$0A@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$TProcHandle@PEAX$0A@@@QEAA@PEAX@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v19, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$TProcHandle@PEAX$0A@@@QEAA@PEAX@Z" = comdat any

