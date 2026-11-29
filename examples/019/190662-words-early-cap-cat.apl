# مثال 190662 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter early, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190662-words-early-cap-cat.apl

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
    لو w[0] < "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("dog yellow market"), "Dog", "حالة 2")
تأكد_يساوي(ف("list loop kayak pencil data code"), "ListLoopKayakDataCode", "حالة 3")
تأكد_يساوي(ف("silver tree ocean data kayak banana summer"), "DataKayakBanana", "حالة 4")
تأكد_يساوي(ف("list code dog dog radar code apple loop summer"), "ListCodeDogDogCodeAppleLoop", "حالة 5")
