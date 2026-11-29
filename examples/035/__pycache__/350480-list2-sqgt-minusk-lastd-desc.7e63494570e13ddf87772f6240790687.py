
# apl-source:1
# مثال 350480 — قائمة: نفلتر اللي مربعها أكبر من 6، نحوّل بـناقص 6، نفلتر الناتج اللي آخر رقمها 6، ونطلع الترتيب التنازلي (نسخة بقيم مختلفة)
# apl-source:2
# filter sqgt, map minusk, filter result lastd, reduce desc
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/035/350480-list2-sqgt-minusk-lastd-desc.apl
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
    if x * x > 6:
      # apl-source:22
      y = x - 6
      # apl-source:23
      if abs(y) % 10 == 6:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r, reverse=True)
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([17, -1]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([17, -4, 12, -3, -6, 22, 9]), [16, 6], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([6, 30, 22, 5, 14, 5, 16, -4]), [16], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([30, -7, 2, 2, 12, 13, 24, 8]), [6], "حالة 5")
# apl-source:31
