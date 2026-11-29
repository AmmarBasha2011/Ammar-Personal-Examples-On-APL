# مثال 454823 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454823-words-manyv-upper-cat.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w.علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("star bridge yellow"), "BRIDGEYELLOW", "حالة 2")
تأكد_يساوي(ف("kayak kayak jumps yellow"), "KAYAKKAYAKYELLOW", "حالة 3")
تأكد_يساوي(ف("brown brown stone light eye"), "STONEEYE", "حالة 4")
تأكد_يساوي(ف("purple kayak tent level lazy kayak bridge jumps"), "PURPLEKAYAKLEVELKAYAKBRIDGE", "حالة 5")
