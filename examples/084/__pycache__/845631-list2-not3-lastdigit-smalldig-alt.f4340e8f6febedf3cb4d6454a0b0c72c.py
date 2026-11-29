
# apl-source:1
# مثال 845631 — قائمة: نفلتر اللي مش من مضاعفات 3، نحوّل بـآخر رقم، نفلتر الناتج اللي آخر رقمها أقل من 5، ونطلع المجموع المتناوب (نسخة بقيم مختلفة)
# apl-source:2
# filter not3, map lastdigit, filter result smalldig, reduce alt
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/084/845631-list2-not3-lastdigit-smalldig-alt.apl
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
    if x % 3 != 0:
      # apl-source:22
      y = abs(x) % 10
      # apl-source:23
      if abs(y) % 10 < 5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  t = 0
  # apl-source:26
  for i in range(len(r)):
    # apl-source:27
    if i % 2 == 0:
      # apl-source:28
      t = t + r[i]
    # apl-source:29
    else:
      # apl-source:30
      t = t - r[i]
  # apl-source:31
  return t
# apl-source:32
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:33
تأكد_يساوي(ف([24, 20, -5]), 0, "حالة 2")
# apl-source:34
تأكد_يساوي(ف([5, 4, 29, 26, 11, -2]), 5, "حالة 3")
# apl-source:35
تأكد_يساوي(ف([29, 10, 21, 25, -3]), 0, "حالة 4")
# apl-source:36
تأكد_يساوي(ف([14, 11, 4, 14, 7, -7, 27, 29]), 3, "حالة 5")
# apl-source:37
