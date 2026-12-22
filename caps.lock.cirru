
{} (:schema-version |1)
  :modules $ {}
    |Phlox-GL/phlox $ {} (:commit |51b0a995a74e181039f7d4064f06cc77e9432de6)
      :ref-kind :tag
      :reference |0.13.19
      :repository |Phlox-GL/phlox
      :dependencies $ {} (|Triadica/touch-control |0.0.67)
        |calcit-lang/js-ffi |0.2.52
        |mvc-works/pointed-prompt |0.0.55
    |Respo/respo-router.calcit $ {} (:commit |ba4cff09e36cdff741d0212773ff2f58c688253a)
      :ref-kind :tag
      :reference |0.12.40
      :repository |Respo/respo-router.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.20.24)
        |calcit-lang/js-ffi |0.2.54
    |Respo/respo-ui.calcit $ {} (:commit |9ea0af5da3f8dea8b966670681721a2157b18c59)
      :ref-kind :tag
      :reference |0.16.26
      :repository |Respo/respo-ui.calcit
      :dependencies $ {} (|Respo/respo-router.calcit |0.12.40)
        |Respo/respo.calcit |0.20.24
        |calcit-lang/js-ffi |0.2.54
    |Respo/respo.calcit $ {} (:commit |7a4ba2a815fae739e18231e95d570211ca31343f)
      :ref-kind :tag
      :reference |0.20.24
      :repository |Respo/respo.calcit
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.54
    |Triadica/touch-control $ {} (:commit |09af275bb2e578bd1fadbbddb4543b2445af6a9f)
      :ref-kind :tag
      :reference |0.0.67
      :repository |Triadica/touch-control
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.52
    |calcit-lang/js-ffi $ {} (:commit |e7c08e55c44b6d9f8f04d56503f4185d35397192)
      :ref-kind :tag
      :reference |0.2.54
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
