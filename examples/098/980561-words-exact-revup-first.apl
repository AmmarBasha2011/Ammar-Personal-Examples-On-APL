# مثال 980561 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق العكس بحروف كبيرة، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter exact, map revup, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980561-words-exact-revup-first.apl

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
    لو طول(w) == 4:
      r.أضف(w[::-1].علوي())
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star"), "RATS", "حالة 2")
تأكد_يساوي(ف("purple ocean market eye banana"), "", "حالة 3")
تأكد_يساوي(ف("market forest winter brown light apple radar"), "", "حالة 4")
تأكد_يساوي(ف("lazy fox yellow rocket orange forest market window eye"), "YZAL", "حالة 5")
