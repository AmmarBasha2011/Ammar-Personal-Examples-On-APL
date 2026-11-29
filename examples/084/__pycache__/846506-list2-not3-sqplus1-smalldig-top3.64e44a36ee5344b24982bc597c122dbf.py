
# apl-source:1
# مثال 846506 — قائمة: نفلتر اللي مش من مضاعفات 3، نحوّل بـمربع زائد واحد، نفلتر الناتج اللي آخر رقمها أقل من 5، ونطلع أكبر ثلاثة (نسخة بقيم مختلفة)
# apl-source:2
# filter not3, map sqplus1, filter result smalldig, reduce top3
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/084/846506-list2-not3-sqplus1-smalldig-top3.apl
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
      y = x * x + 1
      # apl-source:23
      if abs(y) % 10 < 5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r, reverse=True)[:3]
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([-3, 21]), [], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([23, -4, 8, 0, 28, 14]), [530], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([10, 17, 22, 22, 11, 25, -2, -5]), [290, 122, 101], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([15, -3, 29, 28, 23]), [842, 530], "حالة 5")
# apl-source:31
