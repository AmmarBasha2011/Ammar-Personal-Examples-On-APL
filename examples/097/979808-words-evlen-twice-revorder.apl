# مثال 979808 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979808-words-evlen-twice-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w + w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown"), [], "حالة 2")
تأكد_يساوي(ف("moon kayak ocean orange eye"), ["orangeorange", "moonmoon"], "حالة 3")
تأكد_يساوي(ف("market over ocean kayak jumps yellow radar over"), ["overover", "yellowyellow", "overover", "marketmarket"], "حالة 4")
تأكد_يساوي(ف("yellow tent the list market dog"), ["marketmarket", "listlist", "tenttent", "yellowyellow"], "حالة 5")
