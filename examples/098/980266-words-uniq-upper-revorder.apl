# مثال 980266 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980266-words-uniq-upper-revorder.apl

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
      r.أضف(w.علوي())
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar window"), [], "حالة 2")
تأكد_يساوي(ف("noon river lazy radar pencil"), ["PENCIL", "LAZY"], "حالة 3")
تأكد_يساوي(ف("garden data eye apple moon"), ["GARDEN"], "حالة 4")
تأكد_يساوي(ف("fox orange kayak night banana orange"), ["ORANGE", "NIGHT", "ORANGE", "FOX"], "حالة 5")
