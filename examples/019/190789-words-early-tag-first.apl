# مثال 190789 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف مع الطول، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map tag, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190789-words-early-tag-first.apl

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
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window orange"), "", "حالة 2")
تأكد_يساوي(ف("garden the silver pencil orange radar"), "g6", "حالة 3")
تأكد_يساوي(ف("night rocket quick the forest yellow window"), "f6", "حالة 4")
تأكد_يساوي(ف("kayak pencil dog pencil rocket summer the"), "k5", "حالة 5")
