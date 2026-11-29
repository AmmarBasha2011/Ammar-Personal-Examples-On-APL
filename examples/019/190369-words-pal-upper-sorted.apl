# مثال 190369 — جملة: ناخد الكلمات المتماثلة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map upper, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190369-words-pal-upper-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(w.علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown noon item"), ["NOON"], "حالة 2")
تأكد_يساوي(ف("list item ocean lazy"), [], "حالة 3")
تأكد_يساوي(ف("brown jumps lazy banana tent kayak jumps"), ["KAYAK"], "حالة 4")
تأكد_يساوي(ف("lazy bridge planet over purple level kayak jumps"), ["KAYAK", "LEVEL"], "حالة 5")
