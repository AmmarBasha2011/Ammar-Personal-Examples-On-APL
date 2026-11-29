# مثال 454787 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map revup, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454787-words-late-revup-revorder.apl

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
تأكد_يساوي(ف("market river the"), ["EHT", "REVIR", "TEKRAM"], "حالة 2")
تأكد_يساوي(ف("list moon lazy pencil eye market"), ["TEKRAM", "LICNEP", "NOOM"], "حالة 3")
تأكد_يساوي(ف("orange moon jumps orange winter rocket lazy"), ["TEKCOR", "RETNIW", "EGNARO", "NOOM", "EGNARO"], "حالة 4")
تأكد_يساوي(ف("river noon level tent forest eye loop market"), ["TEKRAM", "TNET", "NOON", "REVIR"], "حالة 5")
