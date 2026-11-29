# مثال 190411 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190411-words-pal-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye pencil"), "eyeeye", "حالة 2")
تأكد_يساوي(ف("level winter winter tree item"), "levellevel", "حالة 3")
تأكد_يساوي(ف("bridge night loop code river the quick list"), "", "حالة 4")
تأكد_يساوي(ف("kayak star brown quick level eye eye level"), "levellevel", "حالة 5")
