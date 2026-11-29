# مثال 191807 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191807-words-late-revup-revorder.apl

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
تأكد_يساوي(ف("cloud fox"), [], "حالة 2")
تأكد_يساوي(ف("window rocket kayak summer over eye"), ["REVO", "REMMUS", "TEKCOR", "WODNIW"], "حالة 3")
تأكد_يساوي(ف("orange market quick bridge market purple"), ["ELPRUP", "TEKRAM", "KCIUQ", "TEKRAM", "EGNARO"], "حالة 4")
تأكد_يساوي(ف("garden light pencil night kayak tree dog"), ["EERT", "THGIN", "LICNEP"], "حالة 5")
