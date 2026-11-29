# مثال 980615 — جملة: ناخد الكلمات غير the، نطبّق عكس الكلمة، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map rev, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980615-words-nothe-rev-cat.apl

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
    لو w != "the":
      r.أضف(w[::-1])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level"), "level", "حالة 2")
تأكد_يساوي(ف("kayak the dog tree"), "kayakgodeert", "حالة 3")
تأكد_يساوي(ف("brown forest forest window lazy dog"), "nworbtseroftserofwodniwyzalgod", "حالة 4")
تأكد_يساوي(ف("data river pencil the list yellow noon"), "atadrevirlicneptsilwolleynoon", "حالة 5")
