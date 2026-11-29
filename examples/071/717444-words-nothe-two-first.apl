# مثال 717444 — جملة: ناخد الكلمات غير the، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717444-words-nothe-two-first.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver jumps noon"), "si", "حالة 2")
تأكد_يساوي(ف("list rocket light ocean"), "li", "حالة 3")
تأكد_يساوي(ف("garden orange forest lazy yellow lazy radar tree"), "ga", "حالة 4")
تأكد_يساوي(ف("tent summer code level purple garden loop winter bridge"), "te", "حالة 5")
