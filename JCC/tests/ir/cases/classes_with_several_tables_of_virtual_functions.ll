target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_dead@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?through_b@@YAHPEAUB@@@Z"(ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = load ptr, ptr %v34, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 2
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %t5)
  %t10 = mul nsw i32 %t9, 10
  %t11 = add nsw i32 %t4, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  %v40 = alloca [48 x i8], align 8
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 40)
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7B@@6B@", ptr %t1, align 8
  store ptr @"??_7C@@6BA@@@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7C@@6BB@@@", ptr %t2, align 8
  store ptr %t0, ptr %v37, align 8
  %t3 = load ptr, ptr %v37, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 32
  store i32 5, ptr %t4, align 4
  %t5 = load ptr, ptr %v37, align 8
  %t6 = icmp eq ptr %t5, null
  %t7 = getelementptr inbounds i8, ptr %t5, i64 16
  %t8 = select i1 %t6, ptr null, ptr %t7
  store ptr %t8, ptr %v38, align 8
  %t9 = load ptr, ptr %v38, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds ptr, ptr %t10, i64 1
  %t12 = load ptr, ptr %t11, align 8
  %t13 = call i32 %t12(ptr %t9)
  %t14 = load ptr, ptr %v38, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = getelementptr inbounds ptr, ptr %t15, i64 2
  %t17 = load ptr, ptr %t16, align 8
  %t18 = call i32 %t17(ptr %t14)
  %t19 = mul nsw i32 %t18, 10
  %t20 = add nsw i32 %t13, %t19
  %t21 = load ptr, ptr %v37, align 8
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds ptr, ptr %t22, i64 1
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call i32 %t24(ptr %t21)
  %t26 = mul nsw i32 %t25, 100
  %t27 = add nsw i32 %t20, %t26
  %t28 = load ptr, ptr %v37, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 16
  %t30 = load ptr, ptr %t29, align 8
  %t31 = getelementptr inbounds ptr, ptr %t30, i64 1
  %t32 = load ptr, ptr %t31, align 8
  %t33 = call i32 %t32(ptr %t29)
  %t34 = mul nsw i32 %t33, 1000
  %t35 = add nsw i32 %t27, %t34
  store i32 %t35, ptr %v39, align 4
  %t36 = load ptr, ptr %v38, align 8
  %t37 = icmp ne ptr %t36, null
  br i1 %t37, label %L1, label %L2
L1:
  %t38 = load ptr, ptr %t36, align 8
  %t39 = getelementptr inbounds ptr, ptr %t38, i64 0
  %t40 = load ptr, ptr %t39, align 8
  %t41 = call ptr %t40(ptr %t36, i32 1)
  br label %L2
L2:
  store ptr @"??_7A@@6B@", ptr %v40, align 8
  %t42 = getelementptr inbounds i8, ptr %v40, i64 16
  store ptr @"??_7B@@6B@", ptr %t42, align 8
  store ptr @"??_7C@@6BA@@@", ptr %v40, align 8
  %t43 = getelementptr inbounds i8, ptr %v40, i64 16
  store ptr @"??_7C@@6BB@@@", ptr %t43, align 8
  store ptr @"??_7D@@6BA@@@", ptr %v40, align 8
  %t44 = getelementptr inbounds i8, ptr %v40, i64 16
  store ptr @"??_7D@@6BB@@@", ptr %t44, align 8
  %t45 = getelementptr inbounds i8, ptr %v40, i64 32
  store i32 1, ptr %t45, align 4
  %t46 = getelementptr inbounds i8, ptr %v40, i64 40
  store i32 2, ptr %t46, align 4
  %t47 = icmp eq ptr %v40, null
  %t48 = getelementptr inbounds i8, ptr %v40, i64 16
  %t49 = select i1 %t47, ptr null, ptr %t48
  %t50 = call i32 @"?through_b@@YAHPEAUB@@@Z"(ptr %t49)
  %t51 = mul nsw i32 %t50, 10000
  %t52 = load ptr, ptr %v40, align 8
  %t53 = getelementptr inbounds ptr, ptr %t52, i64 1
  %t54 = load ptr, ptr %t53, align 8
  %t55 = call i32 %t54(ptr %v40)
  %t56 = mul nsw i32 %t55, 1000000
  %t57 = add nsw i32 %t51, %t56
  %t58 = getelementptr inbounds i8, ptr %v40, i64 16
  %t59 = call i32 @"?fb@C@@UEAAHXZ"(ptr %t58)
  %t60 = mul nsw i32 %t59, 10000000
  %t61 = add nsw i32 %t57, %t60
  %t62 = load i32, ptr %v39, align 4
  %t63 = add nsw i32 %t62, %t61
  store i32 %t63, ptr %v39, align 4
  %t64 = load i32, ptr %v39, align 4
  %t65 = load i32, ptr @"?g_dead@@3HA", align 4
  %t66 = mul nsw i32 %t65, 100000000
  %t67 = add nsw i32 %t64, %t66
  call void @"??1C@@UEAA@XZ"(ptr %v40)
  ret i32 %t67
}

define linkonce_odr dso_local i32 @"?fb@C@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 20
  ret i32 %t3
}

$"?fb@C@@UEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1C@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7C@@6BA@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_7C@@6BB@@@", ptr %t1, align 8
  %t2 = load i32, ptr @"?g_dead@@3HA", align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr @"?g_dead@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  call void @"??1B@@UEAA@XZ"(ptr %t5)
  call void @"??1A@@UEAA@XZ"(ptr %t4)
  ret void
}

$"??1C@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1B@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7B@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?g_dead@@3HA", align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr @"?g_dead@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1B@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1A@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?g_dead@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?g_dead@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1A@@UEAA@XZ" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GA@@UEAAPEAXI@Z", ptr @"?fa@A@@UEAAHXZ"], comdat, align 8

$"??_7A@@6B@" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GB@@UEAAPEAXI@Z", ptr @"?fb@B@@UEAAHXZ", ptr @"?g@B@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7C@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GC@@UEAAPEAXI@Z", ptr @"?fa@A@@UEAAHXZ", ptr @"?fc@C@@UEAAHXZ"], comdat, align 8

$"??_7C@@6BA@@@" = comdat any

define linkonce_odr dso_local ptr @"??_EC@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_GC@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_EC@@WBA@EAAPEAXI@Z" = comdat any

@"??_7C@@6BB@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_EC@@WBA@EAAPEAXI@Z", ptr @"?fb@C@@UEAAHXZ", ptr @"?g@B@@UEAAHXZ"], comdat, align 8

$"??_7C@@6BB@@@" = comdat any

@"??_7D@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_GD@@UEAAPEAXI@Z", ptr @"?fa@D@@UEAAHXZ", ptr @"?fc@C@@UEAAHXZ"], comdat, align 8

$"??_7D@@6BA@@@" = comdat any

define linkonce_odr dso_local ptr @"??_ED@@WBA@EAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr i8, ptr %this, i64 -16
  %t1 = tail call ptr @"??_GD@@UEAAPEAXI@Z"(ptr %t0, i32 %flags)
  ret ptr %t1
}

$"??_ED@@WBA@EAAPEAXI@Z" = comdat any

@"??_7D@@6BB@@@" = linkonce_odr dso_local unnamed_addr constant [3 x ptr] [ptr @"??_ED@@WBA@EAAPEAXI@Z", ptr @"?fb@C@@UEAAHXZ", ptr @"?g@D@@UEAAHXZ"], comdat, align 8

$"??_7D@@6BB@@@" = comdat any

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
  call void @"??1B@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GB@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GC@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1C@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 40)
  br label %L2
L2:
  ret ptr %this
}

$"??_GC@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GD@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1C@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 48)
  br label %L2
L2:
  ret ptr %this
}

$"??_GD@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?fa@A@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?fa@A@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?fb@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 2
}

$"?fb@B@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"?g@B@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?fc@C@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 4
}

$"?fc@C@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?fa@D@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"?fa@D@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?g@D@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 40
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 7
  ret i32 %t3
}

$"?g@D@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

