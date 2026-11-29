# مثال 981192 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981192-words-manyv-twice-cat.apl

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
      r.أضف(w + w)
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown purple loop"), "purplepurplelooploop", "حالة 2")
تأكد_يساوي(ف("cloud kayak ocean noon level loop"), "cloudcloudkayakkayakoceanoceannoonnoonlevellevellooploop", "حالة 3")
تأكد_يساوي(ف("list noon light brown cloud silver river"), "noonnooncloudcloudsilversilverriverriver", "حالة 4")
تأكد_يساوي(ف("orange fox planet code quick quick noon quick jumps"), "orangeorangeplanetplanetcodecodequickquickquickquicknoonnoonquickquick", "حالة 5")
