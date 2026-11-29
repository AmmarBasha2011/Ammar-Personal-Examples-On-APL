# مثال 454414 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454414-words-nothe-twice-cat.apl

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
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("silver data orange"), "silversilverdatadataorangeorange", "حالة 2")
تأكد_يساوي(ف("apple ocean code rocket code"), "appleappleoceanoceancodecoderocketrocketcodecode", "حالة 3")
تأكد_يساوي(ف("the kayak summer the planet purple"), "kayakkayaksummersummerplanetplanetpurplepurple", "حالة 4")
تأكد_يساوي(ف("brown window radar cloud night banana"), "brownbrownwindowwindowradarradarcloudcloudnightnightbananabanana", "حالة 5")
