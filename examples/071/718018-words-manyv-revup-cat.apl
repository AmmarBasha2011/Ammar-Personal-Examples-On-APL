# مثال 718018 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718018-words-manyv-revup-cat.apl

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
      r.أضف(w[::-1].علوي())
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar rocket"), "RADARTEKCOR", "حالة 2")
تأكد_يساوي(ف("data dog bridge silver ocean river"), "ATADEGDIRBREVLISNAECOREVIR", "حالة 3")
تأكد_يساوي(ف("loop tree brown river noon ocean orange"), "POOLEERTREVIRNOONNAECOEGNARO", "حالة 4")
تأكد_يساوي(ف("stone purple code summer light light"), "ENOTSELPRUPEDOCREMMUS", "حالة 5")
