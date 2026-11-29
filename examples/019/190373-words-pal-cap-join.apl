# مثال 190373 — جملة: ناخد الكلمات المتماثلة، نطبّق الحرف الأول كبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter pal, map cap, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190373-words-pal-cap-join.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star banana tree"), "", "حالة 2")
تأكد_يساوي(ف("silver purple jumps star garden"), "", "حالة 3")
تأكد_يساوي(ف("noon summer radar silver dog"), "Noon Radar", "حالة 4")
تأكد_يساوي(ف("pencil forest orange pencil pencil kayak level"), "Kayak Level", "حالة 5")
