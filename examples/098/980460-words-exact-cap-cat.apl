# مثال 980460 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter exact, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980460-words-exact-cap-cat.apl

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
    لو طول(w) == 5:
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet cloud"), "Cloud", "حالة 2")
تأكد_يساوي(ف("the fox rocket window data noon"), "", "حالة 3")
تأكد_يساوي(ف("cloud window forest ocean data river fox cloud"), "CloudOceanRiverCloud", "حالة 4")
تأكد_يساوي(ف("planet lazy quick pencil summer list code noon night"), "QuickNight", "حالة 5")
