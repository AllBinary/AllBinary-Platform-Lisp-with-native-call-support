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

(defclass ScrollSelectionFormTempHorizontalPaintable (ItemIndexPaintable)
  ((f_scrollSelectionForm :initform nil)))

    
(defun ScrollSelectionFormTempHorizontalPaintable.jnew_1 (_scrollSelectionForm)
  (declare (ignorable _scrollSelectionForm))
  (let ((this (make-instance 'ScrollSelectionFormTempHorizontalPaintable)))
    (ScrollSelectionFormTempHorizontalPaintable.jinit_1 this _scrollSelectionForm)
    this))

(defun ScrollSelectionFormTempHorizontalPaintable.jinit_1 (this _scrollSelectionForm)
  (declare (ignorable this _scrollSelectionForm))
  (JR.superInit "ItemIndexPaintable" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_scrollSelectionForm) _scrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_paint_5) (defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paint_5 ((this ScrollSelectionFormTempHorizontalPaintable) _graphics _index _item _dx _dy)
  (declare (ignorable this _graphics _index _item _dx _dy))
  (let ()
    (block jreturn
        (return-from jreturn (jm_paintItemTempHorizontal_5 (slot-value this 'f_scrollSelectionForm) _graphics _index _item _dx _dy)))))
(JR.inheritStatics "ScrollSelectionFormTempHorizontalPaintable" "ItemIndexPaintable")


(JR.classPackage "ScrollSelectionFormTempHorizontalPaintable" "org.allbinary.graphics.form")

