# مثال 454089 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع متوسط الطول (قسمة صحيحة) (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce avglen
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454089-words-uniq-twice-avglen.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع 0
  ارجع sum([طول(y) لكل y في r]) // طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("the forest rocket"), 10, "حالة 2")
تأكد_يساوي(ف("yellow purple apple level night stone"), 10, "حالة 3")
تأكد_يساوي(ف("loop cloud pencil river lazy night radar radar"), 10, "حالة 4")
تأكد_يساوي(ف("tree orange moon banana moon lazy list window"), 9, "حالة 5")
