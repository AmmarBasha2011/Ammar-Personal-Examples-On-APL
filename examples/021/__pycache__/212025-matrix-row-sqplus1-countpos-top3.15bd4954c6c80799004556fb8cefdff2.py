
# apl-source:1
# مثال 212025 — مصفوفة: على الصفوف نطبّق مربع زائد واحد ثم عدد الموجب، ونطلع أكبر ثلاثة (نسخة بقيم مختلفة)
# apl-source:2
# matrix rows map sqplus1, aggregate countpos, reduce top3
# apl-source:3
# Demonstrates: المصفوفات: صفوف وأعمدة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/021/212025-matrix-row-sqplus1-countpos-top3.apl
# apl-source:6

# apl-source:7
# نمشي على الصفوف واحد واحد
# apl-source:8
# نحوّل ونلخّص كل واحد ونجمع الناتج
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
def ف(m):
  # apl-source:19
  r = []
  # apl-source:20
  for row in m:
    # apl-source:21
    t = [x * x + 1 for x in row]
    # apl-source:22
    r.append(len([y for y in t if y > 0]))
  # apl-source:23
  return sorted(r, reverse=True)[:3]
# apl-source:24
تأكد_يساوي(ف([[-9, 13]]), [2], "حالة 1")
# apl-source:25
تأكد_يساوي(ف([[9, -7], [13, 11]]), [2, 2], "حالة 2")
# apl-source:26
تأكد_يساوي(ف([[-1, 2, -1], [-1, 18, 0]]), [3, 3], "حالة 3")
# apl-source:27
تأكد_يساوي(ف([[-8, 1, -4], [20, 5, 15], [-4, 7, 12]]), [3, 3, 3], "حالة 4")
# apl-source:28
تأكد_يساوي(ف([[13, 12, -7, -8], [15, 2, 15, 8], [17, 0, -8, -4]]), [4, 4, 4], "حالة 5")
# apl-source:29
