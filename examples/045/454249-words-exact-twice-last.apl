# مثال 454249 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق تكرار الكلمة، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter exact, map twice, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454249-words-exact-twice-last.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog radar"), "", "حالة 2")
تأكد_يساوي(ف("eye loop level pencil silver radar"), "silversilver", "حالة 3")
تأكد_يساوي(ف("tent rocket market summer planet ocean noon"), "planetplanet", "حالة 4")
تأكد_يساوي(ف("data data jumps purple planet lazy list winter yellow"), "yellowyellow", "حالة 5")
