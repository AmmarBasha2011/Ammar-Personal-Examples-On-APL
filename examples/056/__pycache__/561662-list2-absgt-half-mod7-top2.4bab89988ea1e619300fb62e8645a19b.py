
# apl-source:1
# مثال 561662 — قائمة: نفلتر اللي قيمتها المطلقة أكبر من 5، نحوّل بـنصف القيمة (قسمة صحيحة)، نفلتر الناتج اللي باقي قسمتها على 7 أقل من 3، ونطلع مجموع أول اثنين (نسخة بقيم مختلفة)
# apl-source:2
# filter absgt, map half, filter result mod7, reduce top2
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/056/561662-list2-absgt-half-mod7-top2.apl
# apl-source:6

# apl-source:7
# نفلتر العنصر ونحوّله
# apl-source:8
# نفلتر الناتج ونجمعه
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
    if abs(x) > 5:
      # apl-source:22
      y = x // 2
      # apl-source:23
      if y % 7 < 3:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sum(r[:2])
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([4, 7, 2]), 0, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([11, 27, 29, 10, 5]), 14, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([4, 16, 5, 29, 29, 27, 7]), 22, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([25, -6, -4, -2, 27, 0, 28, -6, 19]), 23, "حالة 5")
# apl-source:31
