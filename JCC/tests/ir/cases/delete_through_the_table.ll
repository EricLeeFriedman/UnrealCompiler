target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v46 = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca [1 x i8], align 1
  %t0 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 56)
  %t1 = call ptr @"??0Box@@QEAA@HH@Z"(ptr %t0, i32 1, i32 3)
  store ptr %t0, ptr %v46, align 8
  %t2 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t3 = call ptr @"??0Shape@@QEAA@H@Z"(ptr %t2, i32 20)
  store ptr %t2, ptr %v47, align 8
  store ptr null, ptr %v48, align 8
  %t4 = load ptr, ptr %v46, align 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds ptr, ptr %t5, i64 1
  %t7 = load ptr, ptr %t6, align 8
  %t8 = call i32 %t7(ptr %t4)
  store i32 %t8, ptr %v49, align 4
  %t9 = load ptr, ptr %v46, align 8
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L1, label %L2
L1:
  %t11 = load ptr, ptr %t9, align 8
  %t12 = getelementptr inbounds ptr, ptr %t11, i64 0
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr %t13(ptr %t9, i32 1)
  br label %L2
L2:
  %t15 = load ptr, ptr %v47, align 8
  %t16 = icmp ne ptr %t15, null
  br i1 %t16, label %L3, label %L4
L3:
  %t17 = load ptr, ptr %t15, align 8
  %t18 = getelementptr inbounds ptr, ptr %t17, i64 0
  %t19 = load ptr, ptr %t18, align 8
  %t20 = call ptr %t19(ptr %t15, i32 1)
  br label %L4
L4:
  %t21 = load ptr, ptr %v48, align 8
  %t22 = icmp ne ptr %t21, null
  br i1 %t22, label %L5, label %L6
L5:
  %t23 = load ptr, ptr %t21, align 8
  %t24 = getelementptr inbounds ptr, ptr %t23, i64 0
  %t25 = load ptr, ptr %t24, align 8
  %t26 = call ptr %t25(ptr %t21, i32 1)
  br label %L6
L6:
  %t27 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  store ptr @"??_7Plain@@6B@", ptr %t27, align 8
  store ptr %t27, ptr %v50, align 8
  %t28 = load ptr, ptr %v50, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 8
  store i32 4, ptr %t29, align 4
  %t30 = load ptr, ptr %v50, align 8
  %t31 = load ptr, ptr %t30, align 8
  %t32 = getelementptr inbounds ptr, ptr %t31, i64 0
  %t33 = load ptr, ptr %t32, align 8
  %t34 = call i32 %t33(ptr %t30)
  store i32 %t34, ptr %v51, align 4
  %t35 = load ptr, ptr %v50, align 8
  %t36 = icmp ne ptr %t35, null
  br i1 %t36, label %L7, label %L8
L7:
  call void @"??1Plain@@QEAA@XZ"(ptr %t35)
  call void @"??3@YAXPEAX_K@Z"(ptr %t35, i64 16)
  br label %L8
L8:
  %t37 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 16)
  %t38 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t37)
  store ptr %t37, ptr %v52, align 8
  %t39 = load ptr, ptr %v52, align 8
  call void @"?release@Counted@@QEAAXXZ"(ptr %t39)
  %t40 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 56)
  %t41 = call ptr @"??0Box@@QEAA@HH@Z"(ptr %t40, i32 2, i32 5)
  call void @"??R?$Deleter@UShape@@@@QEBAXPEAUShape@@@Z"(ptr %v53, ptr %t40)
  %t42 = load i32, ptr @"?ended@@3HA", align 4
  %t43 = load i32, ptr %v49, align 4
  %t44 = mul nsw i32 %t43, 3
  %t45 = add nsw i32 %t42, %t44
  %t46 = load i32, ptr %v51, align 4
  %t47 = add nsw i32 %t45, %t46
  ret i32 %t47
}

define linkonce_odr dso_local ptr @"??0Box@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = call ptr @"??0Shape@@QEAA@H@Z"(ptr %t0, i32 %t1)
  store ptr @"??_7Box@@6B@", ptr %t0, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %v24, align 4
  store i32 %t5, ptr %t4, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Box@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Shape@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Shape@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v15, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Shape@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Plain@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Plain@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?ended@@3HA", align 4
  %t2 = add nsw i32 %t1, 7
  store i32 %t2, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Plain@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Counted@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"?release@Counted@@QEAAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, -1
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr %t1, align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L3, label %L4
L3:
  %t8 = load ptr, ptr %t6, align 8
  %t9 = getelementptr inbounds ptr, ptr %t8, i64 0
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call ptr %t10(ptr %t6, i32 1)
  br label %L4
L4:
  br label %L2
L2:
  ret void
}

$"?release@Counted@@QEAAXXZ" = comdat any

define linkonce_odr dso_local void @"??R?$Deleter@UShape@@@@QEBAXPEAUShape@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %t0, align 8
  %t3 = getelementptr inbounds ptr, ptr %t2, i64 0
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call ptr %t4(ptr %t0, i32 1)
  br label %L2
L2:
  ret void
}

$"??R?$Deleter@UShape@@@@QEBAXPEAUShape@@@Z" = comdat any

@"??_7Plain@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?get@Plain@@UEBAHXZ"], comdat, align 8

$"??_7Plain@@6B@" = comdat any

@"??_7Box@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GBox@@UEAAPEAXI@Z", ptr @"?area@Box@@UEBAHXZ"], comdat, align 8

$"??_7Box@@6B@" = comdat any

@"??_7Shape@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??_GShape@@UEAAPEAXI@Z", ptr @"?area@Shape@@UEBAHXZ"], comdat, align 8

$"??_7Shape@@6B@" = comdat any

@"??_7Counted@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GCounted@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Counted@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GBox@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Box@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 56)
  br label %L2
L2:
  ret ptr %this
}

$"??_GBox@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GShape@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Shape@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GShape@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GCounted@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Counted@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GCounted@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Plain@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?get@Plain@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?area@Box@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 16
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t2, %t5
  ret i32 %t6
}

$"?area@Box@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?area@Shape@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"?area@Shape@@UEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1Box@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Box@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = load i32, ptr @"?ended@@3HA", align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  call void @"??1Shape@@UEAA@XZ"(ptr %t7)
  ret void
}

$"??1Box@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Shape@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Shape@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load i32, ptr @"?ended@@3HA", align 4
  %t5 = add nsw i32 %t4, %t3
  store i32 %t5, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t6 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Shape@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Counted@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Counted@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?ended@@3HA", align 4
  %t2 = add nsw i32 %t1, 10000
  store i32 %t2, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@UEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

