; ModuleID = '/tmp/an/v1.cpp'
source_filename = "/tmp/an/v1.cpp"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc19.33.0"

$"??__E?$registered@$$BY09D@@YAXXZ" = comdat any

$"??$reg@$$BY09D@@YAHXZ" = comdat any

$"??__E?$plain@$$BY0GE@D@@YAXXZ" = comdat any

$"??$reg@$$BY0GE@D@@YAHXZ" = comdat any

$"??__E?$registered@$$BY0DOI@D@@YAXXZ" = comdat any

$"??$reg@$$BY0DOI@D@@YAHXZ" = comdat any

$"??_C@_03PMGGPEJJ@?$CFd?6?$AA@" = comdat any

$"??$registered@$$BY09D@@3HA" = comdat any

$"??$plain@$$BY0GE@D@@3HA" = comdat any

$"??$registered@$$BY0DOI@D@@3HA" = comdat any

@"?n@@3HA" = dso_local global i32 0, align 4
@"??_C@_03PMGGPEJJ@?$CFd?6?$AA@" = linkonce_odr dso_local unnamed_addr constant [4 x i8] c"%d\0A\00", comdat, align 1
@"??$registered@$$BY09D@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4
@"??$plain@$$BY0GE@D@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4
@"??$registered@$$BY0DOI@D@@3HA" = linkonce_odr dso_local global i32 0, comdat, align 4
@llvm.global_ctors = appending global [3 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?$registered@$$BY09D@@YAXXZ", ptr @"??$registered@$$BY09D@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$plain@$$BY0GE@D@@YAXXZ", ptr @"??$plain@$$BY0GE@D@@3HA" }, { i32, ptr, ptr } { i32 65535, ptr @"??__E?$registered@$$BY0DOI@D@@YAXXZ", ptr @"??$registered@$$BY0DOI@D@@3HA" }]
@llvm.used = appending global [3 x ptr] [ptr @"??$registered@$$BY09D@@3HA", ptr @"??$plain@$$BY0GE@D@@3HA", ptr @"??$registered@$$BY0DOI@D@@3HA"], section "llvm.metadata"

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define dso_local noundef i32 @main() #0 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %2 = load i32, ptr @"?n@@3HA", align 4
  %3 = call i32 (ptr, ...) @printf(ptr noundef @"??_C@_03PMGGPEJJ@?$CFd?6?$AA@", i32 noundef %2)
  ret i32 0
}

declare dso_local i32 @printf(ptr noundef, ...) #1

; Function Attrs: noinline uwtable
define linkonce_odr dso_local void @"??__E?$registered@$$BY09D@@YAXXZ"() #2 comdat {
  %1 = call noundef i32 @"??$reg@$$BY09D@@YAHXZ"()
  store i32 %1, ptr @"??$registered@$$BY09D@@3HA", align 4
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @"??$reg@$$BY09D@@YAHXZ"() #3 comdat {
  %1 = load i32, ptr @"?n@@3HA", align 4
  %2 = sext i32 %1 to i64
  %3 = add i64 %2, 10
  %4 = trunc i64 %3 to i32
  store i32 %4, ptr @"?n@@3HA", align 4
  ret i32 1
}

; Function Attrs: noinline uwtable
define linkonce_odr dso_local void @"??__E?$plain@$$BY0GE@D@@YAXXZ"() #2 comdat {
  %1 = call noundef i32 @"??$reg@$$BY0GE@D@@YAHXZ"()
  store i32 %1, ptr @"??$plain@$$BY0GE@D@@3HA", align 4
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @"??$reg@$$BY0GE@D@@YAHXZ"() #3 comdat {
  %1 = load i32, ptr @"?n@@3HA", align 4
  %2 = sext i32 %1 to i64
  %3 = add i64 %2, 100
  %4 = trunc i64 %3 to i32
  store i32 %4, ptr @"?n@@3HA", align 4
  ret i32 1
}

; Function Attrs: noinline uwtable
define linkonce_odr dso_local void @"??__E?$registered@$$BY0DOI@D@@YAXXZ"() #2 comdat {
  %1 = call noundef i32 @"??$reg@$$BY0DOI@D@@YAHXZ"()
  store i32 %1, ptr @"??$registered@$$BY0DOI@D@@3HA", align 4
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr dso_local noundef i32 @"??$reg@$$BY0DOI@D@@YAHXZ"() #3 comdat {
  %1 = load i32, ptr @"?n@@3HA", align 4
  %2 = sext i32 %1 to i64
  %3 = add i64 %2, 1000
  %4 = trunc i64 %3 to i32
  store i32 %4, ptr @"?n@@3HA", align 4
  ret i32 1
}

attributes #0 = { mustprogress noinline norecurse optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { noinline uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { mustprogress noinline nounwind optnone uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.linker.options = !{}
!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 2}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{i32 1, !"MaxTLSAlign", i32 65536}
!4 = !{!"clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)"}
