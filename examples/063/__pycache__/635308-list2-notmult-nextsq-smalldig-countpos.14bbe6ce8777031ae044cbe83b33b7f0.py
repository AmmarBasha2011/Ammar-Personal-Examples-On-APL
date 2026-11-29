
# apl-source:1
# مثال 635308 — قائمة: نفلتر اللي مش من مضاعفات 4، نحوّل بـمربع التالي، نفلتر الناتج اللي آخر رقمها أقل من 5، ونطلع عدد الموجب (نسخة بقيم مختلفة)
# apl-source:2
# filter notmult, map nextsq, filter result smalldig, reduce countpos
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/063/635308-list2-notmult-nextsq-smalldig-countpos.apl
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
    if x % 4 != 0:
      # apl-source:22
      y = (x + 1) * (x + 1)
      # apl-source:23
      if abs(y) % 10 < 5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len([y for y in r if y > 0])
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([13]), 0, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([25, 20, 4, 17]), 1, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([1, 1, -1, 19, 27, 24, -8, 30]), 5, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([-3, 29, 17, 2, -6]), 3, "حالة 5")
# apl-source:31
