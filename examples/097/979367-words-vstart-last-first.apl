# مثال 979367 — جملة: ناخد الكلمات اللي تبدأ بحرف متحرك، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vstart, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979367-words-vstart-last-first.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("banana banana stone"), "", "حالة 2")
تأكد_يساوي(ف("code market quick bridge planet"), "", "حالة 3")
تأكد_يساوي(ف("eye brown data item dog quick star"), "e", "حالة 4")
تأكد_يساوي(ف("dog night item yellow river rocket kayak purple"), "m", "حالة 5")
