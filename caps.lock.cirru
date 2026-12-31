
{} (:schema-version |1)
  :modules $ {}
    |Phlox-GL/phlox $ {} (:commit |51b0a995a74e181039f7d4064f06cc77e9432de6)
      :ref-kind :tag
      :reference |0.13.19
      :repository |Phlox-GL/phlox
      :dependencies $ {} (|Triadica/touch-control |0.0.67)
        |calcit-lang/js-ffi |0.2.52
        |mvc-works/pointed-prompt |0.0.55
    |Respo/respo-router.calcit $ {} (:commit |9e2fb5d77f14a53e16d692b252623e1c62793690)
      :ref-kind :tag
      :reference |0.13.2
      :repository |Respo/respo-router.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.24.0)
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo-ui.calcit $ {} (:commit |90beee563e4846496c83730d7b54f24c786c60cd)
      :ref-kind :tag
      :reference |0.21.0
      :repository |Respo/respo-ui.calcit
      :dependencies $ {} (|Respo/respo-router.calcit |0.13.2)
        |Respo/respo.calcit |0.24.0
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo.calcit $ {} (:commit |1c9f628c36e3462f3bff8544e7efe2cd8d8cb690)
      :ref-kind :tag
      :reference |0.24.0
      :repository |Respo/respo.calcit
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.59
    |Triadica/touch-control $ {} (:commit |09af275bb2e578bd1fadbbddb4543b2445af6a9f)
      :ref-kind :tag
      :reference |0.0.67
      :repository |Triadica/touch-control
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.52
    |calcit-lang/js-ffi $ {} (:commit |b51b44bbd8c320181953c46af0f351b81ff14390)
      :ref-kind :tag
      :reference |0.2.59
      :repository |calcit-lang/js-ffi
      :dependencies $ {}
    |calcit-lang/memof $ {} (:commit |0861cb26198b6d5c96f36bc9a8e4c8d028ec1049)
      :ref-kind :tag
      :reference |0.0.72
      :repository |calcit-lang/memof
      :dependencies $ {}
    |mvc-works/pointed-prompt $ {} (:commit |e8a09d8a80ea66ed27f96a0fa7026057b7443d8c)
      :ref-kind :tag
      :reference |0.0.55
      :repository |mvc-works/pointed-prompt
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.52
