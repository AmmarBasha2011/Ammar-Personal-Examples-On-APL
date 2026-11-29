
# apl-source:1
# مثال 565799 — قائمة: نفلتر اللي قيمتها المطلقة أكبر من 6، نحوّل بـثلث القيمة (قسمة صحيحة)، نفلتر الناتج اللي مش من مضاعفات 6، ونطلع الترتيب التصاعدي (نسخة بقيم مختلفة)
# apl-source:2
# filter absgt, map third, filter result notmult, reduce asc
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/056/565799-list2-absgt-third-notmult-asc.apl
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
    if abs(x) > 6:
      # apl-source:22
      y = x // 3
      # apl-source:23
      if y % 6 != 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r)
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([4, 3, 7]), [2], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([3, 25, 10, 20, 10, 27, 16]), [3, 3, 5, 8, 9], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([6, 30, -5, 21, 7, 7, 27, 1]), [2, 2, 7, 9, 10], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([19, -8, -5, 9, 9, 19]), [-3, 3, 3], "حالة 5")
# apl-source:31
