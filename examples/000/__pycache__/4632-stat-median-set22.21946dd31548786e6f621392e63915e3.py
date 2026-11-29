
# apl-source:1
# مثال 4632 — الوسيط (بعد الترتيب) (مجموعة 22)
# apl-source:2
# median (data set 22)
# apl-source:3
# Demonstrates: إحصاء وبحث
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/000/4632-stat-median-set22.apl
# apl-source:6

# apl-source:7
# إحصاء بسيط على قائمة أعداد صحيحة
# apl-source:8

# apl-source:9
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:10
  if فعلي != متوقع:
    # apl-source:11
    print("فشل:", اسم)
    # apl-source:12
    print("  متوقع:", متوقع)
    # apl-source:13
    print("  فعلي:", فعلي)
    # apl-source:14
    قياسي_نظام_اخرج(1)
  # apl-source:15
  print("ناجح:", اسم)
# apl-source:16

# apl-source:17
def ف(ق):
  # apl-source:18
  س = sorted(ق)
  # apl-source:19
  ن = len(س)
  # apl-source:20
  if ن % 2 == 1:
    # apl-source:21
    return س[ن // 2]
  # apl-source:22
  return (س[ن // 2 - 1] + س[ن // 2]) // 2
# apl-source:23

# apl-source:24
تأكد_يساوي(ف([20, 12, 20, 12, 16, 35, -20]), 16, "حالة 1")
# apl-source:25
تأكد_يساوي(ف([41, 42, 41, 42, -14, -13, -20, 12, -5]), 12, "حالة 2")
# apl-source:26
تأكد_يساوي(ف([-15, 52, 37]), 37, "حالة 3")
# apl-source:27
تأكد_يساوي(ف([53, 16, 52, 32, 50]), 50, "حالة 4")
# apl-source:28
