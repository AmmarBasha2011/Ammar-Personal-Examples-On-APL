# مثال 454791 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454791-words-late-revup-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night"), ["THGIN"], "حالة 2")
تأكد_يساوي(ف("jumps moon ocean dog"), ["NOOM", "NAECO"], "حالة 3")
تأكد_يساوي(ف("list eye rocket kayak item lazy kayak star"), ["TEKCOR", "RATS"], "حالة 4")
تأكد_يساوي(ف("bridge moon ocean banana river radar market"), ["TEKRAM", "REVIR", "RADAR", "NOOM", "NAECO"], "حالة 5")
