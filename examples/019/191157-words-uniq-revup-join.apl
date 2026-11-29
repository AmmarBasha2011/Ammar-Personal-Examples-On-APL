# مثال 191157 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter uniq, map revup, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191157-words-uniq-revup-join.apl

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
      r.أضف(w[::-1].علوي())
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden"), "NEDRAG", "حالة 2")
تأكد_يساوي(ف("code item banana lazy brown"), "EDOC METI YZAL NWORB", "حالة 3")
تأكد_يساوي(ف("night forest rocket dog purple jumps"), "THGIN TSEROF TEKCOR GOD SPMUJ", "حالة 4")
تأكد_يساوي(ف("loop orange summer level moon level"), "EGNARO", "حالة 5")
