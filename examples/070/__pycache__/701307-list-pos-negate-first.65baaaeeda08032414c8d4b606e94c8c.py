
# apl-source:1
# مثال 701307 — قائمة: نفلتر الموجبة، نحوّل بـعكس الإشارة، ونطلع أول عنصر (-1 لو فاضية) (نسخة بقيم مختلفة)
# apl-source:2
# filter pos, map negate, reduce first
# apl-source:3
# Demonstrates: تصفية وتحويل وتجميع القوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/070/701307-list-pos-negate-first.apl
# apl-source:6

# apl-source:7
# نمرر كل عنصر على شرط الفلترة
# apl-source:8
# نحوّل اللي نجح ونجمع النتيجة
# apl-source:9

# apl-source:10
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:11
  if فعلي != متوقع:
    # apl-source:12
    print("فشل:", اسم)
    # apl-source:13
    print("  متوقع:", متوقع)
    # apl-source:14
    print("  فعلي:", فعلي)
    # apl-source:15
    قياسي_نظام_اخرج(1)
  # apl-source:16
  print("ناجح:", اسم)
# apl-source:17

# apl-source:18
def ف(a):
  # apl-source:19
  r = []
  # apl-source:20
  for x in a:
    # apl-source:21
    if x > 0:
      # apl-source:22
      r.append(-x)
  # apl-source:23
  if len(r) == 0:
    # apl-source:24
    return -1
  # apl-source:25
  return r[0]
# apl-source:26
تأكد_يساوي(ف([]), -1, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([27, -2]), -27, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([13, -3, 8, 29]), -13, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([19, 2, -4, 11, 15]), -19, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([6, 20, -1, -3, -5]), -6, "حالة 5")
# apl-source:31
