target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?n@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"?create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v19 = getelementptr inbounds i8, ptr @"?t@?1??create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ@4U3@A", i64 0
  %t6 = call ptr @"??0?$VC@$00@@QEAA@XZ"(ptr %v19)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ@4HA")
  br label %L3
L3:
  %t7 = load ptr, ptr @"?instance@?$St@U?$VC@$00@@@@2AEAU?$VC@$00@@EA", align 8
  ret ptr @"?t@?1??create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ@4U3@A"
}

$"?create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v19 = getelementptr inbounds i8, ptr @"?t@?1??create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ@4U3@A", i64 0
  %t6 = call ptr @"??0?$VC@$09@@QEAA@XZ"(ptr %v19)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ@4HA")
  br label %L3
L3:
  %t7 = load ptr, ptr @"?instance@?$St@U?$VC@$09@@@@2AEAU?$VC@$09@@EA", align 8
  ret ptr @"?t@?1??create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ@4U3@A"
}

$"?create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v19 = getelementptr inbounds i8, ptr @"?t@?1??create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ@4U3@A", i64 0
  %t6 = call ptr @"??0?$VC@$0GE@@@QEAA@XZ"(ptr %v19)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ@4HA")
  br label %L3
L3:
  %t7 = load ptr, ptr @"?instance@?$St@U?$VC@$0GE@@@@@2AEAU?$VC@$0GE@@@EA", align 8
  ret ptr @"?t@?1??create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ@4U3@A"
}

$"?create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ"() comdat {
L0:
  %t0 = load atomic i32, ptr @"?$TSS0@?1??create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ@4HA" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"?$TSS0@?1??create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ@4HA")
  %t4 = load atomic i32, ptr @"?$TSS0@?1??create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ@4HA" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v19 = getelementptr inbounds i8, ptr @"?t@?1??create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ@4U3@A", i64 0
  %t6 = call ptr @"??0?$VC@$0CHBA@@@QEAA@XZ"(ptr %v19)
  call void @_Init_thread_footer(ptr @"?$TSS0@?1??create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ@4HA")
  br label %L3
L3:
  %t7 = load ptr, ptr @"?instance@?$St@U?$VC@$0CHBA@@@@@2AEAU?$VC@$0CHBA@@@EA", align 8
  ret ptr @"?t@?1??create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ@4U3@A"
}

$"?create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$VC@$00@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?n@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?n@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$VC@$00@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$VC@$09@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?n@@3HA", align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr @"?n@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$VC@$09@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$VC@$0GE@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?n@@3HA", align 4
  %t3 = add nsw i32 %t2, 100
  store i32 %t3, ptr @"?n@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$VC@$0GE@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$VC@$0CHBA@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?n@@3HA", align 4
  %t3 = add nsw i32 %t2, 10000
  store i32 %t3, ptr @"?n@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$VC@$0CHBA@@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

@llvm.global_ctors = appending global [4 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?instance@?$St@U?$VC@$00@@@@2AEAU?$VC@$00@@EA@@YAXXZ", ptr @"?instance@?$St@U?$VC@$00@@@@2AEAU?$VC@$00@@EA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?instance@?$St@U?$VC@$09@@@@2AEAU?$VC@$09@@EA@@YAXXZ", ptr @"?instance@?$St@U?$VC@$09@@@@2AEAU?$VC@$09@@EA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?instance@?$St@U?$VC@$0GE@@@@@2AEAU?$VC@$0GE@@@EA@@YAXXZ", ptr @"?instance@?$St@U?$VC@$0GE@@@@@2AEAU?$VC@$0GE@@@EA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?instance@?$St@U?$VC@$0CHBA@@@@@2AEAU?$VC@$0CHBA@@@EA@@YAXXZ", ptr @"?instance@?$St@U?$VC@$0CHBA@@@@@2AEAU?$VC@$0CHBA@@@EA" }]

@llvm.used = appending global [4 x ptr] [ptr @"?instance@?$St@U?$VC@$00@@@@2AEAU?$VC@$00@@EA", ptr @"?instance@?$St@U?$VC@$09@@@@2AEAU?$VC@$09@@EA", ptr @"?instance@?$St@U?$VC@$0GE@@@@@2AEAU?$VC@$0GE@@@EA", ptr @"?instance@?$St@U?$VC@$0CHBA@@@@@2AEAU?$VC@$0CHBA@@@EA"], section "llvm.metadata"

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

define linkonce_odr dso_local void @"??__E?instance@?$St@U?$VC@$00@@@@2AEAU?$VC@$00@@EA@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"?create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ"()
  store ptr %t0, ptr @"?instance@?$St@U?$VC@$00@@@@2AEAU?$VC@$00@@EA", align 8
  ret void
}

$"??__E?instance@?$St@U?$VC@$00@@@@2AEAU?$VC@$00@@EA@@YAXXZ" = comdat any

$"?instance@?$St@U?$VC@$00@@@@2AEAU?$VC@$00@@EA" = comdat any

@"?instance@?$St@U?$VC@$00@@@@2AEAU?$VC@$00@@EA" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

define linkonce_odr dso_local void @"??__E?instance@?$St@U?$VC@$09@@@@2AEAU?$VC@$09@@EA@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"?create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ"()
  store ptr %t0, ptr @"?instance@?$St@U?$VC@$09@@@@2AEAU?$VC@$09@@EA", align 8
  ret void
}

$"??__E?instance@?$St@U?$VC@$09@@@@2AEAU?$VC@$09@@EA@@YAXXZ" = comdat any

$"?instance@?$St@U?$VC@$09@@@@2AEAU?$VC@$09@@EA" = comdat any

@"?instance@?$St@U?$VC@$09@@@@2AEAU?$VC@$09@@EA" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

define linkonce_odr dso_local void @"??__E?instance@?$St@U?$VC@$0GE@@@@@2AEAU?$VC@$0GE@@@EA@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"?create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ"()
  store ptr %t0, ptr @"?instance@?$St@U?$VC@$0GE@@@@@2AEAU?$VC@$0GE@@@EA", align 8
  ret void
}

$"??__E?instance@?$St@U?$VC@$0GE@@@@@2AEAU?$VC@$0GE@@@EA@@YAXXZ" = comdat any

$"?instance@?$St@U?$VC@$0GE@@@@@2AEAU?$VC@$0GE@@@EA" = comdat any

@"?instance@?$St@U?$VC@$0GE@@@@@2AEAU?$VC@$0GE@@@EA" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

define linkonce_odr dso_local void @"??__E?instance@?$St@U?$VC@$0CHBA@@@@@2AEAU?$VC@$0CHBA@@@EA@@YAXXZ"() comdat {
L0:
  %t0 = call ptr @"?create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ"()
  store ptr %t0, ptr @"?instance@?$St@U?$VC@$0CHBA@@@@@2AEAU?$VC@$0CHBA@@@EA", align 8
  ret void
}

$"??__E?instance@?$St@U?$VC@$0CHBA@@@@@2AEAU?$VC@$0CHBA@@@EA@@YAXXZ" = comdat any

$"?instance@?$St@U?$VC@$0CHBA@@@@@2AEAU?$VC@$0CHBA@@@EA" = comdat any

@"?instance@?$St@U?$VC@$0CHBA@@@@@2AEAU?$VC@$0CHBA@@@EA" = linkonce_odr dso_local global [8 x i8] zeroinitializer, comdat, align 8

$"?t@?1??create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ@4U3@A" = comdat any

@"?t@?1??create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ@4U3@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?$TSS0@?1??create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ@4HA" = comdat any

@"?$TSS0@?1??create@?$St@U?$VC@$00@@@@SAAEAU?$VC@$00@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?t@?1??create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ@4U3@A" = comdat any

@"?t@?1??create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ@4U3@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?$TSS0@?1??create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ@4HA" = comdat any

@"?$TSS0@?1??create@?$St@U?$VC@$09@@@@SAAEAU?$VC@$09@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?t@?1??create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ@4U3@A" = comdat any

@"?t@?1??create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ@4U3@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?$TSS0@?1??create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ@4HA" = comdat any

@"?$TSS0@?1??create@?$St@U?$VC@$0GE@@@@@SAAEAU?$VC@$0GE@@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?t@?1??create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ@4U3@A" = comdat any

@"?t@?1??create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ@4U3@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?$TSS0@?1??create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ@4HA" = comdat any

@"?$TSS0@?1??create@?$St@U?$VC@$0CHBA@@@@@SAAEAU?$VC@$0CHBA@@@XZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

