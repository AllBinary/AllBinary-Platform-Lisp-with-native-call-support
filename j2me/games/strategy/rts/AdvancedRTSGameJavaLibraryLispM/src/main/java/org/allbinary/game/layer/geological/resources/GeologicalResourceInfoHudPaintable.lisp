;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.geological.resources

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeologicalResourceInfoHudPaintable (WaypointInfoHudPaintable)
  ((f_keyvalueDrawString :initform nil)
   (f_fontHeight :initform 0)))

(defvar GeologicalResourceInfoHudPaintable.jcell_RESOURCES :jnone)
(defun GeologicalResourceInfoHudPaintable.jstatic_RESOURCES ()
  (when (eq GeologicalResourceInfoHudPaintable.jcell_RESOURCES :jnone) (setf GeologicalResourceInfoHudPaintable.jcell_RESOURCES "Resources: "))
  GeologicalResourceInfoHudPaintable.jcell_RESOURCES)
(defun (setf GeologicalResourceInfoHudPaintable.jstatic_RESOURCES) (value) (setf GeologicalResourceInfoHudPaintable.jcell_RESOURCES value))

    
(defun GeologicalResourceInfoHudPaintable.jnew_0 ()
  (let ((this (make-instance 'GeologicalResourceInfoHudPaintable)))
    (GeologicalResourceInfoHudPaintable.jinit_0 this)
    this))

(defun GeologicalResourceInfoHudPaintable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "WaypointInfoHudPaintable" 0 this)
    
    (setf (slot-value this 'f_fontHeight) 0)
  (let ()
    (block jreturn
        (setf (slot-value this 'f_keyvalueDrawString) (KeyValueDrawCharArray.jnew_2 (GeologicalResourceInfoHudPaintable.jstatic_RESOURCES) (slot-value this 'f_textX)))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this GeologicalResourceInfoHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
        (call-next-method this _graphics)
        (setf _font (jm_getFont_0 _graphics))
        (setf (slot-value this 'f_fontHeight) (JR.i32 (* 2 (jm_getHeight_0 _font)))))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (defgeneric jm_updateSelectionInfo_0 (this)))
(defmethod jm_updateSelectionInfo_0 ((this GeologicalResourceInfoHudPaintable))
  (declare (ignorable this))
  (let (_rtsLayer _list _total _geographicMapCellPosition _index)
  (declare (ignorable _rtsLayer _list _total _geographicMapCellPosition _index))
    (block jreturn
        (call-next-method this)
        (setf _rtsLayer (slot-value this 'f_rtsLayerP))
        (setf _list (jm_getOccupyingGeographicMapCellPositionList_0 (slot-value _rtsLayer 'f_geographicMapCellPositionAreaBase)))
        (setf _total 0)
        (progn
            (setf _index (jm_size_0 _list))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _geographicMapCellPosition (jm_get_1 _list _index))
            (setf _total (JR.i32 (+ _total (jm_getTotal_0 (jm_getGeologicalResource_0 _geographicMapCellPosition)))))))))
        (jm_update_2 (slot-value this 'f_keyvalueDrawString) (jm_getCharArray_1 (jm_getPrimitiveLongUtil_0 this) _total) (jm_getCurrentTotalDigits_0 (jm_getPrimitiveLongUtil_0 this))))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this GeologicalResourceInfoHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (call-next-method this _graphics)
        (jm_paint_2 (slot-value this 'f_keyvalueDrawString) _graphics (JR.i32 (+ (slot-value this 'f_y) (slot-value this 'f_fontHeight)))))))
(JR.inheritStatics "GeologicalResourceInfoHudPaintable" "WaypointInfoHudPaintable")


(JR.classPackage "GeologicalResourceInfoHudPaintable" "org.allbinary.game.layer.geological.resources")

