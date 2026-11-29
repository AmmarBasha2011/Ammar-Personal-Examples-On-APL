# مثال 191010 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191010-words-uniq-upper-join.apl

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
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest moon list"), "FOREST LIST", "حالة 2")
تأكد_يساوي(ف("ocean cloud night data summer data"), "OCEAN CLOUD NIGHT", "حالة 3")
تأكد_يساوي(ف("planet fox ocean radar code"), "PLANET FOX OCEAN CODE", "حالة 4")
تأكد_يساوي(ف("jumps list yellow garden orange loop brown the"), "JUMPS LIST GARDEN ORANGE BROWN THE", "حالة 5")
