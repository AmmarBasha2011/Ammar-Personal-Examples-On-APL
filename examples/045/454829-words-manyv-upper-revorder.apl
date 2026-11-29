# مثال 454829 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454829-words-manyv-upper-revorder.apl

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
تأكد_يساوي(ف("night silver river"), ["RIVER", "SILVER"], "حالة 2")
تأكد_يساوي(ف("light garden jumps garden"), ["GARDEN", "GARDEN"], "حالة 3")
تأكد_يساوي(ف("radar item the item quick"), ["QUICK", "ITEM", "ITEM", "RADAR"], "حالة 4")
تأكد_يساوي(ف("tent cloud night window window rocket"), ["ROCKET", "WINDOW", "WINDOW", "CLOUD"], "حالة 5")
