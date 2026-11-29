# مثال 981257 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981257-words-manyv-revup-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps"), [], "حالة 2")
تأكد_يساوي(ف("tree fox apple brown rocket eye"), ["TEKCOR", "EYE", "ELPPA", "EERT"], "حالة 3")
تأكد_يساوي(ف("night bridge winter pencil brown star eye summer"), ["RETNIW", "REMMUS", "LICNEP", "EYE", "EGDIRB"], "حالة 4")
تأكد_يساوي(ف("loop quick tent window item purple orange night lazy"), ["WODNIW", "POOL", "METI", "KCIUQ", "ELPRUP", "EGNARO"], "حالة 5")
