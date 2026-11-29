# مثال 717487 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717487-words-nothe-sortw-initials.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the purple"), "e", "حالة 2")
تأكد_يساوي(ف("light night apple banana summer"), "ggaae", "حالة 3")
تأكد_يساوي(ف("radar stone eye kayak planet garden star"), "aeeaaaa", "حالة 4")
تأكد_يساوي(ف("star orange eye eye stone summer ocean rocket purple"), "aaeeeeace", "حالة 5")
