# مثال 191490 — جملة: ناخد الكلمات غير the، نطبّق العكس بحروف كبيرة، ونطلع الحروف الأولى مدموجة (نسخة بقيم مختلفة)
# words filter nothe, map revup, reduce initials
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191490-words-nothe-revup-initials.apl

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
    لو w != "the":
      r.أضف(w[::-1].علوي())
  ارجع "".ضم([y[0] لكل y في r])
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("noon item stone"), "NME", "حالة 2")
تأكد_يساوي(ف("summer data garden cloud"), "RAND", "حالة 3")
تأكد_يساوي(ف("tree noon brown item planet tent dog orange"), "ENNMTTGE", "حالة 4")
تأكد_يساوي(ف("orange data purple orange lazy garden star purple jumps"), "EAEEYNRES", "حالة 5")
