target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v42 = alloca [72 x i8], align 8
  %v43 = alloca [40 x i8], align 8
  %v44 = alloca [40 x i8], align 8
  %v45 = alloca [24 x i8], align 8
  %v46 = alloca [24 x i8], align 8
  %v47 = alloca [4 x ptr], align 8
  %v48 = alloca i32, align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %v42, i32 1)
  %t1 = call ptr @"??0B@@QEAA@XZ"(ptr %v43, i32 1)
  %t2 = call ptr @"??0C@@QEAA@XZ"(ptr %v44, i32 1)
  store ptr @"??_7A@N@@6B@", ptr %v45, align 8
  %t3 = getelementptr inbounds i8, ptr %v45, i64 8
  store i32 1, ptr %t3, align 4
  store ptr @"??_7E@@6B@", ptr %v45, align 8
  %t4 = getelementptr inbounds i8, ptr %v45, i64 16
  store i32 5, ptr %t4, align 4
  store ptr @"??_7A@N@@6B@", ptr %v46, align 8
  %t5 = getelementptr inbounds i8, ptr %v46, i64 8
  store i32 1, ptr %t5, align 4
  store ptr @"??_7?$T1@H@@6B@", ptr %v46, align 8
  %t6 = getelementptr inbounds i8, ptr %v46, i64 16
  store i32 0, ptr %t6, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v47, i8 0, i64 32, i1 false)
  store ptr null, ptr %m0, align 8
  %t7 = icmp eq ptr %v42, null
  br i1 %t7, label %L2, label %L1
L1:
  %t8 = getelementptr inbounds i8, ptr %v42, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  store ptr %t13, ptr %m0, align 8
  br label %L2
L2:
  %t14 = load ptr, ptr %m0, align 8
  store ptr %t14, ptr %v47, align 8
  %t15 = getelementptr inbounds i8, ptr %v47, i64 8
  store ptr null, ptr %m1, align 8
  %t16 = icmp eq ptr %v43, null
  br i1 %t16, label %L4, label %L3
L3:
  %t17 = getelementptr inbounds i8, ptr %v43, i64 8
  %t18 = load ptr, ptr %t17, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  %t20 = load i32, ptr %t19, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = getelementptr inbounds i8, ptr %t17, i64 %t21
  store ptr %t22, ptr %m1, align 8
  br label %L4
L4:
  %t23 = load ptr, ptr %m1, align 8
  store ptr %t23, ptr %t15, align 8
  %t24 = getelementptr inbounds i8, ptr %v47, i64 16
  store ptr null, ptr %m2, align 8
  %t25 = icmp eq ptr %v44, null
  br i1 %t25, label %L6, label %L5
L5:
  %t26 = load ptr, ptr %v44, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  %t28 = load i32, ptr %t27, align 4
  %t29 = sext i32 %t28 to i64
  %t30 = getelementptr inbounds i8, ptr %v44, i64 %t29
  store ptr %t30, ptr %m2, align 8
  br label %L6
L6:
  %t31 = load ptr, ptr %m2, align 8
  store ptr %t31, ptr %t24, align 8
  %t32 = getelementptr inbounds i8, ptr %v47, i64 24
  store ptr %v46, ptr %t32, align 8
  store i32 0, ptr %v48, align 4
  store ptr %v47, ptr %m3, align 8
  %t33 = getelementptr inbounds i8, ptr %v47, i64 32
  store ptr %t33, ptr %m4, align 8
  br label %L7
L7:
  %t34 = load ptr, ptr %m3, align 8
  %t35 = load ptr, ptr %m4, align 8
  %t36 = icmp ne ptr %t34, %t35
  br i1 %t36, label %L8, label %L10
L8:
  %t37 = load ptr, ptr %m3, align 8
  %t38 = load ptr, ptr %t37, align 8
  store ptr %t38, ptr %v49, align 8
  %t39 = load i32, ptr %v48, align 4
  %t40 = mul nsw i32 %t39, 10
  %t41 = load ptr, ptr %v49, align 8
  %t42 = load ptr, ptr %t41, align 8
  %t43 = getelementptr inbounds ptr, ptr %t42, i64 1
  %t44 = load ptr, ptr %t43, align 8
  %t45 = call i32 %t44(ptr %t41)
  %t46 = add nsw i32 %t40, %t45
  store i32 %t46, ptr %v48, align 4
  br label %L9
L9:
  %t47 = load ptr, ptr %m3, align 8
  %t48 = getelementptr inbounds i8, ptr %t47, i64 8
  store ptr %t48, ptr %m3, align 8
  br label %L7
L10:
  store ptr %v42, ptr %v50, align 8
  %t49 = load i32, ptr %v48, align 4
  %t50 = load ptr, ptr %v50, align 8
  %t51 = load ptr, ptr %t50, align 8
  %t52 = getelementptr inbounds ptr, ptr %t51, i64 0
  %t53 = load ptr, ptr %t52, align 8
  %t54 = call i32 %t53(ptr %t50)
  %t55 = add nsw i32 %t49, %t54
  %t56 = load ptr, ptr %v42, align 8
  %t57 = getelementptr inbounds ptr, ptr %t56, i64 1
  %t58 = load ptr, ptr %t57, align 8
  %t59 = call i32 %t58(ptr %v42)
  %t60 = add nsw i32 %t55, %t59
  %t61 = load ptr, ptr %v45, align 8
  %t62 = getelementptr inbounds ptr, ptr %t61, i64 2
  %t63 = load ptr, ptr %t62, align 8
  %t64 = call i32 %t63(ptr %v45)
  %t65 = add nsw i32 %t60, %t64
  call void @"??1A@N@@UEAA@XZ"(ptr %v46)
  call void @"??1A@N@@UEAA@XZ"(ptr %v45)
  %t66 = getelementptr inbounds i8, ptr %v44, i64 24
  call void @"??1A@N@@UEAA@XZ"(ptr %t66)
  %t67 = getelementptr inbounds i8, ptr %v43, i64 24
  call void @"??1A@N@@UEAA@XZ"(ptr %t67)
  %t68 = getelementptr inbounds i8, ptr %v42, i64 24
  %t69 = getelementptr inbounds i8, ptr %v42, i64 56
  call void @"??1A@N@@UEAA@XZ"(ptr %t69)
  ret i32 %t65
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8D@@7BB@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_8D@@7BC@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %this, i64 56
  store ptr @"??_7A@N@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  %t4 = call ptr @"??0B@@QEAA@XZ"(ptr %this, i32 0)
  %t5 = getelementptr inbounds i8, ptr %this, i64 24
  %t6 = call ptr @"??0C@@QEAA@XZ"(ptr %t5, i32 0)
  store ptr @"??_7D@@6BB@@@", ptr %this, align 8
  %t7 = getelementptr inbounds i8, ptr %this, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = getelementptr inbounds i8, ptr %t7, i64 %t11
  store ptr @"??_7D@@6BA@N@@@", ptr %t12, align 8
  %t13 = getelementptr inbounds i8, ptr %this, i64 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = add nsw i64 8, %t17
  %t19 = sub i64 %t18, 56
  %t20 = trunc i64 %t19 to i32
  %t21 = getelementptr inbounds i8, ptr %this, i64 %t18
  %t22 = getelementptr i8, ptr %t21, i64 -4
  store i32 %t20, ptr %t22, align 4
  %t23 = getelementptr inbounds i8, ptr %this, i64 40
  store i32 4, ptr %t23, align 4
  ret ptr %this
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8B@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7A@N@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  br label %L2
L2:
  store ptr @"??_7B@@6B0@@", ptr %this, align 8
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  store ptr @"??_7B@@6BA@N@@@", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 2, ptr %t9, align 4
  ret ptr %this
}

$"??0B@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8C@@7B@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 24
  store ptr @"??_7A@N@@6B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 1, ptr %t3, align 4
  br label %L2
L2:
  %t4 = load ptr, ptr %t0, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t0, i64 %t7
  store ptr @"??_7C@@6B@", ptr %t8, align 8
  %t9 = load ptr, ptr %t0, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = add nsw i64 0, %t12
  %t14 = sub i64 %t13, 24
  %t15 = trunc i64 %t14 to i32
  %t16 = getelementptr inbounds i8, ptr %t0, i64 %t13
  %t17 = getelementptr i8, ptr %t16, i64 -4
  store i32 %t15, ptr %t17, align 4
  %t18 = load ptr, ptr %this.addr, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 8
  store i32 3, ptr %t19, align 4
  %t20 = load ptr, ptr %this.addr, align 8
  ret ptr %t20
}

$"??0C@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1A@N@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@N@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@N@@UEAA@XZ" = comdat any

@"??_7A@N@@6B@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4A@N@@6B@", ptr @"??_GA@N@@UEAAPEAXI@Z", ptr @"?f@A@N@@UEAAHXZ"] }, comdat($"??_7A@N@@6B@"), align 8

$"??_7A@N@@6B@" = comdat any

@"??_7A@N@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7A@N@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7E@@6B@.rtti" = private unnamed_addr constant { [4 x ptr] } { [4 x ptr] [ptr @"??_R4E@@6B@", ptr @"??_GE@@UEAAPEAXI@Z", ptr @"?f@A@N@@UEAAHXZ", ptr @"?k@E@@UEAAHXZ"] }, comdat($"??_7E@@6B@"), align 8

$"??_7E@@6B@" = comdat any

@"??_7E@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [4 x ptr] }, ptr @"??_7E@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7?$T1@H@@6B@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4?$T1@H@@6B@", ptr @"??_G?$T1@H@@UEAAPEAXI@Z", ptr @"?f@?$T1@H@@UEAAHXZ"] }, comdat($"??_7?$T1@H@@6B@"), align 8

$"??_7?$T1@H@@6B@" = comdat any

@"??_7?$T1@H@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7?$T1@H@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7D@@6BB@@@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4D@@6BB@@@", ptr @"?g@B@@UEAAHXZ", ptr @"?h@D@@UEAAHXZ"] }, comdat($"??_7D@@6BB@@@"), align 8

$"??_7D@@6BB@@@" = comdat any

@"??_7D@@6BB@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7D@@6BB@@@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_ED@@$4PPPPPPPM@A@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"??_GD@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_ED@@$4PPPPPPPM@A@EAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@D@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?f@D@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@D@@$4PPPPPPPM@A@EAAHXZ" = comdat any

@"??_7D@@6BA@N@@@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4D@@6BA@N@@@", ptr @"??_ED@@$4PPPPPPPM@A@EAAPEAXI@Z", ptr @"?f@D@@$4PPPPPPPM@A@EAAHXZ"] }, comdat($"??_7D@@6BA@N@@@"), align 8

$"??_7D@@6BA@N@@@" = comdat any

@"??_7D@@6BA@N@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7D@@6BA@N@@@.rtti", i32 0, i32 0, i32 1)

@"??_7B@@6B0@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4B@@6B0@@", ptr @"?g@B@@UEAAHXZ"] }, comdat($"??_7B@@6B0@@"), align 8

$"??_7B@@6B0@@" = comdat any

@"??_7B@@6B0@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7B@@6B0@@.rtti", i32 0, i32 0, i32 1)

@"??_7B@@6BA@N@@@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4B@@6BA@N@@@", ptr @"??_GB@@UEAAPEAXI@Z", ptr @"?f@A@N@@UEAAHXZ"] }, comdat($"??_7B@@6BA@N@@@"), align 8

$"??_7B@@6BA@N@@@" = comdat any

@"??_7B@@6BA@N@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7B@@6BA@N@@@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_EC@@$4PPPPPPPM@A@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call ptr @"??_GC@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EC@@$4PPPPPPPM@A@EAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@C@@$4PPPPPPPM@A@EAAHXZ"(ptr %this) comdat {
L0:
  %d0 = getelementptr inbounds i8, ptr %this, i64 -4
  %d1 = load i32, ptr %d0, align 4
  %d2 = sub i32 0, %d1
  %d3 = getelementptr i8, ptr %this, i32 %d2
  %t0 = getelementptr i8, ptr %d3, i64 0
  %t1 = tail call i32 @"?f@C@@UEAAHXZ"(ptr %t0)
  ret i32 %t1
}

$"?f@C@@$4PPPPPPPM@A@EAAHXZ" = comdat any

@"??_7C@@6B@.rtti" = private unnamed_addr constant { [3 x ptr] } { [3 x ptr] [ptr @"??_R4C@@6B@", ptr @"??_EC@@$4PPPPPPPM@A@EAAPEAXI@Z", ptr @"?f@C@@$4PPPPPPPM@A@EAAHXZ"] }, comdat($"??_7C@@6B@"), align 8

$"??_7C@@6B@" = comdat any

@"??_7C@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [3 x ptr] }, ptr @"??_7C@@6B@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_GA@N@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@N@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GA@N@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GE@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@N@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GE@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_G?$T1@H@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@N@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_G?$T1@H@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -56
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  %t1 = getelementptr inbounds i8, ptr %start, i64 56
  call void @"??1A@N@@UEAA@XZ"(ptr %t1)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 72)
  br label %L2
L2:
  ret ptr %start
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1A@N@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 40)
  br label %L2
L2:
  ret ptr %start
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GC@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %start = getelementptr inbounds i8, ptr %this, i64 -24
  %t0 = getelementptr inbounds i8, ptr %start, i64 24
  call void @"??1A@N@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %start, i64 40)
  br label %L2
L2:
  ret ptr %start
}

$"??_GC@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@A@N@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@A@N@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?k@E@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 5000
}

$"?k@E@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@?$T1@H@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"?f@?$T1@H@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 20
}

$"?g@B@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?h@D@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 400
}

$"?h@D@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@D@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -56
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 4
}

$"?f@D@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@C@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -24
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 3
}

$"?f@C@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8D@@7BB@@@" = comdat any

@"??_8D@@7BB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 48], comdat, align 4

$"??_8D@@7BC@@@" = comdat any

@"??_8D@@7BC@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 32], comdat, align 4

$"??_8B@@7B@" = comdat any

@"??_8B@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

$"??_8C@@7B@" = comdat any

@"??_8C@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUA@N@@@8" = comdat any

@"??_R0?AUA@N@@@8" = linkonce_odr global { ptr, ptr, [10 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [10 x i8] c".?AUA@N@@\00" }, comdat

$"??_R1A@?0A@EA@A@N@@8" = comdat any

@"??_R1A@?0A@EA@A@N@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@N@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2A@N@@8" = comdat any

@"??_R2A@N@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3A@N@@8" = comdat any

@"??_R3A@N@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

@__ImageBase = external dso_local constant i8

$"??_R4A@N@@6B@" = comdat any

@"??_R4A@N@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@N@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4A@N@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AUE@@@8" = comdat any

@"??_R0?AUE@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUE@@\00" }, comdat

$"??_R1A@?0A@EA@E@@8" = comdat any

@"??_R1A@?0A@EA@E@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUE@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3E@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EN@A@N@@8" = comdat any

@"??_R1A@?0A@EN@A@N@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@N@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 77, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2E@@8" = comdat any

@"??_R2E@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@E@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EN@A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3E@@8" = comdat any

@"??_R3E@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2E@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4E@@6B@" = comdat any

@"??_R4E@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUE@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3E@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4E@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AU?$T1@H@@@8" = comdat any

@"??_R0?AU?$T1@H@@@8" = linkonce_odr global { ptr, ptr, [13 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [13 x i8] c".?AU?$T1@H@@\00" }, comdat

$"??_R1A@?0A@EA@?$T1@H@@8" = comdat any

@"??_R1A@?0A@EA@?$T1@H@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$T1@H@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$T1@H@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2?$T1@H@@8" = comdat any

@"??_R2?$T1@H@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@?$T1@H@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3?$T1@H@@8" = comdat any

@"??_R3?$T1@H@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2?$T1@H@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4?$T1@H@@6B@" = comdat any

@"??_R4?$T1@H@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AU?$T1@H@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3?$T1@H@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4?$T1@H@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AUD@@@8" = comdat any

@"??_R0?AUD@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUD@@\00" }, comdat

$"??_R1A@?0A@EA@D@@8" = comdat any

@"??_R1A@?0A@EA@D@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 4, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3D@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AUB@@@8" = comdat any

@"??_R0?AUB@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUB@@\00" }, comdat

$"??_R1A@?0A@EA@B@@8" = comdat any

@"??_R1A@?0A@EA@B@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@73FA@A@N@@8" = comdat any

@"??_R1A@73FA@A@N@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@N@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 8, i32 4, i32 80, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2B@@8" = comdat any

@"??_R2B@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@73FA@A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3B@@8" = comdat any

@"??_R3B@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R0?AUC@@@8" = comdat any

@"??_R0?AUC@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUC@@\00" }, comdat

$"??_R1A@?0A@EA@C@@8" = comdat any

@"??_R1A@?0A@EA@C@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUC@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@A@3FA@A@N@@8" = comdat any

@"??_R1A@A@3FA@A@N@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@N@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 0, i32 4, i32 80, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2C@@8" = comdat any

@"??_R2C@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@A@3FA@A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3C@@8" = comdat any

@"??_R3C@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BI@?0A@EA@C@@8" = comdat any

@"??_R1BI@?0A@EA@C@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUC@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 24, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2D@@8" = comdat any

@"??_R2D@@8" = linkonce_odr constant [6 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@D@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@73FA@A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BI@?0A@EA@C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@73FA@A@N@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3D@@8" = comdat any

@"??_R3D@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 3, i32 5, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2D@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4D@@6BB@@@" = comdat any

@"??_R4D@@6BB@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3D@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4D@@6BB@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4D@@6BA@N@@@" = comdat any

@"??_R4D@@6BA@N@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 56, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3D@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4D@@6BA@N@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4B@@6B0@@" = comdat any

@"??_R4B@@6B0@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4B@@6B0@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4B@@6BA@N@@@" = comdat any

@"??_R4B@@6BA@N@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 24, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4B@@6BA@N@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4C@@6B@" = comdat any

@"??_R4C@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 24, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUC@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4C@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

