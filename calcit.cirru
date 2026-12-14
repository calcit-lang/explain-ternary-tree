
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |memof/ |respo-ui.calcit/ |phlox/ |touch-control/
      :type-slots $ {}
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {} $ 'comp-container
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-container (store)
            ; println |Store store $ :tab store
            let
                n $ :n store
                finger? $ :finger? store
                slider-state $ match (:slider-drag store)
                  (:some drag)
                    assert-type
                      {}
                        :cursor $ [] :c
                        :data $ assert-type
                          {}
                            :v0 $ :v0 drag
                            :x0 $ :x0 drag
                            :dragging? $ :dragging? drag
                          Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
                      Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
                  (:none)
                    assert-type
                      {} $ :cursor $ [] :c
                      Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
                viewport-height $ decode-map-as js/window.innerHeight 'Number
              container
                {} $ :position $ [] 0
                  + 80 $ negate $ * 0.5 viewport-height
                text $ {}
                  :text $ if finger? "|Finger Tree teaching model" "|Ternary Tree teaching model (not current Calcit internals)"
                  :position $ [] -300 -55
                  :style $ {} (:fill |#cccccc) (:font-size 14)
                comp-button $ {} (:text |Fullscreen)
                  :position $ [] 400 10
                  :align-right? false
                  :on-pointertap $ fn (e d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    js-ffi.browser/element-request-fullscreen! $ .unwrap $ js-ffi.browser/document-body
                comp-button $ {} (:text |Start)
                  :position $ [] 480 10
                  :align-right? false
                  :on-pointertap $ fn (e d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    js-ffi.browser/clear-interval! @*inc-task
                    reset! *inc-task $ js-ffi.browser/set-interval!
                      fn ()
                        d! $ phlox.schema/PhloxOp :op :inc None
                        , &unit
                      , 1000
                    , &unit
                comp-slider slider-state $ {} (:unit 0.2) (:min 1) (:max 1000) (:round? true) (:value n)
                  :position $ [] -300 -20
                  :fill $ hslx 200 50 40
                  :color $ hslx 200 0 80
                  :on-change $ fn (value dispatch!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    dispatch! $ phlox.schema/PhloxOp :op :n $ Some value
                    , &unit
                comp-button $ {}
                  :text $ if finger? |Ternary? |Finger?
                  :position $ [] -100 -20
                  :align-right? false
                  :on-pointertap $ fn (e d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    d! $ phlox.schema/PhloxOp :op :toggle-model None
                    , &unit
                if finger? (comp-fingertree-demo n) (comp-ternary-demo n)
          :examples $ []
          :schema $ quote $ Fn app.schema/Store (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            phlox.core :refer $ g hslx hclx rect circle text container graphics create-list >> polyline
            phlox.comp.button :refer $ comp-button
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.slider :refer $ comp-slider
            respo-ui.core :as ui
            memof.alias :refer $ memof-call
            phlox.complex :as complex
            app.task :refer $ *inc-task
            app.comp.ternary-tree :refer $ comp-ternary-demo
            app.comp.fingertree :refer $ comp-fingertree-demo
    'app.comp.fingertree $ %{} 'FileEntry
      :defs $ {}
        'FingerBranch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum FingerBranch (:node2 app.comp.fingertree/FingerNode app.comp.fingertree/FingerNode) (:node3 app.comp.fingertree/FingerNode app.comp.fingertree/FingerNode app.comp.fingertree/FingerNode)
          :examples $ []
          :schema $ quote EnumDef
        'FingerDigit $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum FingerDigit (:d1 app.comp.fingertree/FingerNode) (:d2 app.comp.fingertree/FingerNode app.comp.fingertree/FingerNode) (:d3 app.comp.fingertree/FingerNode app.comp.fingertree/FingerNode app.comp.fingertree/FingerNode) (:d4 app.comp.fingertree/FingerNode app.comp.fingertree/FingerNode app.comp.fingertree/FingerNode app.comp.fingertree/FingerNode)
          :examples $ []
          :schema $ quote EnumDef
        'FingerNode $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion FingerNode Number FingerTree FingerBranch FingerDigit
          :examples $ []
          :schema $ quote UnionDef
        'FingerTree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum FingerTree (:empty) (:single app.comp.fingertree/FingerNode) (:deep app.comp.fingertree/FingerDigit app.comp.fingertree/FingerTree app.comp.fingertree/FingerDigit)
          :examples $ []
          :schema $ quote EnumDef
        'comp-finger-node $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-finger-node (tree base level)
            let
                w-unit 8
                h-unit 32
              match tree
                (FingerTree branch)
                  container ({})
                    match branch
                      (:empty)
                        circle $ {} (:position base) (:radius 8)
                          :line-style $ {} (:width 1)
                            :color $ hclx 30 90 80
                            :alpha 1
                          :fill 0x000001
                      (:single child)
                        let
                            next $ complex/add base $ [] 0 h-unit
                          container ({})
                            polyline $ {} (:style style-line)
                              :points $ [] base next
                            comp-finger-node child next level
                      (:deep left-tree middle-tree right-tree)
                        let
                            size-left $ finger-count left-tree
                            size-right $ finger-count right-tree
                            size-middle $ finger-count middle-tree
                            left $ complex/add base $ []
                              * -1 w-unit $ + (* 0.5 size-left) (* 0.5 size-middle)
                              , h-unit
                            middle $ complex/add base $ [] 0
                              + $ * (+ 1 level) h-unit
                            right $ complex/add base $ []
                              * 1 w-unit $ + (* 0.5 size-right) (* 0.5 size-middle)
                              , h-unit
                          container ({}) (comp-finger-node left-tree left level)
                            comp-finger-node middle-tree middle $ inc level
                            comp-finger-node right-tree right level
                            polyline $ {} (:style style-line)
                              :points $ [] base left
                            polyline $ {} (:style style-line)
                              :points $ [] base middle
                            polyline $ {} (:style style-line)
                              :points $ [] base right
                    circle $ {} (:position base) (:radius 8)
                      :line-style $ {} (:width 1)
                        :color $ hclx 30 90 80
                        :alpha 1
                      :fill $ hclx 30 90 80
                (FingerBranch branch)
                  container ({})
                    match branch
                      (:node2 a b)
                        let
                            left $ complex/add base $ [] (* -1 w-unit) (* 1.5 h-unit)
                            right $ complex/add base $ [] (* 1 w-unit) (* 1.5 h-unit)
                          container ({}) (comp-finger-node a left level) (comp-finger-node b right level)
                            polyline $ {} (:style style-line)
                              :points $ [] base left
                            polyline $ {} (:style style-line)
                              :points $ [] base right
                      (:node3 a b c)
                        let
                            size-left $ finger-count a
                            size-middle $ finger-count b
                            size-right $ finger-count c
                            left $ complex/add base $ []
                              * -0.5 w-unit $ + size-left size-middle
                              * 1.5 h-unit
                            middle $ complex/add base $ [] 0
                              + 8 $ * 1.5 h-unit
                            right $ complex/add base $ []
                              * 0.5 w-unit $ + size-right size-middle
                              * 1.5 h-unit
                          container ({}) (comp-finger-node a left level) (comp-finger-node b middle level) (comp-finger-node c right level)
                            polyline $ {} (:style style-line)
                              :points $ [] base left
                            polyline $ {} (:style style-line)
                              :points $ [] base middle
                            polyline $ {} (:style style-line)
                              :points $ [] base right
                    rect $ {}
                      :position $ complex/add base $ [] -8 -8
                      :size $ [] 16 16
                      :line-style $ {} (:width 2) (:alpha 1)
                        :color $ hclx 40 80 60
                      :fill $ hclx 40 80 60
                (FingerDigit digit)
                  match digit
                    (:d1 a)
                      let
                          next $ complex/add base $ [] 0 (* 1.5 h-unit)
                        container ({}) (comp-finger-node a next level)
                          polyline $ {} (:style style-line)
                            :points $ [] base next
                    (:d2 a b)
                      let
                          s0 $ finger-count a
                          s1 $ finger-count b
                          p0 $ complex/add base $ [] (* -0.5 w-unit s0) (* 1.5 h-unit)
                          p1 $ complex/add base $ [] (* 0.5 w-unit s1) (* 1.5 h-unit)
                        container ({}) (comp-finger-node a p0 level) (comp-finger-node b p1 level)
                          polyline $ {} (:style style-line)
                            :points $ [] base p0
                          polyline $ {} (:style style-line)
                            :points $ [] base p1
                    (:d3 a b c)
                      let
                          s0 $ finger-count a
                          s1 $ finger-count b
                          s2 $ finger-count c
                          p0 $ complex/add base $ [] (* -1 w-unit s0) (* 1.5 h-unit)
                          p1 $ complex/add base $ [] 0
                            + 16 $ * 1.5 h-unit
                          p2 $ complex/add base $ [] (* 1 w-unit s2) (* 1.5 h-unit)
                        container ({}) (comp-finger-node a p0 level) (comp-finger-node b p1 level) (comp-finger-node c p2 level)
                          polyline $ {} (:style style-line)
                            :points $ [] base p0
                          polyline $ {} (:style style-line)
                            :points $ [] base p1
                          polyline $ {} (:style style-line)
                            :points $ [] base p2
                    (:d4 a b c d)
                      let
                          s0 $ finger-count a
                          s1 $ finger-count b
                          s2 $ finger-count c
                          s3 $ finger-count d
                          p0 $ complex/add base $ []
                            * -1 w-unit $ + s1 $ * 0.5 s0
                            * 1.5 h-unit
                          p1 $ complex/add base $ []
                            * -1 w-unit $ * 0.5 s1
                            + 16 $ * 1.5 h-unit
                          p2 $ complex/add base $ []
                            * 1 w-unit $ * 0.5 s2
                            + 16 $ * 1.5 h-unit
                          p3 $ complex/add base $ []
                            * 1 w-unit $ + s2 $ * 0.5 s3
                            * 1.5 h-unit
                        container ({}) (comp-finger-node a p0 level) (comp-finger-node b p1 level) (comp-finger-node c p2 level) (comp-finger-node d p3 level)
                          polyline $ {} (:style style-line)
                            :points $ [] base p0
                          polyline $ {} (:style style-line)
                            :points $ [] base p1
                          polyline $ {} (:style style-line)
                            :points $ [] base p2
                          polyline $ {} (:style style-line)
                            :points $ [] base p3
                (Number value)
                  text $ {}
                    :text $ str value
                    :position $ complex/add base $ [] 0 8
                    :align :center
                    :style $ {} (:fill |red) (:font-size 10) (:font-family |Hind)
          :examples $ []
          :schema $ quote $ Fn FingerNode (List Number) Number (-> phlox.schema/PhloxElement)
        'comp-fingertree-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-fingertree-demo (size)
            let
                tree $ loop
                    acc $ FingerTree :empty
                    n 0
                  if (< n size)
                    recur (finger-append acc n) (inc n)
                    , acc
              comp-finger-node tree ([] -300 20) 0
          :examples $ []
          :schema $ quote $ Fn Number (-> phlox.schema/PhloxElement)
        'digit-append $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn digit-append (digit value)
            match digit
              (:d1 a) (FingerDigit :d2 a value)
              (:d2 a b) (FingerDigit :d3 a b value)
              (:d3 a b c) (FingerDigit :d4 a b c value)
              (:d4 _a _b _c _d) (raise "|already full, cannot append")
          :examples $ []
          :schema $ quote $ Fn FingerDigit FingerNode (-> FingerDigit)
        'finger-append $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn finger-append (tree value)
            match tree
              (:empty) (FingerTree :single value)
              (:single child)
                FingerTree :deep (FingerDigit :d1 child) (FingerTree :empty) (FingerDigit :d1 value)
              (:deep left middle right)
                match right
                  (:d4 a b c d)
                    FingerTree :deep left
                      finger-append middle $ FingerBranch :node3 a b c
                      FingerDigit :d2 d value
                  _ $ FingerTree :deep left middle $ digit-append right value
          :examples $ []
          :schema $ quote $ Fn FingerTree FingerNode (-> FingerTree)
          :tests $ [] $ %{} 'TestEntry (:name |append-preserves-leaves)
            :code $ quote $ do
              assert=
                finger-append
                  finger-append (FingerTree :empty) 0
                  , 1
                FingerTree :deep (FingerDigit :d1 0) (FingerTree :empty) (FingerDigit :d1 1)
              assert=
                -> (FingerTree :empty) (finger-append 0) (finger-append 1) (finger-append 2) (finger-append 3) (finger-append 4) (finger-append 5)
                FingerTree :deep (FingerDigit :d1 0)
                  FingerTree :single $ FingerBranch :node3 1 2 3
                  FingerDigit :d2 4 5
              loop
                  tree $ FingerTree :empty
                  n 0
                assert= (finger-count tree) n
                if (< n 1000)
                  recur (finger-append tree n) (inc n)
                  , &unit
            :tags $ #{} :unit
        'finger-count $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn finger-count (node)
            match node
              (Number _) 1
              (FingerTree tree)
                match tree
                  (:empty) 0
                  (:single child) (finger-count child)
                  (:deep left middle right)
                    + (finger-count left) (finger-count middle) (finger-count right)
              (FingerBranch branch)
                match branch
                  (:node2 a b)
                    + (finger-count a) (finger-count b)
                  (:node3 a b c)
                    + (finger-count a) (finger-count b) (finger-count c)
              (FingerDigit digit)
                match digit
                  (:d1 a) (finger-count a)
                  (:d2 a b)
                    + (finger-count a) (finger-count b)
                  (:d3 a b c)
                    + (finger-count a) (finger-count b) (finger-count c)
                  (:d4 a b c d)
                    + (finger-count a) (finger-count b) (finger-count c) (finger-count d)
          :examples $ []
          :schema $ quote $ Fn FingerNode (-> Number)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.fingertree
          :require
            phlox.core :refer $ g hslx hclx rect circle text container graphics create-list >> polyline
            phlox.comp.button :refer $ comp-button
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.slider :refer $ comp-slider
            respo-ui.core :as ui
            memof.alias :refer $ memof-call
            phlox.complex :as complex
            app.comp.ternary-tree :refer $ style-line
    'app.comp.ternary-tree $ %{} 'FileEntry
      :defs $ {}
        'Tree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Tree (:leaf Number)
            :branch $ List app.comp.ternary-tree/Tree
          :examples $ []
          :schema $ quote EnumDef
        'build-ternary-tree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn build-ternary-tree (size offset)
            cond
                = size 0
                Tree :branch $ []
              (= size 1) (Tree :leaf offset)
              (<= size 3)
                Tree :branch $ map (range size)
                  fn (idx)
                    Tree :leaf $ + offset idx
              true $ let
                  group $ floor $ / size 3
                  extra $ - size $ * group 3
                  left-size $ + group $ if (= extra 2) 1 0
                  middle-size $ + group $ if (= extra 1) 1 0
                  right-size left-size
                Tree :branch $ [] (build-ternary-tree left-size offset)
                  build-ternary-tree middle-size $ + offset left-size
                  build-ternary-tree right-size $ + offset left-size middle-size
          :examples $ []
          :schema $ quote $ Fn Number Number (-> Tree)
        'comp-node $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-node (tree base center? level)
            let
                unit 16
                h-unit 40
              match tree
                (:branch children)
                  match (.len children)
                    1 $ let
                        next $ complex/add base $ [] 0 h-unit
                      container ({})
                        polyline $ {} (:style style-line)
                          :points $ [] ([] 0 0) next
                        comp-node (&list:nth children 0) next false level
                    2 $ let
                        left-size $ count-recursive $ &list:nth children 0
                        right-size $ count-recursive $ &list:nth children 1
                        left $ complex/add base $ [] (* unit -0.5 left-size) h-unit
                        right $ complex/add base $ [] (* unit 0.5 right-size) h-unit
                      container ({})
                        comp-node (&list:nth children 0) left false level
                        comp-node (&list:nth children 1) right false level
                        polyline $ {} (:style style-line)
                          :points $ [] base left
                        polyline $ {} (:style style-line)
                          :points $ [] base right
                    3 $ let
                        left-size $ count-recursive $ &list:nth children 0
                        middle-size $ count-recursive $ &list:nth children 1
                        right-size $ count-recursive $ &list:nth children 2
                        left $ complex/add base $ []
                          * unit -0.5 $ pow (+ left-size middle-size) 0.9
                          , h-unit
                        middle $ complex/add base $ [] 0
                          if
                            and center? $ > middle-size $ pow 3 (- level 1)
                            *
                              * 2 $ pow level 1.2
                              , h-unit
                            + 16 h-unit
                        right $ complex/add base $ []
                          * unit 0.5 $ pow (+ right-size middle-size) 0.9
                          , h-unit
                      container ({})
                        comp-node (&list:nth children 0) left false $ inc level
                        comp-node (&list:nth children 1) middle center? $ inc level
                        comp-node (&list:nth children 2) right false $ inc level
                        polyline $ {} (:style style-line)
                          :points $ [] base left
                        polyline $ {} (:style style-line)
                          :points $ [] base middle
                        polyline $ {} (:style style-line)
                          :points $ [] base right
                    _ $ text $ {}
                      :text $ str-spaced |unknown: children
                      :position base
                      :style $ {} (:fill |red) (:font-size 14) (:font-family |Hind)
                (:leaf value)
                  text $ {}
                    :text $ str value
                    :position $ complex/add base $ [] 0 6
                    :align :center
                    :style $ {} (:font-size 13) (:font-family |Hind)
                      :fill $ hclx 220 90 80
          :examples $ []
          :schema $ quote $ Fn Tree (List Number) Bool Number (-> phlox.schema/PhloxElement)
        'comp-ternary-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-ternary-demo (size)
            let
                tree $ get-vec-tree size
              comp-node tree ([] -200 20) true 0
          :examples $ []
          :schema $ quote $ Fn Number (-> phlox.schema/PhloxElement)
        'count-recursive $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn count-recursive (tree)
            match tree
              (:leaf value) 1
              (:branch children)
                foldl (map children count-recursive) 0 &+
          :examples $ []
          :schema $ quote $ Fn Tree (-> Number)
        'get-vec-tree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-vec-tree (n) (build-ternary-tree n 0)
          :examples $ []
          :schema $ quote $ Fn Number (-> Tree)
          :tests $ [] $ %{} 'TestEntry (:name |preserves-leaf-count)
            :code $ quote $ do
              assert=
                count-recursive $ get-vec-tree 0
                , 0
              assert=
                count-recursive $ get-vec-tree 1
                , 1
              assert=
                count-recursive $ get-vec-tree 2
                , 2
              assert=
                count-recursive $ get-vec-tree 3
                , 3
              assert=
                count-recursive $ get-vec-tree 4
                , 4
              assert=
                count-recursive $ get-vec-tree 10
                , 10
              assert=
                count-recursive $ get-vec-tree 200
                , 200
              assert=
                count-recursive $ get-vec-tree 1000
                , 1000
              assert= (get-vec-tree 4)
                Tree :branch $ [] (Tree :leaf 0)
                  Tree :branch $ [] (Tree :leaf 1) (Tree :leaf 2)
                  Tree :leaf 3
        'style-line $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-line
            {} (:width 2) (:alpha 1)
              :color $ hclx 220 100 60
          :examples $ []
          :schema $ quote $ Map Tag Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.ternary-tree
          :require
            phlox.core :refer $ g hslx hclx rect circle text container graphics create-list >> polyline
            phlox.comp.button :refer $ comp-button
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.slider :refer $ comp-slider
            respo-ui.core :as ui
            memof.alias :refer $ memof-call
            phlox.complex :as complex
            app.task :refer $ *inc-task
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main.css) (:cdn-url |http://cdn.tiye.me/phlox/) (:title |Phlox) (:icon |http://cdn.tiye.me/logo/quamolit.png) (:storage-key |phlox)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store schema/store
          :examples $ []
          :schema $ quote $ Ref schema/Store
        'FontFaceObserverHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait FontFaceObserverHost
            .load $ Fn $ -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PromiseHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait PromiseHost
            .then $ Fn
              Fn app.main/FontFaceObserverHost $ -> Unit
              -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when dev? $ println |dispatch! op
            if
              and
                = op $ schema/Op :inc
                >= (:n @*store) 200
              js-ffi.browser/clear-interval! @*inc-task
              reset! *store $ updater @*store op
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'dispatch-event! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch-event! (event)
            match (schema/decode-op event)
              (:some op) (dispatch! op)
              (:none) (eprintln "|unknown op" event)
            , &unit
          :examples $ []
          :schema $ quote $ Fn phlox.schema/PhloxOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (; js/console.log PIXI)
            if dev? $ calcit.js/load-console-formatter!
            let
                observer $ js-cast (calcit.js/new FontFaceObserver/default "|Josefin Sans") 'app.main/FontFaceObserverHost
                font-load $ js-cast (.!load observer) 'app.main/PromiseHost
              .!then font-load $ fn (_observer) (render-app!)
            add-watch! *store :change $ fn (store prev) (render-app!)
            render-control!
            start-control-loop! 8 on-control-event
            println "|App Started"
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            let
                hud $ js-cast hud! $ Fn String String (-> Unit)
                err-val $ js-value:from build-errors
              if (js-value:nullish? err-val)
                do (println "|Code updated.") (clear-phlox-caches!) (remove-watch! *store :change)
                  add-watch! *store :change $ fn (store prev) (render-app!)
                  render-app!
                  replace-control-loop! 8 on-control-event
                  hud |ok~ |Ok
                hud |error $ .unwrap-or (js-value:as-string err-val) "|Build error"
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render! (comp-container @*store) dispatch-event! $ {}
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require (|pixi.js :as PIXI)
            phlox.core :refer $ render! clear-phlox-caches! on-control-event
            app.comp.container :refer $ comp-container
            app.schema :as schema
            app.config :refer $ dev?
            |nanoid :refer $ nanoid
            app.updater :refer $ updater
            |fontfaceobserver-es :as FontFaceObserver
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
            app.task :refer $ *inc-task
            touch-control.core :refer $ render-control! start-control-loop! replace-control-loop!
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op (:n Number) (:inc) (:toggle-model) (:slider-drag app.schema/SliderDrag)
          :examples $ []
          :schema $ quote EnumDef
        'SliderDrag $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct SliderDrag (:v0 Number) (:x0 Number) (:dragging? Bool)
          :examples $ []
          :schema $ quote StructDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store (:n Number) (:finger? Bool)
            :slider-drag $ Option app.schema/SliderDrag
          :examples $ []
          :schema $ quote StructDef
        'decode-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-op (op)
            match op
              (:op tag payload)
                cond
                    = tag :inc
                    Some $ Op :inc
                  (= tag :toggle-model)
                    Some $ Op :toggle-model
                  (= tag :n)
                    match payload
                      (:some v)
                        Some $ Op :n $ decode-map-as v 'Number
                      (:none) None
                  true None
              (:states cursor data)
                if
                  &= cursor $ [] :c
                  match data
                    (:some v)
                      Some $ Op :slider-drag $ decode-map-as v SliderDrag
                    (:none) None
                  , None
          :examples $ []
          :schema $ quote $ Fn phlox.schema/PhloxOp
            -> $ Option Op
            :open :decode
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store (Store :n 1 :finger? false :slider-drag None)
          :examples $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.task $ %{} 'FileEntry
      :defs $ {} $ '*inc-task
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *inc-task 0
          :examples $ []
          :schema $ quote $ Ref Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.task
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op)
            match op
              (:n n) (assoc store :n n)
              (:inc)
                assoc store :n $ inc $ :n store
              (:toggle-model)
                assoc store :finger? $ not $ :finger? store
              (:slider-drag drag)
                assoc store :slider-drag $ Some drag
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op (-> app.schema/Store)
          :tests $ [] $ %{} 'TestEntry (:name |enum-count-and-cursor)
            :code $ quote $ let
                incremented $ updater app.schema/store $ app.schema/Op :inc
                selected $ updater incremented $ app.schema/Op :n 10
                toggled $ updater selected $ app.schema/Op :toggle-model
                drag $ app.schema/SliderDrag :v0 10 :x0 32 :dragging? true
                drag-data $ assert-type
                  {}
                    :v0 $ :v0 drag
                    :x0 $ :x0 drag
                    :dragging? $ :dragging? drag
                  Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
                updated $ updater toggled $ .unwrap
                  app.schema/decode-op $ phlox.schema/PhloxOp :states ([] :c) (Some drag-data)
              assert= 2 $ :n incremented
              assert= 10 $ :n updated
              assert= true $ :finger? updated
              assert= (Some drag) (:slider-drag updated)
              assert= None $ app.schema/decode-op $ phlox.schema/PhloxOp :states ([] :other) None
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
