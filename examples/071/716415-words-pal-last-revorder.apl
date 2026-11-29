# مثال 716415 — جملة: ناخد الكلمات المتماثلة، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter pal, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716415-words-pal-last-revorder.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو w == w[::-1]:
      r.أضف(w[-1])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge market jumps"), [], "حالة 2")
تأكد_يساوي(ف("window kayak moon radar bridge"), ["r", "k"], "حالة 3")
تأكد_يساوي(ف("data code pencil night winter quick brown"), [], "حالة 4")
تأكد_يساوي(ف("quick lazy tree kayak data ocean eye tent"), ["e", "k"], "حالة 5")
