# مثال 191406 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191406-words-nothe-last-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple eye cloud"), ["d", "e", "e"], "حالة 2")
تأكد_يساوي(ف("jumps rocket pencil data loop"), ["p", "a", "l", "t", "s"], "حالة 3")
تأكد_يساوي(ف("tree planet purple orange rocket"), ["t", "e", "e", "t", "e"], "حالة 4")
تأكد_يساوي(ف("rocket banana radar light tree banana summer star"), ["r", "r", "a", "e", "t", "r", "a", "t"], "حالة 5")
