# مثال 980280 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980280-words-uniq-cap-revorder.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge dog ocean"), ["Ocean", "Dog", "Bridge"], "حالة 2")
تأكد_يساوي(ف("list ocean silver forest market tree"), ["Market", "Forest", "Silver", "Ocean", "List"], "حالة 3")
تأكد_يساوي(ف("kayak purple lazy kayak pencil market"), ["Market", "Pencil", "Lazy"], "حالة 4")
تأكد_يساوي(ف("orange fox cloud river window light"), ["Light", "Cloud", "Fox", "Orange"], "حالة 5")
