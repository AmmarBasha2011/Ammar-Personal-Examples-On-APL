# مثال 190199 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter vend, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190199-words-vend-upper-cat.apl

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
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange"), "ORANGE", "حالة 2")
تأكد_يساوي(ف("yellow purple garden eye star item"), "PURPLEEYE", "حالة 3")
تأكد_يساوي(ف("ocean pencil market level over ocean cloud"), "", "حالة 4")
تأكد_يساوي(ف("window river level light light window"), "", "حالة 5")
