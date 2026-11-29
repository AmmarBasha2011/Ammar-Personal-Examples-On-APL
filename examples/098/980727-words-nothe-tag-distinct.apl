# مثال 980727 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980727-words-nothe-tag-distinct.apl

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
    لو w != "the":
      r.أضف(w[0] + str(طول(w)))
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer yellow"), 2, "حالة 2")
تأكد_يساوي(ف("purple loop item eye star purple"), 5, "حالة 3")
تأكد_يساوي(ف("noon market cloud banana tent brown market"), 6, "حالة 4")
تأكد_يساوي(ف("bridge yellow apple orange yellow data eye"), 6, "حالة 5")
