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
;;;; package org.allbinary.graphics.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass MultipleScrollSelectionFormHorizontalPaintable (ItemIndexPaintable)
  ((f_multipleScrollSelectionForm :initform nil)))

    
(defun MultipleScrollSelectionFormHorizontalPaintable.jnew_1 (_multipleScrollSelectionForm)
  (declare (ignorable _multipleScrollSelectionForm))
  (let ((this (make-instance 'MultipleScrollSelectionFormHorizontalPaintable)))
    (MultipleScrollSelectionFormHorizontalPaintable.jinit_1 this _multipleScrollSelectionForm)
    this))

(defun MultipleScrollSelectionFormHorizontalPaintable.jinit_1 (this _multipleScrollSelectionForm)
  (declare (ignorable this _multipleScrollSelectionForm))
  (JR.superInit "ItemIndexPaintable" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_multipleScrollSelectionForm) _multipleScrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_paint_5) (defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paint_5 ((this MultipleScrollSelectionFormHorizontalPaintable) _graphics _index _item _dx _dy)
  (declare (ignorable this _graphics _index _item _dx _dy))
  (let ()
    (block jreturn
        (return-from jreturn (jm_paintHorizontal_5 (slot-value this 'f_multipleScrollSelectionForm) _graphics _index _item _dx _dy)))))
(JR.inheritStatics "MultipleScrollSelectionFormHorizontalPaintable" "ItemIndexPaintable")


(JR.classPackage "MultipleScrollSelectionFormHorizontalPaintable" "org.allbinary.graphics.form")

