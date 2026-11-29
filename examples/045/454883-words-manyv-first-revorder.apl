# مثال 454883 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454883-words-manyv-first-revorder.apl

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
      r.أضف(w[0])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code cloud stone"), ["s", "c", "c"], "حالة 2")
تأكد_يساوي(ف("winter the tent yellow code"), ["c", "y", "w"], "حالة 3")
تأكد_يساوي(ف("rocket brown ocean dog jumps quick summer orange"), ["o", "s", "q", "o", "r"], "حالة 4")
تأكد_يساوي(ف("banana tree banana winter code brown list tent apple"), ["a", "c", "w", "b", "t", "b"], "حالة 5")
