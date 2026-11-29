# مثال 453286 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter vend, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453286-words-vend-revup-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night night lazy"), [], "حالة 2")
تأكد_يساوي(ف("lazy list silver list banana"), ["ANANAB"], "حالة 3")
تأكد_يساوي(ف("stone window bridge summer fox bridge jumps"), ["EGDIRB", "EGDIRB", "ENOTS"], "حالة 4")
تأكد_يساوي(ف("kayak garden market banana ocean loop jumps"), ["ANANAB"], "حالة 5")
