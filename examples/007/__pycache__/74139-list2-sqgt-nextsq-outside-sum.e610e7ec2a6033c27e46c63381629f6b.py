
# apl-source:1
# مثال 74139 — قائمة: نفلتر اللي مربعها أكبر من 9، نحوّل بـمربع التالي، نفلتر الناتج اللي خارج المدى من -9 إلى 9، ونطلع المجموع
# apl-source:2
# filter sqgt, map nextsq, filter result outside, reduce sum
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/007/74139-list2-sqgt-nextsq-outside-sum.apl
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
    if x * x > 9:
      # apl-source:22
      y = (x + 1) * (x + 1)
      # apl-source:23
      if y > 9 or y < -9:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sum(r)
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([24]), 625, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([29, -3, 27, 3, -4, -3]), 1684, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([-6, 14, 26, 6, 12]), 1197, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([14, 12, 8, -7, 13, 20]), 1148, "حالة 5")
# apl-source:31
