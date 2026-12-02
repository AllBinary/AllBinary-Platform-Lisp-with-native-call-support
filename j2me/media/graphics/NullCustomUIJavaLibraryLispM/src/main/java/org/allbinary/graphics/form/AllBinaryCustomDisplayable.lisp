;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AllBinaryCustomDisplayable (JObject)
  ())

(defun AllBinaryCustomDisplayable.jnew_0 ()
  (let ((this (make-instance 'AllBinaryCustomDisplayable)))
    (AllBinaryCustomDisplayable.jinit_0 this)
    this))

(defun AllBinaryCustomDisplayable.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setTitle_1) (defgeneric jm_setTitle_1 (this p1)))
(defmethod jm_setTitle_1 ((this AllBinaryCustomDisplayable) _title)
  (declare (ignorable this _title))
  (let ()
    (block jreturn nil)))


(JR.classPackage "AllBinaryCustomDisplayable" "org.allbinary.graphics.form")

