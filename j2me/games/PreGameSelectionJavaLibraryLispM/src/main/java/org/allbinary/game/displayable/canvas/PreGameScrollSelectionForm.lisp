;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.displayable.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PreGameScrollSelectionForm (ScrollCurrentSelectionForm)
  ())

    
(defun PreGameScrollSelectionForm.jnew_5 (_title _items _formPaintableFactory _backgroundBasicColor _foregroundBasicColor)
  (declare (ignorable _title _items _formPaintableFactory _backgroundBasicColor _foregroundBasicColor))
  (let ((this (make-instance 'PreGameScrollSelectionForm)))
    (PreGameScrollSelectionForm.jinit_5 this _title _items _formPaintableFactory _backgroundBasicColor _foregroundBasicColor)
    this))

(defun PreGameScrollSelectionForm.jinit_5 (this _title _items _formPaintableFactory _backgroundBasicColor _foregroundBasicColor)
  (declare (ignorable this _title _items _formPaintableFactory _backgroundBasicColor _foregroundBasicColor))
  (let ()
    (block jreturn
        (progn (JR.superInit "ScrollCurrentSelectionForm" 8 this _title _items _formPaintableFactory 0 3 nil _backgroundBasicColor _foregroundBasicColor) nil)))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this PreGameScrollSelectionForm) _rectangle)
  (declare (ignorable this _rectangle))
  (let ()
    (block jreturn
        (jm_init_2 this _rectangle (slot-value (FormTypeFactory.jm_getInstance_0) 'f_TEMP_HORIZONTAL_FORM)))))
(JR.inheritStatics "PreGameScrollSelectionForm" "ScrollCurrentSelectionForm")


(JR.classPackage "PreGameScrollSelectionForm" "org.allbinary.game.displayable.canvas")

