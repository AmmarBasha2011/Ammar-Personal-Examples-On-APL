# مثال 717139 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بدون أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map tail, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717139-words-uniq-tail-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar noon"), [], "حالة 2")
تأكد_يساوي(ف("eye dog purple pencil cloud tent"), ["loud", "encil", "og"], "حالة 3")
تأكد_يساوي(ف("light banana summer purple kayak star winter night"), ["ight", "inter", "tar", "ight"], "حالة 4")
تأكد_يساوي(ف("window river loop item list ocean apple"), ["cean", "ist", "tem"], "حالة 5")
