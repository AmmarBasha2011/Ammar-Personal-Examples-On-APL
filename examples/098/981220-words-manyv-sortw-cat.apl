# مثال 981220 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق حروف الكلمة مرتبة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter manyv, map sortw, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981220-words-manyv-sortw-cat.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("river"), "eirrv", "حالة 2")
تأكد_يساوي(ف("loop quick ocean purple moon forest"), "loopcikquacenoelpprumnooeforst", "حالة 3")
تأكد_يساوي(ف("eye pencil over garden night"), "eeyceilnpeorvadegnr", "حالة 4")
تأكد_يساوي(ف("loop purple apple over forest cloud banana winter"), "loopelppruaelppeorveforstcdlouaaabnneinrtw", "حالة 5")
