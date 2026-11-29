# مثال 981099 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981099-words-manyv-upper-cat.apl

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
تأكد_يساوي(ف("data light"), "DATA", "حالة 2")
تأكد_يساوي(ف("stone cloud orange tent over"), "STONECLOUDORANGEOVER", "حالة 3")
تأكد_يساوي(ف("night moon forest cloud level brown the"), "MOONFORESTCLOUDLEVEL", "حالة 4")
تأكد_يساوي(ف("loop tree radar night planet item"), "LOOPTREERADARPLANETITEM", "حالة 5")
