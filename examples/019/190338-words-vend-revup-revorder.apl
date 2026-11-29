# مثال 190338 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter vend, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190338-words-vend-revup-revorder.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item"), [], "حالة 2")
تأكد_يساوي(ف("jumps yellow radar apple fox"), ["ELPPA"], "حالة 3")
تأكد_يساوي(ف("banana light cloud stone noon code star"), ["EDOC", "ENOTS", "ANANAB"], "حالة 4")
تأكد_يساوي(ف("river orange banana winter kayak loop"), ["ANANAB", "EGNARO"], "حالة 5")
