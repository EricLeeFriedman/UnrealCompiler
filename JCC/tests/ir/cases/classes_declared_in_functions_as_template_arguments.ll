target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?ext@@YAHH@Z"(i32 %a0) {
L0:
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"??$size_of@UA@?2??ext@@YAHH@Z@@@YAHXZ"()
  ret i32 %t2
L2:
  %t3 = load atomic i32, ptr @"static.43.0.guard" unordered, align 4
  %t4 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t5 = load i32, ptr %t4, align 4
  %t6 = icmp sgt i32 %t3, %t5
  br i1 %t6, label %L3, label %L5, !prof !{!"branch_weights", i32 1, i32 2000}
L3:
  call void @_Init_thread_header(ptr @"static.43.0.guard")
  %t7 = load atomic i32, ptr @"static.43.0.guard" unordered, align 4
  %t8 = icmp eq i32 %t7, -1
  br i1 %t8, label %L4, label %L5
L4:
  %v43 = getelementptr inbounds i8, ptr @"static.43.0", i64 0
  %t9 = call ptr @"??0?$Stat@UC@?1??ext@@YAHH@Z@@@QEAA@XZ"(ptr %v43)
  call void @_Init_thread_footer(ptr @"static.43.0.guard")
  br label %L5
L5:
  %t10 = load i32, ptr %v32, align 4
  %t11 = icmp sgt i32 %t10, 5
  br i1 %t11, label %L6, label %L7
L6:
  %t12 = call i32 @"?get@?$Stat@UC@?1??ext@@YAHH@Z@@@QEBAHXZ"(ptr @"static.43.0")
  ret i32 %t12
L7:
  %t13 = call i32 @"??$size_of@UA@?1??ext@@YAHH@Z@@@YAHXZ"()
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?inl@@YAHH@Z"(i32 0)
  %t1 = call i32 @"?inl@@YAHH@Z"(i32 1)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?ext@@YAHH@Z"(i32 0)
  %t5 = mul nsw i32 %t4, 1000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?ext@@YAHH@Z"(i32 1)
  %t8 = mul nsw i32 %t7, 10000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?ext@@YAHH@Z"(i32 9)
  %t11 = mul nsw i32 %t10, 100000
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define linkonce_odr dso_local i32 @"??$size_of@UA@?2??ext@@YAHH@Z@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$size_of@UA@?2??ext@@YAHH@Z@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Stat@UC@?1??ext@@YAHH@Z@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 6 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0?$Stat@UC@?1??ext@@YAHH@Z@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?get@?$Stat@UC@?1??ext@@YAHH@Z@@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@?$Stat@UC@?1??ext@@YAHH@Z@@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@UA@?1??ext@@YAHH@Z@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

$"??$size_of@UA@?1??ext@@YAHH@Z@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?inl@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = icmp sgt i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i32 @"??$size_of@UB@?4??inl@@YAHH@Z@@@YAHXZ"()
  %t3 = call i32 @"??$size_of@UA@?4??inl@@YAHH@Z@@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
L2:
  %t6 = call i32 @"??$size_of@UA@?1??inl@@YAHH@Z@@@YAHXZ"()
  ret i32 %t6
}

$"?inl@@YAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@UB@?4??inl@@YAHH@Z@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 5 to i32
  ret i32 %t0
}

$"??$size_of@UB@?4??inl@@YAHH@Z@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@UA@?4??inl@@YAHH@Z@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 7 to i32
  ret i32 %t0
}

$"??$size_of@UA@?4??inl@@YAHH@Z@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@UA@?1??inl@@YAHH@Z@@@YAHXZ"() comdat {
L0:
  %t0 = trunc i64 3 to i32
  ret i32 %t0
}

$"??$size_of@UA@?1??inl@@YAHH@Z@@@YAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.43.0" = internal global [4 x i8] zeroinitializer, align 4

@"static.43.0.guard" = internal global i32 0, align 4

