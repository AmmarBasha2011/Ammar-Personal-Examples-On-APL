# مثال 717221 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter exact, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717221-words-exact-upper-revorder.apl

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
    لو طول(w) == 6:
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop over"), [], "حالة 2")
تأكد_يساوي(ف("summer yellow list lazy"), ["YELLOW", "SUMMER"], "حالة 3")
تأكد_يساوي(ف("lazy bridge bridge silver silver river level"), ["SILVER", "SILVER", "BRIDGE", "BRIDGE"], "حالة 4")
تأكد_يساوي(ف("brown over ocean noon window fox level bridge garden"), ["GARDEN", "BRIDGE", "WINDOW"], "حالة 5")
