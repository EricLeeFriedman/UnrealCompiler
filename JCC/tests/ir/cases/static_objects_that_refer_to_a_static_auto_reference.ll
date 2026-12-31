target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?part@@3UPart@@A" = dso_local global [8 x i8] c"\01\00\00\00\03\00\00\00", align 4

@"?whole@@3UWhole@@A" = dso_local global [16 x i8] c"\01\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?early@@YAHXZ"()
  store i32 %t0, ptr @"?before@@3HA", align 4
  ret void
}

@"?before@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?row@@3PAHA" = dso_local global [3 x i32] [i32 7, i32 8, i32 9], align 4

@"?second@@3AEAHEA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?row@@3PAHA", i64 4), align 8

@"?third@@3AEAHEA" = dso_local constant ptr getelementptr (i8, ptr @"?row@@3PAHA", i64 8), align 8

define dso_local i32 @"?early@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?second@@3AEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr @"?third@@3AEAHEA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?plain@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"static.59.2", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"static.59.2", i64 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr @"static.60.3", align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  %t8 = getelementptr inbounds i8, ptr @"static.60.3", i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t7, %t9
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"??$in_template@$00@@YAHXZ"()
  %t1 = mul nsw i32 %t0, 100
  %t2 = call i32 @"?plain@@YAHXZ"()
  %t3 = add nsw i32 %t1, %t2
  %t4 = load i32, ptr @"?before@@3HA", align 4
  %t5 = mul nsw i32 %t4, 100000
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$in_template@$00@@YAHXZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1???$in_template@$00@@YAHXZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1???$in_template@$00@@YAHXZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1???$in_template@$00@@YAHXZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v48 = getelementptr inbounds i8, ptr @"?e@?1???$in_template@$00@@YAHXZ@4AEAY02HEA", i64 0
  store ptr @"?row@@3PAHA", ptr %v48, align 8
  call void @_Init_thread_footer(ptr @"?$TSS0@?1???$in_template@$00@@YAHXZ@4HA")
  br label %L3
L3:
  %t6 = load ptr, ptr @"?one@?1???$in_template@$00@@YAHXZ@4UHeld@@A", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = getelementptr inbounds i8, ptr @"?one@?1???$in_template@$00@@YAHXZ@4UHeld@@A", i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr @"?two@?1???$in_template@$00@@YAHXZ@4UHeld@@A", align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 3
  %t15 = add nsw i32 %t11, %t14
  %t16 = getelementptr inbounds i8, ptr @"?two@?1???$in_template@$00@@YAHXZ@4UHeld@@A", i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  %t19 = load ptr, ptr @"?three@?1???$in_template@$00@@YAHXZ@4UHeld@@A", align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  %t22 = getelementptr inbounds i8, ptr @"?three@?1???$in_template@$00@@YAHXZ@4UHeld@@A", i64 8
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t21, %t23
  %t25 = load ptr, ptr @"?four@?1???$in_template@$00@@YAHXZ@4PEBHEB", align 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 5
  %t28 = add nsw i32 %t24, %t27
  %t29 = load ptr, ptr @"?five@?1???$in_template@$00@@YAHXZ@4UHeld@@A", align 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t28, %t30
  %t32 = getelementptr inbounds i8, ptr @"?five@?1???$in_template@$00@@YAHXZ@4UHeld@@A", i64 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  %t35 = load ptr, ptr @"?six@?1???$in_template@$00@@YAHXZ@4UHeld@@A", align 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = add nsw i32 %t34, %t36
  %t38 = getelementptr inbounds i8, ptr @"?six@?1???$in_template@$00@@YAHXZ@4UHeld@@A", i64 8
  %t39 = load i32, ptr %t38, align 4
  %t40 = add nsw i32 %t37, %t39
  ret i32 %t40
}

$"??$in_template@$00@@YAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.57.0" = internal constant ptr getelementptr inbounds (i8, ptr @"?whole@@3UWhole@@A", i64 4), align 8

@"static.58.1" = internal constant ptr getelementptr inbounds (i8, ptr @"?row@@3PAHA", i64 8), align 8

@"static.59.2" = internal global <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?whole@@3UWhole@@A", i64 4), [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

@"static.60.3" = internal global <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?row@@3PAHA", i64 8), [8 x i8] c"\02\00\00\00\00\00\00\00" }>, align 8

$"?a@?1???$in_template@$00@@YAHXZ@4AEAHEA" = comdat any

@"?a@?1???$in_template@$00@@YAHXZ@4AEAHEA" = linkonce_odr dso_local constant ptr getelementptr inbounds (i8, ptr @"?whole@@3UWhole@@A", i64 4), comdat, align 8

$"?b@?1???$in_template@$00@@YAHXZ@4AEAUPart@@EA" = comdat any

@"?b@?1???$in_template@$00@@YAHXZ@4AEAUPart@@EA" = linkonce_odr dso_local constant ptr @"?part@@3UPart@@A", comdat, align 8

$"?c@?1???$in_template@$00@@YAHXZ@4$$QEAUPart@@EA" = comdat any

@"?c@?1???$in_template@$00@@YAHXZ@4$$QEAUPart@@EA" = linkonce_odr dso_local constant ptr @"?part@@3UPart@@A", comdat, align 8

$"?d@?1???$in_template@$00@@YAHXZ@4AEBHEB" = comdat any

@"?d@?1???$in_template@$00@@YAHXZ@4AEBHEB" = linkonce_odr dso_local constant ptr getelementptr inbounds (i8, ptr @"?whole@@3UWhole@@A", i64 12), comdat, align 8

$"?e@?1???$in_template@$00@@YAHXZ@4AEAY02HEA" = comdat any

@"?e@?1???$in_template@$00@@YAHXZ@4AEAY02HEA" = linkonce_odr dso_local global ptr null, comdat, align 8

$"?$TSS0@?1???$in_template@$00@@YAHXZ@4HA" = comdat any

@"?$TSS0@?1???$in_template@$00@@YAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?f@?1???$in_template@$00@@YAHXZ@4AEAHEA" = comdat any

@"?f@?1???$in_template@$00@@YAHXZ@4AEAHEA" = linkonce_odr dso_local constant ptr getelementptr inbounds (i8, ptr @"?whole@@3UWhole@@A", i64 4), comdat, align 8

$"?one@?1???$in_template@$00@@YAHXZ@4UHeld@@A" = comdat any

@"?one@?1???$in_template@$00@@YAHXZ@4UHeld@@A" = linkonce_odr dso_local global <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?whole@@3UWhole@@A", i64 4), [8 x i8] c"\01\00\00\00\00\00\00\00" }>, comdat, align 8

$"?two@?1???$in_template@$00@@YAHXZ@4UHeld@@A" = comdat any

@"?two@?1???$in_template@$00@@YAHXZ@4UHeld@@A" = linkonce_odr dso_local global <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?part@@3UPart@@A", i64 4), [8 x i8] c"\02\00\00\00\00\00\00\00" }>, comdat, align 8

$"?three@?1???$in_template@$00@@YAHXZ@4UHeld@@A" = comdat any

@"?three@?1???$in_template@$00@@YAHXZ@4UHeld@@A" = linkonce_odr dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?part@@3UPart@@A", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, comdat, align 8

$"?four@?1???$in_template@$00@@YAHXZ@4PEBHEB" = comdat any

@"?four@?1???$in_template@$00@@YAHXZ@4PEBHEB" = linkonce_odr dso_local global <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?whole@@3UWhole@@A", i64 12) }>, comdat, align 8

$"?five@?1???$in_template@$00@@YAHXZ@4UHeld@@A" = comdat any

@"?five@?1???$in_template@$00@@YAHXZ@4UHeld@@A" = linkonce_odr dso_local global <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?row@@3PAHA", i64 4), [8 x i8] c"\05\00\00\00\00\00\00\00" }>, comdat, align 8

$"?six@?1???$in_template@$00@@YAHXZ@4UHeld@@A" = comdat any

@"?six@?1???$in_template@$00@@YAHXZ@4UHeld@@A" = linkonce_odr dso_local global <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?whole@@3UWhole@@A", i64 4), [8 x i8] c"\06\00\00\00\00\00\00\00" }>, comdat, align 8

