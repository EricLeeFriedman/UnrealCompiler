target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v58 = alloca [1 x i8], align 1
  %v59 = alloca [16 x i8], align 8
  %v60 = alloca i32, align 4
  call void @"??$?BV?$initializer_list@D@std@@$0A@@nasty@@QEBA?AV?$initializer_list@D@std@@XZ"(ptr %v58, ptr sret([16 x i8]) align 8 %v59)
  %t0 = call i32 @"??$?BH$0A@@nasty@@QEBAHXZ"(ptr %v58)
  store i32 %t0, ptr %v60, align 4
  %t1 = call i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %v59)
  %t2 = load i32, ptr %v60, align 4
  %t3 = mul nsw i32 10, %t2
  %t4 = sext i32 %t3 to i64
  %t5 = add i64 %t1, %t4
  %t6 = trunc i64 %t5 to i32
  ret i32 %t6
}

define linkonce_odr dso_local void @"??$?BV?$initializer_list@D@std@@$0A@@nasty@@QEBA?AV?$initializer_list@D@std@@XZ"(ptr %this, ptr sret([16 x i8]) align 8 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 @"??$ilist42@D@@3V?$initializer_list@D@std@@B", i64 16, i1 false)
  ret void
}

$"??$?BV?$initializer_list@D@std@@$0A@@nasty@@QEBA?AV?$initializer_list@D@std@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH$0A@@nasty@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??$?BH$0A@@nasty@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i64 @"?size@?$initializer_list@D@std@@QEBA_KXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = ptrtoint ptr %t2 to i64
  %t6 = ptrtoint ptr %t4 to i64
  %t7 = sub i64 %t5, %t6
  ret i64 %t7
}

$"?size@?$initializer_list@D@std@@QEBA_KXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"??__E?$ilist42@D@@3V?$initializer_list@D@std@@B@@YAXXZ"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

$"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B" = comdat any

@"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B" = linkonce_odr dso_local global [2 x i8] zeroinitializer, comdat, align 1

define internal void @"??__E?$ilist42@D@@3V?$initializer_list@D@std@@B@@YAXXZ"() {
L0:
  store i8 52, ptr @"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B", align 1
  %t0 = getelementptr inbounds i8, ptr @"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B", i64 1
  store i8 50, ptr %t0, align 1
  store ptr @"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B", ptr @"??$ilist42@D@@3V?$initializer_list@D@std@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"??$ilist42@D@@3V?$initializer_list@D@std@@B", i64 8
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@?$ilist42@D@@3V?$initializer_list@D@std@@B", i64 2
  store ptr %t2, ptr %t1, align 8
  ret void
}

@"??$ilist42@D@@3V?$initializer_list@D@std@@B" = internal global [16 x i8] zeroinitializer, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

