# مثال 981214 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بدون أول حرف، ونطلع آخر عنصر (نسخة بقيم مختلفة)
# words filter manyv, map tail, reduce last
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981214-words-manyv-tail-last.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[طول(r) - 1]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("bridge cloud fox"), "loud", "حالة 2")
تأكد_يساوي(ف("market night summer moon river"), "iver", "حالة 3")
تأكد_يساوي(ف("stone cloud the stone tree noon"), "oon", "حالة 4")
تأكد_يساوي(ف("light kayak star pencil forest kayak planet stone brown"), "tone", "حالة 5")
