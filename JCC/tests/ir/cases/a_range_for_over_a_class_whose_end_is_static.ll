target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [12 x i8], align 4
  %v29 = alloca i32, align 4
  %v30 = alloca i32, align 4
  store i32 0, ptr %v29, align 4
  %t0 = call ptr @"??0It@@QEAA@H@Z"(ptr %m0, i32 4)
  %t1 = sext i32 0 to i64
  %t2 = call ptr @"?begin@It@@QEAAAEAU1@_K@Z"(ptr %m0, i64 %t1)
  %t3 = call ptr @"??0It@@QEAA@AEBU0@@Z"(ptr %m1, ptr %t2)
  %t4 = call ptr @"?end@It@@SAAEBU1@XZ"()
  %t5 = call ptr @"??0It@@QEAA@AEBU0@@Z"(ptr %m2, ptr %t4)
  br label %L1
L1:
  %t6 = call zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %m1, ptr %m2)
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = call i32 @"??DIt@@QEBAHXZ"(ptr %m1)
  store i32 %t7, ptr %v30, align 4
  %t8 = load i32, ptr %v30, align 4
  %t9 = load i32, ptr %v29, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v29, align 4
  br label %L3
L3:
  %t11 = call ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %m1)
  br label %L1
L4:
  %t12 = load i32, ptr %v29, align 4
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??0It@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %this, ptr align 4 %other, i64 12, i1 false)
  ret ptr %this
}

$"??0It@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0It@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %v16, align 4
  store i32 %t3, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 0, ptr %t4, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0It@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@It@@QEAAAEAU1@_K@Z"(ptr %this, i64 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i64, align 8
  store ptr %this, ptr %this.addr, align 8
  store i64 %a0, ptr %v18, align 8
  %t0 = load i64, ptr %v18, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 %t1, ptr %t3, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"?begin@It@@QEAAAEAU1@_K@Z" = comdat any

define linkonce_odr dso_local ptr @"?end@It@@SAAEBU1@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??end@It@@SAAEBU2@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??end@It@@SAAEBU2@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??end@It@@SAAEBU2@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v27 = getelementptr inbounds i8, ptr @"?e@?1??end@It@@SAAEBU2@XZ@4U2@A", i64 0
  %t6 = sub nsw i32 0, 1
  %t7 = call ptr @"??0It@@QEAA@H@Z"(ptr %v27, i32 %t6)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??end@It@@SAAEBU2@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?e@?1??end@It@@SAAEBU2@XZ@4U2@A"
}

$"?end@It@@SAAEBU1@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??9It@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v23, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v23, align 8
  %t2 = call zeroext i1 @"??8It@@QEBA_NAEBU0@@Z"(ptr %t0, ptr %t1)
  %t3 = xor i1 %t2, true
  ret i1 %t3
}

$"??9It@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??DIt@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??DIt@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??EIt@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??EIt@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??8It@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 0, 1
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sge i32 %t6, %t9
  br label %L3
L2:
  %t11 = load ptr, ptr %this.addr, align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = load ptr, ptr %v21, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp eq i32 %t12, %t14
  br label %L3
L3:
  %t16 = phi i1 [ %t10, %L1 ], [ %t15, %L2 ]
  ret i1 %t16
}

$"??8It@@QEBA_NAEBU0@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

$"?e@?1??end@It@@SAAEBU2@XZ@4U2@A" = comdat any

@"?e@?1??end@It@@SAAEBU2@XZ@4U2@A" = linkonce_odr dso_local global [12 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??end@It@@SAAEBU2@XZ@4HA" = comdat any

@"?$TSS0@?1??end@It@@SAAEBU2@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

