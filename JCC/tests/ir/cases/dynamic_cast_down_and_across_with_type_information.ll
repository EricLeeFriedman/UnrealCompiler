target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca [48 x i8], align 8
  %v32 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr @"??_7C@@6B@", ptr %v31, align 8
  %t0 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v31, i64 16
  store ptr @"??_7A@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  store ptr @"??_7B@@6B@", ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 16
  store i32 2, ptr %t3, align 4
  store ptr @"??_7D@@6BC@@@", ptr %v31, align 8
  %t4 = getelementptr inbounds i8, ptr %v31, i64 16
  store ptr @"??_7D@@6BB@@@", ptr %t4, align 8
  %t5 = getelementptr inbounds i8, ptr %v31, i64 40
  store i32 4, ptr %t5, align 4
  %t6 = icmp eq ptr %v31, null
  %t7 = getelementptr inbounds i8, ptr %v31, i64 16
  %t8 = select i1 %t6, ptr null, ptr %t7
  store ptr %t8, ptr %v32, align 8
  %t9 = load ptr, ptr %v32, align 8
  %t10 = call ptr @__RTDynamicCast(ptr %t9, i32 0, ptr @"??_R0?AUA@@@8", ptr @"??_R0?AUB@@@8", i32 0)
  store ptr %t10, ptr %v33, align 8
  %t11 = load ptr, ptr %v32, align 8
  %t12 = call ptr @__RTDynamicCast(ptr %t11, i32 0, ptr @"??_R0?AUA@@@8", ptr @"??_R0?AUD@@@8", i32 0)
  store ptr %t12, ptr %v34, align 8
  %t13 = load ptr, ptr %v32, align 8
  %t14 = call ptr @__RTDynamicCast(ptr %t13, i32 0, ptr @"??_R0?AUA@@@8", ptr @"??_R0?AUC@@@8", i32 0)
  store ptr %t14, ptr %v35, align 8
  %t15 = load ptr, ptr %v32, align 8
  %t16 = call ptr @__RTDynamicCast(ptr %t15, i32 0, ptr @"??_R0?AUA@@@8", ptr @"??_R0?AU?$Typed@H@@@8", i32 0)
  store ptr %t16, ptr %v36, align 8
  %t17 = load ptr, ptr %v32, align 8
  %t18 = call ptr @__RTCastToVoid(ptr %t17)
  store ptr %t18, ptr %v37, align 8
  %t19 = load ptr, ptr %v32, align 8
  %t20 = call ptr @__RTDynamicCast(ptr %t19, i32 0, ptr @"??_R0?AUA@@@8", ptr @"??_R0?AUB@@@8", i32 1)
  store ptr %t20, ptr %v38, align 8
  %t21 = load ptr, ptr %v33, align 8
  %t22 = icmp ne ptr %t21, null
  br i1 %t22, label %L1, label %L2
L1:
  %t23 = load ptr, ptr %v33, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 16
  %t25 = load i32, ptr %t24, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t26 = phi i32 [ %t25, %L1 ], [ 0, %L2 ]
  %t27 = load ptr, ptr %v34, align 8
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L4, label %L5
L4:
  %t29 = load ptr, ptr %v34, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 40
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 10
  br label %L6
L5:
  br label %L6
L6:
  %t33 = phi i32 [ %t32, %L4 ], [ 0, %L5 ]
  %t34 = add nsw i32 %t26, %t33
  %t35 = load ptr, ptr %v35, align 8
  %t36 = icmp ne ptr %t35, null
  br i1 %t36, label %L7, label %L8
L7:
  %t37 = load ptr, ptr %v35, align 8
  %t38 = getelementptr inbounds i8, ptr %t37, i64 8
  %t39 = load i32, ptr %t38, align 4
  %t40 = mul nsw i32 %t39, 100
  br label %L9
L8:
  br label %L9
L9:
  %t41 = phi i32 [ %t40, %L7 ], [ 0, %L8 ]
  %t42 = add nsw i32 %t34, %t41
  %t43 = load ptr, ptr %v37, align 8
  %t44 = icmp eq ptr %t43, %v31
  br i1 %t44, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t45 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t46 = add nsw i32 %t42, %t45
  %t47 = load ptr, ptr %v38, align 8
  %t48 = getelementptr inbounds i8, ptr %t47, i64 16
  %t49 = load i32, ptr %t48, align 4
  %t50 = mul nsw i32 %t49, 10000
  %t51 = add nsw i32 %t46, %t50
  %t52 = load ptr, ptr %v36, align 8
  %t53 = icmp ne ptr %t52, null
  br i1 %t53, label %L13, label %L14
L13:
  br label %L15
L14:
  br label %L15
L15:
  %t54 = phi i32 [ 100000, %L13 ], [ 0, %L14 ]
  %t55 = add nsw i32 %t51, %t54
  %t56 = getelementptr inbounds i8, ptr %v31, i64 16
  call void @"??1A@@UEAA@XZ"(ptr %t56)
  ret i32 %t55
}

define linkonce_odr dso_local void @"??1A@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@UEAA@XZ" = comdat any

@"??_7C@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4C@@6B@", ptr @"?f@C@@UEAAXXZ"] }, comdat($"??_7C@@6B@"), align 8

$"??_7C@@6B@" = comdat largest

@"??_7C@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7C@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7A@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4A@@6B@", ptr @"??_GA@@UEAAPEAXI@Z"] }, comdat($"??_7A@@6B@"), align 8

$"??_7A@@6B@" = comdat largest

@"??_7A@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7A@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7B@@6B@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4B@@6B@", ptr @"??_GB@@UEAAPEAXI@Z"] }, comdat($"??_7B@@6B@"), align 8

$"??_7B@@6B@" = comdat largest

@"??_7B@@6B@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7B@@6B@.rtti", i32 0, i32 0, i32 1)

@"??_7D@@6BC@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4D@@6BC@@@", ptr @"?f@C@@UEAAXXZ"] }, comdat($"??_7D@@6BC@@@"), align 8

$"??_7D@@6BC@@@" = comdat largest

@"??_7D@@6BC@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7D@@6BC@@@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_ED@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_GD@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_ED@@WBA@EAAPEAXI@Z" = comdat any

@"??_7D@@6BB@@@.rtti" = private unnamed_addr constant { [2 x ptr] } { [2 x ptr] [ptr @"??_R4D@@6BB@@@", ptr @"??_ED@@WBA@EAAPEAXI@Z"] }, comdat($"??_7D@@6BB@@@"), align 8

$"??_7D@@6BB@@@" = comdat largest

@"??_7D@@6BB@@@" = unnamed_addr alias ptr, getelementptr inbounds ({ [2 x ptr] }, ptr @"??_7D@@6BB@@@.rtti", i32 0, i32 0, i32 1)

define linkonce_odr dso_local ptr @"??_GA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GB@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1A@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1A@@UEAA@XZ"(ptr %t0)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 48)
  br label %L2
L2:
  ret ptr %this
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"?f@C@@UEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret void
}

$"?f@C@@UEAAXXZ" = comdat any

declare ptr @__RTDynamicCast(ptr, i32, ptr, ptr, i32)

declare ptr @__RTCastToVoid(ptr)

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

@"??_7type_info@@6B@" = external constant ptr

$"??_R0?AUA@@@8" = comdat any

@"??_R0?AUA@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUA@@\00" }, comdat

$"??_R0?AUB@@@8" = comdat any

@"??_R0?AUB@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUB@@\00" }, comdat

$"??_R0?AUD@@@8" = comdat any

@"??_R0?AUD@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUD@@\00" }, comdat

$"??_R0?AUC@@@8" = comdat any

@"??_R0?AUC@@@8" = linkonce_odr global { ptr, ptr, [8 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [8 x i8] c".?AUC@@\00" }, comdat

$"??_R0?AU?$Typed@H@@@8" = comdat any

@"??_R0?AU?$Typed@H@@@8" = linkonce_odr global { ptr, ptr, [16 x i8] } { ptr @"??_7type_info@@6B@", ptr null, [16 x i8] c".?AU?$Typed@H@@\00" }, comdat

$"??_R1A@?0A@EA@C@@8" = comdat any

@"??_R1A@?0A@EA@C@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUC@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2C@@8" = comdat any

@"??_R2C@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3C@@8" = comdat any

@"??_R3C@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

@__ImageBase = external dso_local constant i8

$"??_R4C@@6B@" = comdat any

@"??_R4C@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUC@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4C@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EA@A@@8" = comdat any

@"??_R1A@?0A@EA@A@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2A@@8" = comdat any

@"??_R2A@@8" = linkonce_odr constant [2 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3A@@8" = comdat any

@"??_R3A@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 1, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4A@@6B@" = comdat any

@"??_R4A@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4A@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EA@B@@8" = comdat any

@"??_R1A@?0A@EA@B@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2B@@8" = comdat any

@"??_R2B@@8" = linkonce_odr constant [3 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3B@@8" = comdat any

@"??_R3B@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 0, i32 2, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4B@@6B@" = comdat any

@"??_R4B@@6B@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4B@@6B@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1A@?0A@EA@D@@8" = comdat any

@"??_R1A@?0A@EA@D@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 3, i32 0, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3D@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BA@?0A@EA@B@@8" = comdat any

@"??_R1BA@?0A@EA@B@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUB@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 1, i32 16, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R1BA@?0A@EA@A@@8" = comdat any

@"??_R1BA@?0A@EA@A@@8" = linkonce_odr constant { i32, i32, i32, i32, i32, i32, i32 } { i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUA@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0, i32 16, i32 -1, i32 0, i32 64, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R2D@@8" = comdat any

@"??_R2D@@8" = linkonce_odr constant [5 x i32] [i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@D@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1A@?0A@EA@C@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BA@?0A@EA@B@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R1BA@?0A@EA@A@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 0], comdat

$"??_R3D@@8" = comdat any

@"??_R3D@@8" = linkonce_odr constant { i32, i32, i32, i32 } { i32 0, i32 1, i32 4, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R2D@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4D@@6BC@@@" = comdat any

@"??_R4D@@6BC@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 0, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3D@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4D@@6BC@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

$"??_R4D@@6BB@@@" = comdat any

@"??_R4D@@6BB@@@" = linkonce_odr constant { i32, i32, i32, i32, i32, i32 } { i32 1, i32 16, i32 0, i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R0?AUD@@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R3D@@8" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32), i32 trunc (i64 sub nuw nsw (i64 ptrtoint (ptr @"??_R4D@@6BB@@@" to i64), i64 ptrtoint (ptr @__ImageBase to i64)) to i32) }, comdat

