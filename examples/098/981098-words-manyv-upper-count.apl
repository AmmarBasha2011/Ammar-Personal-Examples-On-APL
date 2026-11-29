# مثال 981098 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع العدد (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981098-words-manyv-upper-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("data item"), 2, "حالة 2")
تأكد_يساوي(ف("garden moon light eye window"), 4, "حالة 3")
تأكد_يساوي(ف("ocean yellow garden winter planet fox star rocket"), 6, "حالة 4")
تأكد_يساوي(ف("banana code banana lazy window summer pencil"), 6, "حالة 5")
