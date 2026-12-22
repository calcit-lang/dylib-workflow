
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |lib
  :entries $ {} $ :default
    {} (:init-fn 'lib.test/main!) (:mode :native) (:reload-fn 'lib.test/reload!) (:target :native)
      :modules $ []
  :files $ {}
    'lib.core $ %{} 'FileEntry
      :defs $ {} $ 'path-exists?
        %{} 'CodeEntry
          :code $ quote $ defn path-exists? (name)
            let
                value $ &call-dylib-edn (get-dylib-path |/dylibs/libcalcit_std) |path_exists name
              match (try-decode-map-as value Bool)
                (:ok result) result
                _ $ raise "|Native path-exists? expected a Bool"
          :schema $ quote $ Fn String (-> Bool)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns lib.core $ :require
          lib.$meta :refer $ calcit-dirname
          lib.util :refer $ get-dylib-path
    'lib.test $ %{} 'FileEntry
      :defs $ {}
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! () (run-tests)
          :schema $ quote $ Fn (-> Unit) (:features :io)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () &unit
          :schema $ quote $ Fn (-> Unit)
        'run-tests $ %{} 'CodeEntry
          :code $ quote $ defn run-tests () (println "|%%%% test for lib") (println calcit-filename calcit-dirname)
            println (path-exists? |README.md) (path-exists? |build.js)
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns lib.test $ :require
          lib.core :refer $ path-exists?
          lib.$meta :refer $ calcit-dirname calcit-filename
    'lib.util $ %{} 'FileEntry
      :defs $ {}
        'get-dylib-ext $ %{} 'CodeEntry
          :code $ quote $ defmacro get-dylib-ext ()
            match (&get-os) (:macos |.dylib) (:windows |.dll) (_ |.so)
          :schema $ quote $ Macro
            -> $ Expr String
            :capabilities :platform-read
        'get-dylib-path $ %{} 'CodeEntry
          :code $ quote $ defn get-dylib-path (p)
            str (or-current-path calcit-dirname) p $ get-dylib-ext
          :schema $ quote $ Fn String (-> String)
        'or-current-path $ %{} 'CodeEntry
          :code $ quote $ defn or-current-path (p)
            if (blank? p) |. p
          :schema $ quote $ Fn String (-> String)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns lib.util $ :require
          lib.$meta :refer $ calcit-dirname calcit-filename
