target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?trace@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr @"?trace@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v12, align 4
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr @"?trace@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v88 = alloca i32, align 4
  store i32 0, ptr %v88, align 4
  %t0 = call i32 @"??$moved@UHolds@@@@YAHXZ"()
  %t1 = icmp ne i32 %t0, 51
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v88, align 4
  %t3 = or i32 %t2, 1
  store i32 %t3, ptr %v88, align 4
  br label %L2
L2:
  %t4 = call i32 @"??$moved@UDerives@@@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 1
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v88, align 4
  %t7 = or i32 %t6, 2
  store i32 %t7, ptr %v88, align 4
  br label %L4
L4:
  %t8 = call i32 @"??$moved@UElements@@@@YAHXZ"()
  %t9 = icmp ne i32 %t8, 11
  br i1 %t9, label %L5, label %L6
L5:
  %t10 = load i32, ptr %v88, align 4
  %t11 = or i32 %t10, 4
  store i32 %t11, ptr %v88, align 4
  br label %L6
L6:
  %t12 = call i32 @"??$moved@UDefaults@@@@YAHXZ"()
  %t13 = icmp ne i32 %t12, 1
  br i1 %t13, label %L7, label %L8
L7:
  %t14 = load i32, ptr %v88, align 4
  %t15 = or i32 %t14, 8
  store i32 %t15, ptr %v88, align 4
  br label %L8
L8:
  %t16 = call i32 @"??$moved@UFriend@@@@YAHXZ"()
  %t17 = icmp ne i32 %t16, 2
  br i1 %t17, label %L9, label %L10
L9:
  %t18 = load i32, ptr %v88, align 4
  %t19 = or i32 %t18, 16
  store i32 %t19, ptr %v88, align 4
  br label %L10
L10:
  %t20 = call i32 @"??$moved@UHoldsOpen@@@@YAHXZ"()
  %t21 = icmp ne i32 %t20, 7
  br i1 %t21, label %L11, label %L12
L11:
  %t22 = load i32, ptr %v88, align 4
  %t23 = or i32 %t22, 32
  store i32 %t23, ptr %v88, align 4
  br label %L12
L12:
  %t24 = call i32 @"??$moved@UDerivesOpen@@@@YAHXZ"()
  %t25 = icmp ne i32 %t24, 8
  br i1 %t25, label %L13, label %L14
L13:
  %t26 = load i32, ptr %v88, align 4
  %t27 = or i32 %t26, 64
  store i32 %t27, ptr %v88, align 4
  br label %L14
L14:
  %t28 = call i32 @"??$moved@UHoldsByTemplate@@@@YAHXZ"()
  %t29 = icmp ne i32 %t28, 9
  br i1 %t29, label %L15, label %L16
L15:
  %t30 = load i32, ptr %v88, align 4
  %t31 = or i32 %t30, 128
  store i32 %t31, ptr %v88, align 4
  br label %L16
L16:
  %t32 = call i32 @"??$assigned@UElements@@@@YAHXZ"()
  %t33 = icmp ne i32 %t32, 33
  br i1 %t33, label %L17, label %L18
L17:
  %t34 = load i32, ptr %v88, align 4
  %t35 = or i32 %t34, 256
  store i32 %t35, ptr %v88, align 4
  br label %L18
L18:
  %t36 = call i32 @"??$assigned@UDerives@@@@YAHXZ"()
  %t37 = icmp ne i32 %t36, 3
  br i1 %t37, label %L19, label %L20
L19:
  %t38 = load i32, ptr %v88, align 4
  %t39 = or i32 %t38, 512
  store i32 %t39, ptr %v88, align 4
  br label %L20
L20:
  %t40 = call i32 @"??$assigned@UFriend@@@@YAHXZ"()
  %t41 = icmp ne i32 %t40, 4
  br i1 %t41, label %L21, label %L22
L21:
  %t42 = load i32, ptr %v88, align 4
  %t43 = or i32 %t42, 1024
  store i32 %t43, ptr %v88, align 4
  br label %L22
L22:
  %t44 = load i32, ptr %v88, align 4
  ret i32 %t44
}

define linkonce_odr dso_local i32 @"??$moved@UHolds@@@@YAHXZ"() comdat {
L0:
  %v80 = alloca [2 x i8], align 1
  %v81 = alloca [2 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0Moves@@QEAA@XZ"(ptr %v80)
  %t1 = getelementptr inbounds i8, ptr %v80, i64 1
  %t2 = call ptr @"??0Part@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??0Moves@@QEAA@AEBU0@@Z"(ptr %v81, ptr %v80)
  %t4 = getelementptr inbounds i8, ptr %v81, i64 1
  %t5 = getelementptr inbounds i8, ptr %v80, i64 1
  %t6 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t7
}

$"??$moved@UHolds@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@UDerives@@@@YAHXZ"() comdat {
L0:
  %v80 = alloca [1 x i8], align 1
  %v81 = alloca [1 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0Part@@QEAA@XZ"(ptr %v80)
  %t1 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %v81, ptr %v80)
  %t2 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t2
}

$"??$moved@UDerives@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@UElements@@@@YAHXZ"() comdat {
L0:
  %v80 = alloca [2 x i8], align 1
  %v81 = alloca [2 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0Part@@QEAA@XZ"(ptr %v80)
  %t1 = getelementptr inbounds i8, ptr %v80, i64 1
  %t2 = call ptr @"??0Part@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %v81, ptr %v80)
  %t4 = getelementptr inbounds i8, ptr %v81, i64 1
  %t5 = getelementptr inbounds i8, ptr %v80, i64 1
  %t6 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t7
}

$"??$moved@UElements@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@UDefaults@@@@YAHXZ"() comdat {
L0:
  %v80 = alloca [1 x i8], align 1
  %v81 = alloca [1 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0Defaults@@QEAA@XZ"(ptr %v80)
  %t1 = call ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %v81, ptr %v80)
  %t2 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t2
}

$"??$moved@UDefaults@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@UFriend@@@@YAHXZ"() comdat {
L0:
  %v80 = alloca [1 x i8], align 1
  %v81 = alloca [1 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0Part@@QEAA@XZ"(ptr %v80)
  %t1 = call ptr @"??0Part@@AEAA@$$QEAU0@@Z"(ptr %v81, ptr %v80)
  %t2 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t2
}

$"??$moved@UFriend@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@UHoldsOpen@@@@YAHXZ"() comdat {
L0:
  %v80 = alloca [1 x i8], align 1
  %v81 = alloca [1 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0Open@@QEAA@XZ"(ptr %v80)
  %t1 = call ptr @"??0Open@@QEAA@AEBU0@@Z"(ptr %v81, ptr %v80)
  %t2 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t2
}

$"??$moved@UHoldsOpen@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@UDerivesOpen@@@@YAHXZ"() comdat {
L0:
  %v80 = alloca [1 x i8], align 1
  %v81 = alloca [1 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0Open@@QEAA@XZ"(ptr %v80)
  %t1 = call ptr @"??0Open@@IEAA@$$QEAU0@@Z"(ptr %v81, ptr %v80)
  %t2 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t2
}

$"??$moved@UDerivesOpen@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$moved@UHoldsByTemplate@@@@YAHXZ"() comdat {
L0:
  %v80 = alloca [1 x i8], align 1
  %v81 = alloca [1 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0ByTemplate@@QEAA@XZ"(ptr %v80)
  %t1 = call ptr @"??0ByTemplate@@QEAA@AEBU0@@Z"(ptr %v81, ptr %v80)
  %t2 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t2
}

$"??$moved@UHoldsByTemplate@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@UElements@@@@YAHXZ"() comdat {
L0:
  %v85 = alloca [2 x i8], align 1
  %v86 = alloca [2 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0Part@@QEAA@XZ"(ptr %v85)
  %t1 = getelementptr inbounds i8, ptr %v85, i64 1
  %t2 = call ptr @"??0Part@@QEAA@XZ"(ptr %t1)
  %t3 = call ptr @"??0Part@@QEAA@XZ"(ptr %v86)
  %t4 = getelementptr inbounds i8, ptr %v86, i64 1
  %t5 = call ptr @"??0Part@@QEAA@XZ"(ptr %t4)
  %t6 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %v86, ptr %v85)
  %t7 = getelementptr inbounds i8, ptr %v86, i64 1
  %t8 = getelementptr inbounds i8, ptr %v85, i64 1
  %t9 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %t7, ptr %t8)
  %t10 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t10
}

$"??$assigned@UElements@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@UDerives@@@@YAHXZ"() comdat {
L0:
  %v85 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0Part@@QEAA@XZ"(ptr %v85)
  %t1 = call ptr @"??0Part@@QEAA@XZ"(ptr %v86)
  %t2 = call ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %v86, ptr %v85)
  %t3 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t3
}

$"??$assigned@UDerives@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$assigned@UFriend@@@@YAHXZ"() comdat {
L0:
  %v85 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  store i32 0, ptr @"?trace@@3HA", align 4
  %t0 = call ptr @"??0Part@@QEAA@XZ"(ptr %v85)
  %t1 = call ptr @"??0Part@@QEAA@XZ"(ptr %v86)
  %t2 = call ptr @"??4Part@@AEAAAEAU0@$$QEAU0@@Z"(ptr %v86, ptr %v85)
  %t3 = load i32, ptr @"?trace@@3HA", align 4
  ret i32 %t3
}

$"??$assigned@UFriend@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Moves@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Moves@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Part@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Moves@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 5)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Moves@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 1)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Part@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Defaults@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call ptr @"??0Part@@QEAA@XZ"(ptr %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Defaults@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Part@@AEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 2)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Part@@AEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Open@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Open@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Open@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 7)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Open@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Open@@IEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 8)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Open@@IEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0ByTemplate@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0ByTemplate@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0ByTemplate@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @"?note@@YAXH@Z"(i32 9)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0ByTemplate@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Part@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  call void @"?note@@YAXH@Z"(i32 3)
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??4Part@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4Part@@AEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  call void @"?note@@YAXH@Z"(i32 4)
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"??4Part@@AEAAAEAU0@$$QEAU0@@Z" = comdat any

