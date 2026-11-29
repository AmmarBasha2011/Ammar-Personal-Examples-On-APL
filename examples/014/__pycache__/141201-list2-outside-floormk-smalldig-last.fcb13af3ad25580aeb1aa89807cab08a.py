
# apl-source:1
# مثال 141201 — قائمة: نفلتر اللي خارج المدى من -5 إلى 5، نحوّل بـالتقريب لأسفل لمضاعف 5، نفلتر الناتج اللي آخر رقمها أقل من 5، ونطلع آخر عنصر (-1 لو فاضية)
# apl-source:2
# filter outside, map floormk, filter result smalldig, reduce last
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/014/141201-list2-outside-floormk-smalldig-last.apl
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
    if x > 5 or x < -5:
      # apl-source:22
      y = x // 5 * 5
      # apl-source:23
      if abs(y) % 10 < 5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return -1
  # apl-source:27
  return r[len(r) - 1]
# apl-source:28
تأكد_يساوي(ف([]), -1, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([-6]), -10, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([30, 1, 25, 14, 28]), 10, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([4, 18, 26, 4, 26, 23, 3, 14]), 10, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([24, 8, 29, 12, -8, -8, 20, 7]), 20, "حالة 5")
# apl-source:33
