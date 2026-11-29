# مثال 717500 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717500-words-nothe-tag-last.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer ocean jumps"), "j5", "حالة 2")
تأكد_يساوي(ف("tent garden level dog light"), "l5", "حالة 3")
تأكد_يساوي(ف("winter loop summer cloud stone quick dog light"), "l5", "حالة 4")
تأكد_يساوي(ف("star brown purple silver star market"), "m6", "حالة 5")
