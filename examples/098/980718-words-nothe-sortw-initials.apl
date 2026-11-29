# مثال 980718 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980718-words-nothe-sortw-initials.apl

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
تأكد_يساوي(ف("orange jumps"), "aj", "حالة 2")
تأكد_يساوي(ف("garden silver forest winter moon tent"), "aeeeme", "حالة 3")
تأكد_يساوي(ف("bridge item summer garden garden cloud pencil"), "beeaacc", "حالة 4")
تأكد_يساوي(ف("noon banana banana yellow tree apple"), "naaeea", "حالة 5")
