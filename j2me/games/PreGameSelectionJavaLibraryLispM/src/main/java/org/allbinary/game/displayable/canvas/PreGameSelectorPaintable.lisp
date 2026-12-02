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

(defclass PreGameSelectorPaintable (InitUpdatePaintable)
  ((f_title :initform nil)
   (f_canvasDrawLineString :initform nil)
   (f_preGameScrollSelectionForm :initform nil)))

    
(defun PreGameSelectorPaintable.jnew_2 (_title _preGameScrollSelectionForm)
  (declare (ignorable _title _preGameScrollSelectionForm))
  (let ((this (make-instance 'PreGameSelectorPaintable)))
    (PreGameSelectorPaintable.jinit_2 this _title _preGameScrollSelectionForm)
    this))

(defun PreGameSelectorPaintable.jinit_2 (this _title _preGameScrollSelectionForm)
  (declare (ignorable this _title _preGameScrollSelectionForm))
  (JR.superInit "InitUpdatePaintable" 0 this)
    
    
    
  (let (_displayInfo)
  (declare (ignorable _displayInfo))
    (block jreturn
        (setf (slot-value this 'f_title) _title)
        (setf _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf (slot-value this 'f_canvasDrawLineString) (CanvasDrawLineString.jnew_2 (jm_getLastHalfWidth_0 _displayInfo) 0))
        (setf (slot-value this 'f_preGameScrollSelectionForm) _preGameScrollSelectionForm)))
  this)

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this PreGameSelectorPaintable))
  (declare (ignorable this))
  (let (_displayInfo)
  (declare (ignorable _displayInfo))
    (block jreturn
        (setf _displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf (slot-value this 'f_canvasDrawLineString) (CanvasDrawLineString.jnew_2 (jm_getLastHalfWidth_0 _displayInfo) 0)))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this PreGameSelectorPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_setColor_1 _graphics (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))
        (jm_paint_3 (slot-value this 'f_canvasDrawLineString) _graphics (slot-value this 'f_title) 0)
        (jm_paint_1 (jm_getPreGameSelectionForm_0 this) _graphics))))

    
(unless (fboundp 'jm_getPreGameSelectionForm_0) (defgeneric jm_getPreGameSelectionForm_0 (this)))
(defmethod jm_getPreGameSelectionForm_0 ((this PreGameSelectorPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_preGameScrollSelectionForm)))))
(JR.inheritStatics "PreGameSelectorPaintable" "InitUpdatePaintable")


(JR.classPackage "PreGameSelectorPaintable" "org.allbinary.game.displayable.canvas")

