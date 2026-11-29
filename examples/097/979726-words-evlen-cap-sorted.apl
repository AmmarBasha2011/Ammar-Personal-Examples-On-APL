# مثال 979726 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979726-words-evlen-cap-sorted.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("code"), ["Code"], "حالة 2")
تأكد_يساوي(ف("eye level bridge yellow garden"), ["Bridge", "Garden", "Yellow"], "حالة 3")
تأكد_يساوي(ف("summer code item light eye rocket brown"), ["Code", "Item", "Rocket", "Summer"], "حالة 4")
تأكد_يساوي(ف("silver the pencil list bridge ocean night list"), ["Bridge", "List", "List", "Pencil", "Silver"], "حالة 5")
