# مثال 717491 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717491-words-nothe-tag-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("bridge yellow code"), 3, "حالة 2")
تأكد_يساوي(ف("winter dog light kayak radar noon"), 6, "حالة 3")
تأكد_يساوي(ف("silver silver list brown purple market light"), 7, "حالة 4")
تأكد_يساوي(ف("light market jumps banana cloud noon"), 6, "حالة 5")
