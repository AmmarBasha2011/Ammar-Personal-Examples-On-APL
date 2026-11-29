# مثال 191199 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191199-words-exact-upper-join.apl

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
    لو طول(w) == 5:
      r.أضف(w.علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon the"), "", "حالة 2")
تأكد_يساوي(ف("orange star moon forest ocean"), "OCEAN", "حالة 3")
تأكد_يساوي(ف("lazy summer market brown planet"), "BROWN", "حالة 4")
تأكد_يساوي(ف("kayak ocean noon quick purple eye radar"), "KAYAK OCEAN QUICK RADAR", "حالة 5")
