
{} (:schema-version |1)
  :modules $ {}
    |Phlox-GL/phlox $ {} (:commit |51b0a995a74e181039f7d4064f06cc77e9432de6)
      :ref-kind :tag
      :reference |0.13.19
      :repository |Phlox-GL/phlox
      :dependencies $ {} (|Triadica/touch-control |0.0.67)
        |calcit-lang/js-ffi |0.2.52
        |mvc-works/pointed-prompt |0.0.55
    |Respo/respo-router.calcit $ {} (:commit |4a8189edbe86e8c595abadf892d3c29c05d86e48)
      :ref-kind :tag
      :reference |0.13.5
      :repository |Respo/respo-router.calcit
      :dependencies $ {} (|Respo/respo.calcit |0.25.2)
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo-ui.calcit $ {} (:commit |a497c2dd79546ab00edc4a7f6bda2e8f20509c4a)
      :ref-kind :tag
      :reference |0.24.2
      :repository |Respo/respo-ui.calcit
      :dependencies $ {} (|Respo/respo-router.calcit |0.13.5)
        |Respo/respo.calcit |0.25.2
        |calcit-lang/js-ffi |0.2.59
    |Respo/respo.calcit $ {} (:commit |6d05ef49159124712d258449cbcc00230da686ae)
      :ref-kind :tag
      :reference |0.25.2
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
    |calcit-lang/memof $ {} (:commit |c877fe4ce895296ea81151ed7e9ea294bc22f2fa)
      :ref-kind :tag
      :reference |0.0.74
      :repository |calcit-lang/memof
      :dependencies $ {}
    |mvc-works/pointed-prompt $ {} (:commit |e8a09d8a80ea66ed27f96a0fa7026057b7443d8c)
      :ref-kind :tag
      :reference |0.0.55
      :repository |mvc-works/pointed-prompt
      :dependencies $ {} $ |calcit-lang/js-ffi |0.2.52
