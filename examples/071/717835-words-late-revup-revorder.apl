# مثال 717835 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717835-words-late-revup-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[::-1].علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item noon quick"), ["KCIUQ", "NOON"], "حالة 2")
تأكد_يساوي(ف("eye forest winter light"), ["RETNIW"], "حالة 3")
تأكد_يساوي(ف("loop winter tree ocean forest level"), ["NAECO", "EERT", "RETNIW"], "حالة 4")
تأكد_يساوي(ف("star tree level level forest light kayak apple tent"), ["TNET", "EERT", "RATS"], "حالة 5")
