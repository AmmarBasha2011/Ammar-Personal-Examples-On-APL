# مثال 190727 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع العدد (نسخة بقيم مختلفة)
# words filter early, map two, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190727-words-early-two-count.apl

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
    لو w[0] < "m":
      r.أضف(w[:2])
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("orange winter"), 0, "حالة 2")
تأكد_يساوي(ف("fox banana rocket planet purple purple"), 2, "حالة 3")
تأكد_يساوي(ف("night the cloud the lazy level noon river"), 3, "حالة 4")
تأكد_يساوي(ف("quick window noon pencil stone yellow tree orange"), 0, "حالة 5")
