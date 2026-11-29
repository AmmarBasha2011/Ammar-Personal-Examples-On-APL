# مثال 190243 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق طول الكلمة كنص، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter vend, map len, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190243-words-vend-len-first.apl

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
    لو w[-1] في "aeiou":
      r.أضف(str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud code"), "4", "حالة 2")
تأكد_يساوي(ف("forest noon ocean garden rocket level"), "", "حالة 3")
تأكد_يساوي(ف("stone orange silver item stone data code purple"), "5", "حالة 4")
تأكد_يساوي(ف("ocean data pencil rocket cloud item code stone"), "4", "حالة 5")
