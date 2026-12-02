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

(defclass ScrollSelectionFormHorizontalPaintable (ItemIndexPaintable)
  ((f_scrollSelectionForm :initform nil)))

    
(defun ScrollSelectionFormHorizontalPaintable.jnew_1 (_scrollSelectionForm)
  (declare (ignorable _scrollSelectionForm))
  (let ((this (make-instance 'ScrollSelectionFormHorizontalPaintable)))
    (ScrollSelectionFormHorizontalPaintable.jinit_1 this _scrollSelectionForm)
    this))

(defun ScrollSelectionFormHorizontalPaintable.jinit_1 (this _scrollSelectionForm)
  (declare (ignorable this _scrollSelectionForm))
  (JR.superInit "ItemIndexPaintable" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_scrollSelectionForm) _scrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_paint_5) (defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paint_5 ((this ScrollSelectionFormHorizontalPaintable) _graphics _index _item _dx _dy)
  (declare (ignorable this _graphics _index _item _dx _dy))
  (let ()
    (block jreturn
        (return-from jreturn (jm_paintItemHorizontal_5 (slot-value this 'f_scrollSelectionForm) _graphics _index _item _dx _dy)))))
(JR.inheritStatics "ScrollSelectionFormHorizontalPaintable" "ItemIndexPaintable")


(JR.classPackage "ScrollSelectionFormHorizontalPaintable" "org.allbinary.graphics.form")

