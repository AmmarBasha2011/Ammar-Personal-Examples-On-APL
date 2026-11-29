# مثال 191744 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191744-words-late-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone loop"), ["st"], "حالة 2")
تأكد_يساوي(ف("noon cloud orange market"), ["or", "no", "ma"], "حالة 3")
تأكد_يساوي(ف("brown market dog the code cloud"), ["th", "ma"], "حالة 4")
تأكد_يساوي(ف("planet forest moon winter rocket summer planet moon"), ["wi", "su", "ro", "pl", "pl", "mo", "mo"], "حالة 5")
