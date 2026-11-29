# مثال 979378 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق تكرار الكلمة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter vstart, map twice, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979378-words-vstart-twice-longest.apl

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
    لو w[0] في "aeiou":
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("summer"), "", "حالة 2")
تأكد_يساوي(ف("pencil light light night quick"), "", "حالة 3")
تأكد_يساوي(ف("list eye tent market river noon"), "eyeeye", "حالة 4")
تأكد_يساوي(ف("star lazy cloud over window market jumps banana"), "overover", "حالة 5")
