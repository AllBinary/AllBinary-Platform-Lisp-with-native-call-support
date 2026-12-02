;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.form.item

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AllBinaryCustomCustomItem (ABCustomItem)
  ((f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)))

    
(defun AllBinaryCustomCustomItem.jnew_3 (_label _backgroundBasicColor _foregroundBasicColor)
  (declare (ignorable _label _backgroundBasicColor _foregroundBasicColor))
  (let ((this (make-instance 'AllBinaryCustomCustomItem)))
    (AllBinaryCustomCustomItem.jinit_3 this _label _backgroundBasicColor _foregroundBasicColor)
    this))

(defun AllBinaryCustomCustomItem.jinit_3 (this _label _backgroundBasicColor _foregroundBasicColor)
  (declare (ignorable this _label _backgroundBasicColor _foregroundBasicColor))
  (let ()
    (block jreturn
        (progn (JR.superInit "ABCustomItem" 3 this _label _backgroundBasicColor _foregroundBasicColor)
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (slot-value this 'f_updateMyFontProcessor)) nil)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this AllBinaryCustomCustomItem) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "AllBinaryCustomCustomItem" "ABCustomItem")
(JR.inheritStatics "AllBinaryCustomCustomItem" "UpdateMyFontInterface")


(JR.classPackage "AllBinaryCustomCustomItem" "org.allbinary.graphics.form.item")

