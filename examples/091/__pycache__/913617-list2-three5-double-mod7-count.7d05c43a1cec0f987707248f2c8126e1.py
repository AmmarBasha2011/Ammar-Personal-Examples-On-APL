
# apl-source:1
# مثال 913617 — قائمة: نفلتر من مضاعفات 3 أو 5، نحوّل بـالضعف، نفلتر الناتج اللي باقي قسمتها على 7 أقل من 3، ونطلع العدد (نسخة بقيم مختلفة)
# apl-source:2
# filter three5, map double, filter result mod7, reduce count
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/091/913617-list2-three5-double-mod7-count.apl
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
    if x % 3 == 0 or x % 5 == 0:
      # apl-source:22
      y = x * 2
      # apl-source:23
      if y % 7 < 3:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len(r)
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([23, 6]), 0, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([17, 21, 0, 3, 12, 7, -7]), 2, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-4, -6, 1, 12, 12, -7]), 1, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([16, 5, 28, 7, -6, 10, 11, 14]), 1, "حالة 5")
# apl-source:31
