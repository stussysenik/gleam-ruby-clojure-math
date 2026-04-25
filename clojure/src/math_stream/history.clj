(ns math-stream.history
  (:require [clojure.string :as str]))

(defn normalize-prompt [prompt]
  (-> prompt
      str/trim
      str/lower-case))

(defn transcript-record [prompt]
  {:xt/id (str "math-prompt/" (Math/abs (hash prompt)))
   :prompt/raw prompt
   :prompt/normalized (normalize-prompt prompt)
   :transcript/status :draft
   :transcript/source :rails-stream})

(defn -main [& args]
  (let [prompt (or (first args) "Explain Laplace transform intuition.")]
    (prn (transcript-record prompt))))
