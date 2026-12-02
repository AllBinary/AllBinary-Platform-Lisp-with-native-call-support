;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AllBinaryCustomScreen (AllBinaryCustomDisplayable)
  ())

(defun AllBinaryCustomScreen.jnew_0 ()
  (let ((this (make-instance 'AllBinaryCustomScreen)))
    (AllBinaryCustomScreen.jinit_0 this)
    this))

(defun AllBinaryCustomScreen.jinit_0 (this)
  (JR.superInit "AllBinaryCustomDisplayable" 0 this)
  this)
(JR.inheritStatics "AllBinaryCustomScreen" "AllBinaryCustomDisplayable")


(JR.classPackage "AllBinaryCustomScreen" "org.allbinary.graphics.form")

