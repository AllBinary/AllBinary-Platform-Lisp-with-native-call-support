;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graph

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass V (JObject)
  ())

(defun V.jnew_0 ()
  (let ((this (make-instance 'V)))
    (V.jinit_0 this)
    this))

(defun V.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getId_0) (defgeneric jm_getId_0 (this)))
(defmethod jm_getId_0 ((this V))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))


(JR.classPackage "V" "org.allbinary.graph")

