# مثال 980653 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980653-words-nothe-last-join.apl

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
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree"), "e", "حالة 2")
تأكد_يساوي(ف("banana market list tent over market"), "a t t t r t", "حالة 3")
تأكد_يساوي(ف("planet winter jumps star cloud"), "t r s r d", "حالة 4")
تأكد_يساوي(ف("summer market pencil brown garden silver pencil moon radar"), "r t l n n r l n r", "حالة 5")
