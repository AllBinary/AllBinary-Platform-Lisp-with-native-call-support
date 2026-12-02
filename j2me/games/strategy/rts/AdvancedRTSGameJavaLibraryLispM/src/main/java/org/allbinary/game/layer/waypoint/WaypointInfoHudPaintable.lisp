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
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WaypointInfoHudPaintable (SelectionHudPaintable)
  ((f_keyvalueDrawString :initform nil)
   (f_rtsLayerP :initform nil)
   (f_textLine2Y :initform 0)))

    
(defun WaypointInfoHudPaintable.jnew_0 ()
  (let ((this (make-instance 'WaypointInfoHudPaintable)))
    (WaypointInfoHudPaintable.jinit_0 this)
    this))

(defun WaypointInfoHudPaintable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "SelectionHudPaintable" 0 this)
    
    (setf (slot-value this 'f_rtsLayerP) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_keyvalueDrawString) (KeyValueDrawString.jnew_2 "Owner: " (slot-value this 'f_textX)))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this WaypointInfoHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
        (call-next-method this _graphics)
        (setf _font (jm_getFont_0 _graphics))
        (setf (slot-value this 'f_textLine2Y) (JR.i32 (+ (slot-value this 'f_y) (jm_getHeight_0 _font)))))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (defgeneric jm_updateSelectionInfo_0 (this)))
(defmethod jm_updateSelectionInfo_0 ((this WaypointInfoHudPaintable))
  (declare (ignorable this))
  (let (_rtsLayer)
  (declare (ignorable _rtsLayer))
    (block jreturn
        (setf _rtsLayer (slot-value this 'f_rtsLayerP))
        (jm_setName_1 this (jm_getName_0 _rtsLayer))
        (jm_setAnimationInterface_1 this (jm_getVerticleBuildAnimationInterface_0 _rtsLayer))
        (jm_update_1 (slot-value this 'f_keyvalueDrawString) (jm_getName_0 (jm_getParentLayer_0 _rtsLayer))))))

    
(unless (fboundp 'jm_setRtsLayer_1) (defgeneric jm_setRtsLayer_1 (this p1)))
(defmethod jm_setRtsLayer_1 ((this WaypointInfoHudPaintable) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_rtsLayerP) _rtsLayer))))

    
(unless (fboundp 'jm_getRtsLayer_0) (defgeneric jm_getRtsLayer_0 (this)))
(defmethod jm_getRtsLayer_0 ((this WaypointInfoHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_rtsLayerP)))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this WaypointInfoHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (call-next-method this _graphics)
        (jm_paint_2 (slot-value this 'f_keyvalueDrawString) _graphics (slot-value this 'f_textLine2Y))
        (jm_paintXY_3 (jm_getAnimationInterface_0 this) _graphics (slot-value this 'f_imageX) (slot-value this 'f_y)))))
(JR.inheritStatics "WaypointInfoHudPaintable" "SelectionHudPaintable")


(JR.classPackage "WaypointInfoHudPaintable" "org.allbinary.game.layer.waypoint")

