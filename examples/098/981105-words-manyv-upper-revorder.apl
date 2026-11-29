# مثال 981105 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981105-words-manyv-upper-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("river tent the"), ["RIVER"], "حالة 2")
تأكد_يساوي(ف("yellow tree orange light"), ["ORANGE", "TREE", "YELLOW"], "حالة 3")
تأكد_يساوي(ف("over over eye loop code river"), ["RIVER", "CODE", "LOOP", "EYE", "OVER", "OVER"], "حالة 4")
تأكد_يساوي(ف("market orange window noon quick noon data night"), ["DATA", "NOON", "QUICK", "NOON", "WINDOW", "ORANGE", "MARKET"], "حالة 5")
