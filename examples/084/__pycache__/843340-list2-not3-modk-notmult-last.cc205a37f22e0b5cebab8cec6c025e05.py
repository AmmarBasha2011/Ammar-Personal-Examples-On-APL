
# apl-source:1
# مثال 843340 — قائمة: نفلتر اللي مش من مضاعفات 3، نحوّل بـباقي القسمة على 3، نفلتر الناتج اللي مش من مضاعفات 3، ونطلع آخر عنصر (-1 لو فاضية) (نسخة بقيم مختلفة)
# apl-source:2
# filter not3, map modk, filter result notmult, reduce last
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/084/843340-list2-not3-modk-notmult-last.apl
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
      y = x % 3
      # apl-source:23
      if y % 3 != 0:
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
تأكد_يساوي(ف([15, 25, 30]), 1, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([18, 9, 19, 13, -7]), 2, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([-7, 20, 25, 20, 13]), 1, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([-4, 26, -1, 3, 4, 5, -3]), 2, "حالة 5")
# apl-source:33
