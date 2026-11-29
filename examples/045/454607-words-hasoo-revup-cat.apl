# مثال 454607 — جملة: ناخد الكلمات اللي فيها حرفين متتاليين متشابهين، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasoo, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454607-words-hasoo-revup-cat.apl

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
    لو any([w[i] == w[i + 1] لكل i في range(طول(w) - 1)]):
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent silver tent"), "", "حالة 2")
تأكد_يساوي(ف("pencil night cloud garden banana tree"), "EERT", "حالة 3")
تأكد_يساوي(ف("list noon light the moon river"), "NOONNOOM", "حالة 4")
تأكد_يساوي(ف("radar garden kayak cloud forest stone orange summer banana"), "REMMUS", "حالة 5")
