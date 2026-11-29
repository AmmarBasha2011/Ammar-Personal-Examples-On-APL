# مثال 189960 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter long, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189960-words-long-stars-cat.apl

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
    لو طول(w) > 3:
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden banana"), "*garden**banana*", "حالة 2")
تأكد_يساوي(ف("loop purple over night"), "*loop**purple**over**night*", "حالة 3")
تأكد_يساوي(ف("loop star rocket fox moon bridge silver"), "*loop**star**rocket**moon**bridge**silver*", "حالة 4")
تأكد_يساوي(ف("market over river noon moon winter summer pencil"), "*market**over**river**noon**moon**winter**summer**pencil*", "حالة 5")
