target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?numbers@@YAHH@Z"(i32 %a0) {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  %t0 = load atomic i32, ptr @"static.53.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.53.0.guard")
  %t4 = load atomic i32, ptr @"static.53.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v53 = getelementptr inbounds i8, ptr @"static.53.0", i64 0
  store i32 7, ptr @"static.53.0.list", align 4
  %t6 = getelementptr inbounds i8, ptr @"static.53.0.list", i64 4
  store i32 8, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr @"static.53.0.list", i64 8
  store i32 9, ptr %t7, align 4
  store ptr @"static.53.0.list", ptr %v53, align 8
  %t8 = getelementptr inbounds i8, ptr %v53, i64 8
  store i64 3, ptr %t8, align 8
  call void @_Init_thread_footer(ptr @"static.53.0.guard")
  br label %L3
L3:
  %t9 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr @"static.53.0")
  %t10 = load i32, ptr %v51, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  ret i32 %t14
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v55 = alloca [8 x i8], align 8
  %v56 = alloca [16 x i8], align 8
  store ptr @"??_7Def@@6B@", ptr %v55, align 8
  %t0 = load ptr, ptr %v55, align 8
  %t1 = getelementptr inbounds ptr, ptr %t0, i64 0
  %t2 = load ptr, ptr %t1, align 8
  call void %t2(ptr %v55, ptr sret([16 x i8]) align 8 %v56)
  %t3 = load ptr, ptr %v56, align 8
  %t4 = sext i32 1 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t3, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr %v56, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  %t11 = call ptr @"?Fields@?$Details@US@@@@SA@XZ"()
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t10, %t12
  %t14 = call i32 @"?numbers@@YAHH@Z"(i32 2)
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"?numbers@@YAHH@Z"(i32 0)
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?Fields@?$Details@US@@@@SA@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??Fields@?$Details@US@@@@SA@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??Fields@?$Details@US@@@@SA@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??Fields@?$Details@US@@@@SA@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v50 = getelementptr inbounds i8, ptr @"?F@?1??Fields@?$Details@US@@@@SA@XZ@4US@@A", i64 0
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 4, i1 false)
  store i32 5, ptr %v50, align 4
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??Fields@?$Details@US@@@@SA@XZ@4HA")
  br label %L3
L3:
  ret ptr @"?F@?1??Fields@?$Details@US@@@@SA@XZ@4US@@A"
}

$"?Fields@?$Details@US@@@@SA@XZ" = comdat any

@"??_7Def@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?Get@Def@@UEBA?AU?$View@UCat@@@@XZ"], comdat, align 8

$"??_7Def@@6B@" = comdat any

define linkonce_odr dso_local void @"?Get@Def@@UEBA?AU?$View@UCat@@@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load atomic i32, ptr @"?$TSS0@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v40 = getelementptr inbounds i8, ptr @"?Categories@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4V?$initializer_list@UCat@@@std@@B", i64 0
  %t6 = call ptr @"??0Cat@@QEAA@H@Z"(ptr @"?$RT1@Categories@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4V?$initializer_list@UCat@@@std@@B", i32 3)
  %t7 = getelementptr inbounds i8, ptr @"?$RT1@Categories@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4V?$initializer_list@UCat@@@std@@B", i64 4
  %t8 = call ptr @"??0Cat@@QEAA@H@Z"(ptr %t7, i32 4)
  store ptr @"?$RT1@Categories@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4V?$initializer_list@UCat@@@std@@B", ptr %v40, align 8
  %t9 = getelementptr inbounds i8, ptr %v40, i64 8
  store i64 2, ptr %t9, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4HA")
  br label %L3
L3:
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 @"?Categories@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4V?$initializer_list@UCat@@@std@@B", i64 16, i1 false)
  %t10 = call ptr @"??0?$View@UCat@@@@QEAA@V?$initializer_list@UCat@@@std@@@Z"(ptr %ret, ptr %m0)
  ret void
}

$"?Get@Def@@UEBA?AU?$View@UCat@@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Cat@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v27, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Cat@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$View@UCat@@@@QEAA@V?$initializer_list@UCat@@@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = call ptr @"?begin@?$initializer_list@UCat@@@std@@QEBAPEBUCat@@XZ"(ptr %t2)
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v35, align 8
  %t6 = call i64 @"?size@?$initializer_list@UCat@@@std@@QEBA_KXZ"(ptr %t5)
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %t4, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$View@UCat@@@@QEAA@V?$initializer_list@UCat@@@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@UCat@@@std@@QEBAPEBUCat@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@UCat@@@std@@QEBAPEBUCat@@XZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@UCat@@@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i64, ptr %t1, align 8
  ret i64 %t2
}

$"?size@?$initializer_list@UCat@@@std@@QEBA_KXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.53.0" = internal global [16 x i8] zeroinitializer, align 8

@"static.53.0.guard" = internal global i32 0, align 4

@"static.53.0.list" = internal global [12 x i8] zeroinitializer, align 4

$"?F@?1??Fields@?$Details@US@@@@SA@XZ@4US@@A" = comdat any

@"?F@?1??Fields@?$Details@US@@@@SA@XZ@4US@@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"?$TSS0@?1??Fields@?$Details@US@@@@SA@XZ@4HA" = comdat any

@"?$TSS0@?1??Fields@?$Details@US@@@@SA@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?Categories@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4V?$initializer_list@UCat@@@std@@B" = comdat any

@"?Categories@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4V?$initializer_list@UCat@@@std@@B" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

$"?$TSS0@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4HA" = comdat any

@"?$TSS0@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?$RT1@Categories@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4V?$initializer_list@UCat@@@std@@B" = comdat any

@"?$RT1@Categories@?1??Get@Def@@UEBA?AU?$View@UCat@@@@XZ@4V?$initializer_list@UCat@@@std@@B" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

