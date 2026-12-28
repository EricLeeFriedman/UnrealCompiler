target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?add_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?versions@@3UInline@@A" = dso_local global [1032 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00@\00\00\00", align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call i32 @"?set_early@@YAHXZ"()
  store i32 %t0, ptr @"?early_f@@3HA", align 4
  ret void
}

@"?early_f@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?formats@@3PAUFormat@@A" = dso_local global <{ ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8], ptr, [24 x i8] }> <{ ptr @.str.0, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.1, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\01\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.2, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\02\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.3, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\03\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.4, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\04\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.5, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\05\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.6, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\06\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.7, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\07\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.8, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\08\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.9, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\09\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.10, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\0A\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.11, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\0B\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.12, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\0C\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.13, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\0D\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.14, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\0E\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.15, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\0F\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.16, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\10\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.17, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\11\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.18, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\12\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.19, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\13\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.20, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\14\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.21, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\15\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.22, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\16\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.23, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\17\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.24, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\18\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.25, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\19\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.26, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\1A\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.27, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\1B\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.28, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\1C\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.29, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\1D\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.30, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\1E\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.31, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\1F\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.32, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00 \00\00\00\04\00\00\00\00\00\00\00", ptr @.str.33, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00!\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.34, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\22\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.35, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00#\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.36, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00$\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.37, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00%\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.38, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00&\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.39, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00'\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.40, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00(\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.41, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00)\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.42, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00*\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.43, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00+\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.44, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00,\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.45, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00-\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.46, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00.\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.47, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00/\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.48, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\000\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.49, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\001\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.50, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\002\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.51, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\003\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.52, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\004\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.53, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\005\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.54, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\006\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.55, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\007\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.56, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\008\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.57, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\009\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.58, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00:\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.59, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00;\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.60, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00<\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.61, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00=\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.62, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00>\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.63, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00?\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.64, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00@\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.65, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00A\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.66, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00B\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.67, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00C\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.68, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00D\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.69, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00E\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.70, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00F\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.71, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00G\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.72, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00H\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.73, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00I\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.74, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00J\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.75, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00K\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.76, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00L\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.77, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00M\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.78, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00N\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.79, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00O\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.80, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00P\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.81, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00Q\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.82, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00R\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.83, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00S\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.84, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00T\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.85, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00U\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.86, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00V\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.87, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00W\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.88, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00X\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.89, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00Y\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.90, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00Z\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.91, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00[\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.92, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00\5C\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.93, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00]\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.94, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00^\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.95, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00_\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.96, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00`\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.97, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00a\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.98, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00b\00\00\00\04\00\00\00\00\00\00\00", ptr @.str.99, [24 x i8] c"\01\00\00\00\01\00\00\00\01\00\00\00c\00\00\00\04\00\00\00\00\00\00\00" }>, align 16

define dso_local i32 @"?add_early@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?versions@@3UInline@@A", i64 1024
  store i32 3, ptr %t0, align 4
  ret i32 1
}

define dso_local i32 @"?set_early@@YAHXZ"() {
L0:
  %t0 = sext i32 42 to i64
  %t1 = mul i64 %t0, 32
  %t2 = getelementptr inbounds i8, ptr @"?formats@@3PAUFormat@@A", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 28
  store i32 7, ptr %t3, align 4
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = mul nsw i32 %t0, 1000000
  %t2 = getelementptr inbounds i8, ptr @"?versions@@3UInline@@A", i64 1024
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 100000
  %t5 = add nsw i32 %t1, %t4
  %t6 = getelementptr inbounds i8, ptr @"?versions@@3UInline@@A", i64 1028
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t5, %t8
  %t10 = sext i32 42 to i64
  %t11 = mul i64 %t10, 32
  %t12 = getelementptr inbounds i8, ptr @"?formats@@3PAUFormat@@A", i64 %t11
  %t13 = getelementptr inbounds i8, ptr %t12, i64 28
  %t14 = load i32, ptr %t13, align 4
  %t15 = mul i32 %t14, 100
  %t16 = add i32 %t9, %t15
  %t17 = sext i32 99 to i64
  %t18 = mul i64 %t17, 32
  %t19 = getelementptr inbounds i8, ptr @"?formats@@3PAUFormat@@A", i64 %t18
  %t20 = getelementptr inbounds i8, ptr %t19, i64 20
  %t21 = load i32, ptr %t20, align 4
  %t22 = add i32 %t16, %t21
  %t23 = sext i32 99 to i64
  %t24 = mul i64 %t23, 32
  %t25 = getelementptr inbounds i8, ptr @"?formats@@3PAUFormat@@A", i64 %t24
  %t26 = load ptr, ptr %t25, align 8
  %t27 = sext i32 2 to i64
  %t28 = getelementptr inbounds i8, ptr %t26, i64 %t27
  %t29 = load i8, ptr %t28, align 1
  %t30 = sext i8 %t29 to i32
  %t31 = add i32 %t22, %t30
  %t32 = sext i8 57 to i32
  %t33 = sub i32 %t31, %t32
  ret i32 %t33
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [3 x i8] c"f0\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"f1\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"f2\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"f3\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"f4\00", align 1

@.str.5 = private unnamed_addr constant [3 x i8] c"f5\00", align 1

@.str.6 = private unnamed_addr constant [3 x i8] c"f6\00", align 1

@.str.7 = private unnamed_addr constant [3 x i8] c"f7\00", align 1

@.str.8 = private unnamed_addr constant [3 x i8] c"f8\00", align 1

@.str.9 = private unnamed_addr constant [3 x i8] c"f9\00", align 1

@.str.10 = private unnamed_addr constant [4 x i8] c"f10\00", align 1

@.str.11 = private unnamed_addr constant [4 x i8] c"f11\00", align 1

@.str.12 = private unnamed_addr constant [4 x i8] c"f12\00", align 1

@.str.13 = private unnamed_addr constant [4 x i8] c"f13\00", align 1

@.str.14 = private unnamed_addr constant [4 x i8] c"f14\00", align 1

@.str.15 = private unnamed_addr constant [4 x i8] c"f15\00", align 1

@.str.16 = private unnamed_addr constant [4 x i8] c"f16\00", align 1

@.str.17 = private unnamed_addr constant [4 x i8] c"f17\00", align 1

@.str.18 = private unnamed_addr constant [4 x i8] c"f18\00", align 1

@.str.19 = private unnamed_addr constant [4 x i8] c"f19\00", align 1

@.str.20 = private unnamed_addr constant [4 x i8] c"f20\00", align 1

@.str.21 = private unnamed_addr constant [4 x i8] c"f21\00", align 1

@.str.22 = private unnamed_addr constant [4 x i8] c"f22\00", align 1

@.str.23 = private unnamed_addr constant [4 x i8] c"f23\00", align 1

@.str.24 = private unnamed_addr constant [4 x i8] c"f24\00", align 1

@.str.25 = private unnamed_addr constant [4 x i8] c"f25\00", align 1

@.str.26 = private unnamed_addr constant [4 x i8] c"f26\00", align 1

@.str.27 = private unnamed_addr constant [4 x i8] c"f27\00", align 1

@.str.28 = private unnamed_addr constant [4 x i8] c"f28\00", align 1

@.str.29 = private unnamed_addr constant [4 x i8] c"f29\00", align 1

@.str.30 = private unnamed_addr constant [4 x i8] c"f30\00", align 1

@.str.31 = private unnamed_addr constant [4 x i8] c"f31\00", align 1

@.str.32 = private unnamed_addr constant [4 x i8] c"f32\00", align 1

@.str.33 = private unnamed_addr constant [4 x i8] c"f33\00", align 1

@.str.34 = private unnamed_addr constant [4 x i8] c"f34\00", align 1

@.str.35 = private unnamed_addr constant [4 x i8] c"f35\00", align 1

@.str.36 = private unnamed_addr constant [4 x i8] c"f36\00", align 1

@.str.37 = private unnamed_addr constant [4 x i8] c"f37\00", align 1

@.str.38 = private unnamed_addr constant [4 x i8] c"f38\00", align 1

@.str.39 = private unnamed_addr constant [4 x i8] c"f39\00", align 1

@.str.40 = private unnamed_addr constant [4 x i8] c"f40\00", align 1

@.str.41 = private unnamed_addr constant [4 x i8] c"f41\00", align 1

@.str.42 = private unnamed_addr constant [4 x i8] c"f42\00", align 1

@.str.43 = private unnamed_addr constant [4 x i8] c"f43\00", align 1

@.str.44 = private unnamed_addr constant [4 x i8] c"f44\00", align 1

@.str.45 = private unnamed_addr constant [4 x i8] c"f45\00", align 1

@.str.46 = private unnamed_addr constant [4 x i8] c"f46\00", align 1

@.str.47 = private unnamed_addr constant [4 x i8] c"f47\00", align 1

@.str.48 = private unnamed_addr constant [4 x i8] c"f48\00", align 1

@.str.49 = private unnamed_addr constant [4 x i8] c"f49\00", align 1

@.str.50 = private unnamed_addr constant [4 x i8] c"f50\00", align 1

@.str.51 = private unnamed_addr constant [4 x i8] c"f51\00", align 1

@.str.52 = private unnamed_addr constant [4 x i8] c"f52\00", align 1

@.str.53 = private unnamed_addr constant [4 x i8] c"f53\00", align 1

@.str.54 = private unnamed_addr constant [4 x i8] c"f54\00", align 1

@.str.55 = private unnamed_addr constant [4 x i8] c"f55\00", align 1

@.str.56 = private unnamed_addr constant [4 x i8] c"f56\00", align 1

@.str.57 = private unnamed_addr constant [4 x i8] c"f57\00", align 1

@.str.58 = private unnamed_addr constant [4 x i8] c"f58\00", align 1

@.str.59 = private unnamed_addr constant [4 x i8] c"f59\00", align 1

@.str.60 = private unnamed_addr constant [4 x i8] c"f60\00", align 1

@.str.61 = private unnamed_addr constant [4 x i8] c"f61\00", align 1

@.str.62 = private unnamed_addr constant [4 x i8] c"f62\00", align 1

@.str.63 = private unnamed_addr constant [4 x i8] c"f63\00", align 1

@.str.64 = private unnamed_addr constant [4 x i8] c"f64\00", align 1

@.str.65 = private unnamed_addr constant [4 x i8] c"f65\00", align 1

@.str.66 = private unnamed_addr constant [4 x i8] c"f66\00", align 1

@.str.67 = private unnamed_addr constant [4 x i8] c"f67\00", align 1

@.str.68 = private unnamed_addr constant [4 x i8] c"f68\00", align 1

@.str.69 = private unnamed_addr constant [4 x i8] c"f69\00", align 1

@.str.70 = private unnamed_addr constant [4 x i8] c"f70\00", align 1

@.str.71 = private unnamed_addr constant [4 x i8] c"f71\00", align 1

@.str.72 = private unnamed_addr constant [4 x i8] c"f72\00", align 1

@.str.73 = private unnamed_addr constant [4 x i8] c"f73\00", align 1

@.str.74 = private unnamed_addr constant [4 x i8] c"f74\00", align 1

@.str.75 = private unnamed_addr constant [4 x i8] c"f75\00", align 1

@.str.76 = private unnamed_addr constant [4 x i8] c"f76\00", align 1

@.str.77 = private unnamed_addr constant [4 x i8] c"f77\00", align 1

@.str.78 = private unnamed_addr constant [4 x i8] c"f78\00", align 1

@.str.79 = private unnamed_addr constant [4 x i8] c"f79\00", align 1

@.str.80 = private unnamed_addr constant [4 x i8] c"f80\00", align 1

@.str.81 = private unnamed_addr constant [4 x i8] c"f81\00", align 1

@.str.82 = private unnamed_addr constant [4 x i8] c"f82\00", align 1

@.str.83 = private unnamed_addr constant [4 x i8] c"f83\00", align 1

@.str.84 = private unnamed_addr constant [4 x i8] c"f84\00", align 1

@.str.85 = private unnamed_addr constant [4 x i8] c"f85\00", align 1

@.str.86 = private unnamed_addr constant [4 x i8] c"f86\00", align 1

@.str.87 = private unnamed_addr constant [4 x i8] c"f87\00", align 1

@.str.88 = private unnamed_addr constant [4 x i8] c"f88\00", align 1

@.str.89 = private unnamed_addr constant [4 x i8] c"f89\00", align 1

@.str.90 = private unnamed_addr constant [4 x i8] c"f90\00", align 1

@.str.91 = private unnamed_addr constant [4 x i8] c"f91\00", align 1

@.str.92 = private unnamed_addr constant [4 x i8] c"f92\00", align 1

@.str.93 = private unnamed_addr constant [4 x i8] c"f93\00", align 1

@.str.94 = private unnamed_addr constant [4 x i8] c"f94\00", align 1

@.str.95 = private unnamed_addr constant [4 x i8] c"f95\00", align 1

@.str.96 = private unnamed_addr constant [4 x i8] c"f96\00", align 1

@.str.97 = private unnamed_addr constant [4 x i8] c"f97\00", align 1

@.str.98 = private unnamed_addr constant [4 x i8] c"f98\00", align 1

@.str.99 = private unnamed_addr constant [4 x i8] c"f99\00", align 1

