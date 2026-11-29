# مثال 717393 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717393-words-nothe-rev-initials.apl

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
      r.أضف(w[::-1])
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana summer purple"), "are", "حالة 2")
تأكد_يساوي(ف("noon dog pencil bridge code"), "nglee", "حالة 3")
تأكد_يساوي(ف("pencil bridge over fox orange data moon orange"), "lerxeane", "حالة 4")
تأكد_يساوي(ف("moon star winter night fox loop"), "nrrtxp", "حالة 5")
