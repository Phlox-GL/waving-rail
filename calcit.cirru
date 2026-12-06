
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |phlox/ |touch-control/
      :type-slots $ {}
  :files $ {}
    'app.complex $ %{} 'FileEntry
      :defs $ {}
        'add $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn add (p1 p2)
            let[] (a b) p1 $ let[] (x y) p2 $ [] (+ a x) (+ b y)
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ Tuple Number Number
        'minus $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn minus (p1 p2)
            let[] (a b) p1 $ let[] (x y) p2 $ [] (- a x) (- b y)
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ Tuple Number Number
        'negate $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn negate (p)
            let[] (x y) p $ [] (- 0 x) (- 0 y)
          :examples $ []
          :schema $ quote $ Fn (List Number)
            -> $ Tuple Number Number
        'times $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn times (p1 p2)
            let[] (a b) p1 $ let[] (x y) p2 $ []
              - (* a x) (* b y)
              + (* a y) (* b x)
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ Tuple Number Number
          :tests $ [] $ %{} 'TestEntry (:name |complex-product)
            :code $ quote $ assert= ([] -5 10)
              times ([] 1 2) ([] 3 4)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.complex
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:cdn-url |https://cos-sh.tiye.me/Phlox-GL/waving-rail/) (:title "|Waving Rail") (:icon |http://cdn.tiye.me/logo/quamolit.png) (:storage-key |waving-rail)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.container $ %{} 'FileEntry
      :defs $ {}
        'cal-position $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn cal-position (base-point r v0 v phi idx)
            complex/add base-point $ complex/times ([] r 0)
              []
                ffi-cos $ + phi $ * v0 v idx
                ffi-sin $ + phi $ * v0 v idx
          :examples $ []
          :schema $ quote $ Fn (List Number) Number Number Number Number Number
            -> $ Tuple Number Number
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (store)
            let
                states $ :states store
                state $ :rail store
              container ({})
                container
                  {} $ :position $ [] -300 -300
                  path-graphics-with ({})
                    concat
                      [] $ PathOp :line-style (hslx 200 80 80) 1 $ :alpha state
                      -> (gen-trails state)
                        mapcat $ fn (pair)
                          []
                            PathOp :move-to $ .unwrap $ first pair
                            PathOp :line-to $ .unwrap $ last pair
                  comp-drag-point
                    decode-map-as (>> states :p1) (Map Tag app.schema/WidgetStateField)
                    {}
                      :position $ :p1 state
                      :radius 4
                      :on-change $ fn (p d!)
                        d! $ app.schema/Op :rail-state $ assoc state :p1
                          decode-map-as p $ List Number
                  comp-drag-point
                    decode-map-as (>> states :r1) (Map Tag app.schema/WidgetStateField)
                    {}
                      :position $ complex/add (:p1 state)
                        [] (:r1 state) 0
                      :radius 4
                      :on-change $ fn (p d!)
                        d! $ app.schema/Op :rail-state $ assoc state :r1
                          -
                            .unwrap $ first $ decode-map-as p (List Number)
                            .unwrap $ first $ :p1 state
                  comp-drag-point
                    decode-map-as (>> states :p2) (Map Tag app.schema/WidgetStateField)
                    {}
                      :position $ :p2 state
                      :radius 4
                      :on-change $ fn (p d!)
                        d! $ app.schema/Op :rail-state $ assoc state :p2
                          decode-map-as p $ List Number
                  comp-drag-point
                    decode-map-as (>> states :r2) (Map Tag app.schema/WidgetStateField)
                    {}
                      :position $ complex/add (:p2 state)
                        [] (:r2 state) 0
                      :radius 4
                      :on-change $ fn (p d!)
                        d! $ app.schema/Op :rail-state $ assoc state :r2
                          -
                            .unwrap $ first $ decode-map-as p (List Number)
                            .unwrap $ first $ :p2 state
                comp-slider
                  decode-map-as (>> states :steps) (Map Tag app.schema/WidgetStateField)
                  {}
                    :value $ :steps state
                    :round? true
                    :unit 1
                    :min 2
                    :position $ [] 140 -280
                    :title |Steps
                    :on-change $ fn (v d!)
                      d! $ app.schema/Op :rail-state $ assoc state :steps (decode-map-as v 'Number)
                comp-slider
                  decode-map-as (>> states :v0) (Map Tag app.schema/WidgetStateField)
                  {}
                    :value $ :v0 state
                    :title |v0
                    :unit 0.0001
                    :min 0.0001
                    :max 2
                    :position $ [] -280 -280
                    :on-change $ fn (v d!)
                      d! $ app.schema/Op :rail-state $ assoc state :v0 (decode-map-as v 'Number)
                comp-slider
                  decode-map-as (>> states :v1) (Map Tag app.schema/WidgetStateField)
                  {}
                    :value $ :v1 state
                    :title |v1
                    :unit 0.1
                    :min 1
                    :position $ [] -140 -280
                    :round? true
                    :on-change $ fn (v d!)
                      d! $ app.schema/Op :rail-state $ assoc state :v1 (decode-map-as v 'Number)
                comp-slider
                  decode-map-as (>> states :v2) (Map Tag app.schema/WidgetStateField)
                  {}
                    :value $ :v2 state
                    :title |v2
                    :unit 0.1
                    :min 1
                    :round? true
                    :position $ [] 0 -280
                    :on-change $ fn (v d!)
                      d! $ app.schema/Op :rail-state $ assoc state :v2 (decode-map-as v 'Number)
                comp-slider
                  decode-map-as (>> states :alpha) (Map Tag app.schema/WidgetStateField)
                  {}
                    :value $ :alpha state
                    :title |alpha
                    :unit 0.004
                    :min 0.001
                    :max 1
                    :round? false
                    :position $ [] 280 -280
                    :on-change $ fn (v d!)
                      d! $ app.schema/Op :rail-state $ assoc state :alpha (decode-map-as v 'Number)
                comp-slider
                  decode-map-as (>> states :phi2) (Map Tag app.schema/WidgetStateField)
                  {}
                    :value $ :phi2 state
                    :title |phi
                    :unit 0.005
                    :min 0.001
                    :max 360
                    :round? false
                    :position $ [] 420 -280
                    :on-change $ fn (v d!)
                      d! $ app.schema/Op :rail-state $ assoc state :phi2 (decode-map-as v 'Number)
          :examples $ []
          :schema $ quote $ Fn app.schema/Store (-> phlox.schema/PhloxElement)
        'gen-trails $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn gen-trails (state)
            ->
              range $ :steps state
              map $ fn (idx)
                []
                  cal-position (:p1 state) (:r1 state) (:v0 state) (:v1 state) 0 idx
                  cal-position (:p2 state) (:r2 state) (:v0 state) (:v2 state) (:phi2 state) idx
          :examples $ []
          :schema $ quote $ Fn app.schema/RailState
            -> $ List $ Tuple (Tuple Number Number) (Tuple Number Number)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.container
          :require
            phlox.core :refer $ defcomp >> hslx container path-graphics-with ffi-cos ffi-sin
            phlox.schema :refer $ PathOp
            app.complex :as complex
            phlox.comp.slider :refer $ comp-slider
            phlox.comp.drag-point :refer $ comp-drag-point
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*rail-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *rail-store schema/store
          :examples $ []
          :schema $ quote $ Ref schema/Store
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when
              and dev? $ match op
                (:states _ _) false
                (:rail-state _) false
                _ true
              println |dispatch! op
            reset! *rail-store $ updater @*rail-store op
              decode-map-as (shortid/generate) String
              decode-map-as (js/Date.now) Number
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            if dev? $ calcit.js/load-console-formatter!
            whenFontsReady $ fn () $ render-app!
            add-watch! *rail-store :change $ fn (s p) (render-app!)
            println "|App Started"
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (println "|Code updated.") (clear-phlox-caches!) (remove-watch! *rail-store :change)
                add-watch! *rail-store :change $ fn (store prev) (render-app!)
                render-app!
                hud! |ok~ |Ok
              hud! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render! (comp-container @*rail-store)
              fn (op)
                if (enum? op)
                  dispatch! $ schema/normalize-op op
                  raise |expected-waving-rail-event
              {}
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state) (:open :decode)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require (|shortid :as shortid)
            phlox.core :refer $ render! clear-phlox-caches!
            app.container :refer $ comp-container
            app.schema :as schema
            app.config :refer $ dev?
            app.updater :refer $ updater
            |../assets/fonts.mjs :refer $ whenFontsReady
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'ControlNode $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion ControlNode WidgetValue (Map app.schema/CursorKey ControlNode)
          :examples $ []
          :schema $ quote UnionDef
        'CursorKey $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion CursorKey Tag String Number
          :examples $ []
          :schema $ quote UnionDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op (:add-x) (:tab Tag)
            :states (List app.schema/CursorKey) (Map Tag app.schema/WidgetValue)
            :rail-state app.schema/RailState
            :hydrate-storage app.schema/Store
          :examples $ []
          :schema $ quote EnumDef
        'RailState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct RailState (:v0 Number) (:r1 Number)
            :p1 $ List Number
            :v1 Number
            :r2 Number
            :p2 $ List Number
            :v2 Number
            :phi2 Number
            :steps Number
            :alpha Number
          :examples $ []
          :schema $ quote StructDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store (:tab Tag) (:x Number) (:rail app.schema/RailState)
            :states $ Map Tag app.schema/ControlNode
          :examples $ []
          :schema $ quote StructDef
        'WidgetEventData $ %{} 'CodeEntry
          :doc "|A root rail state or the payload of a Phlox widget state update."
          :code $ quote $ defunion WidgetEventData RailState (Map Tag WidgetValue)
          :examples $ []
          :schema $ quote UnionDef
        'WidgetStateField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion WidgetStateField Bool Number (List CursorKey) (Map CursorKey ControlNode)
          :examples $ []
          :schema $ quote UnionDef
        'WidgetValue $ %{} 'CodeEntry
          :doc "|Pointer state carried by the Phlox drag points and sliders."
          :code $ quote $ defunion WidgetValue Bool Number (List Number)
          :examples $ []
          :schema $ quote UnionDef
        'initial-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def initial-state
            RailState :v0 0.01 :r1 150 :p1 ([] 300 300) :v1 0.2 :r2 200 :p2 ([] 300 300) :v2 0.2 :phi2 0 :steps 100 :alpha 1
          :examples $ []
          :schema $ quote RailState
        'normalize-op $ %{} 'CodeEntry
          :doc "|Adapt the anonymous state event emitted by Phlox widgets."
          :code $ quote $ defn normalize-op (op)
            if
              and (enum? op)
                = (enum-definition op) (Some Op)
              decode-map-as op 'app.schema/Op
              match op
                (:states cursor data)
                  let
                      path $ decode-map-as cursor $ List app.schema/CursorKey
                      payload $ decode-map-as data WidgetEventData
                    match payload
                      (RailState state)
                        if (.empty? path) (Op :rail-state state) (raise |Unexpected-RailState)
                      (Map fields)
                        if (.empty? path)
                          Op :rail-state $ decode-map-as fields RailState
                          Op :states path fields
                _ $ raise |Unknown-operation
          :examples $ []
          :schema $ quote $ Fn Input (-> Op) (:generics Input) (:open :decode)
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :tab :drafts :x 0 :rail initial-state :states $ {}
          :examples $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:add-x)
                let
                    x $ :x store
                  assoc store :x $ if (> x 10) 0 $ + x 1
              (:tab tab) (assoc store :tab tab)
              (:states cursor data)
                assoc store :states $ decode-map-as
                  assoc-in (:states store) (conj cursor :data) data
                  Map Tag app.schema/ControlNode
              (:rail-state state) (assoc store :rail state)
              (:hydrate-storage data) data
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store)
          :tests $ [] $ %{} 'TestEntry (:name |rail-state-cursor)
            :code $ quote $ let
                state $ assoc (assoc app.schema/initial-state :v0 0.02) :steps 120
                next $ updater app.schema/store
                  app.schema/normalize-op $ :: :states ([]) state
                  , |regression 0
                moved $ updater next
                  app.schema/normalize-op $ :: :states ([] :steps)
                    {} $ :dragging? true
                  , |regression 1
                nested $ updater moved
                  app.schema/normalize-op $ :: :states ([] :steps |pointer 2)
                    {} $ :x0 $ [] 4 5
                  , |regression 2
              assert= state $ :rail next
              assert= (app.schema/Op :rail-state state)
                app.schema/normalize-op $ :: :states ([]) (encode-map-as state app.schema/RailState)
              assert= state $ :rail moved
              assert= (Result :ok true)
                get-in (:states moved) ([] :steps :data :dragging?)
              assert= 0 $ :x moved
              assert=
                Result :ok $ [] 4 5
                get-in (:states nested) ([] :steps |pointer 2 :data :x0)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
