# مثال 191849 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191849-words-manyv-upper-revorder.apl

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
تأكد_يساوي(ف("cloud"), ["CLOUD"], "حالة 2")
تأكد_يساوي(ف("the list garden noon"), ["NOON", "GARDEN"], "حالة 3")
تأكد_يساوي(ف("garden loop garden code pencil night brown"), ["PENCIL", "CODE", "GARDEN", "LOOP", "GARDEN"], "حالة 4")
تأكد_يساوي(ف("yellow quick eye river quick orange river planet fox"), ["PLANET", "RIVER", "ORANGE", "QUICK", "RIVER", "EYE", "QUICK", "YELLOW"], "حالة 5")
