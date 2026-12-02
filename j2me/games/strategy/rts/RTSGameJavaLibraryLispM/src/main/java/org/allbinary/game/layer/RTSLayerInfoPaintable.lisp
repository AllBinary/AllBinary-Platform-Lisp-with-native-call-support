;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RTSLayerInfoPaintable (InitUpdatePaintable)
  ((f_initUpdatePaintable :initform nil)))

    
(defun RTSLayerInfoPaintable.jnew_0 ()
  (let ((this (make-instance 'RTSLayerInfoPaintable)))
    (RTSLayerInfoPaintable.jinit_0 this)
    this))

(defun RTSLayerInfoPaintable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "InitUpdatePaintable" 0 this)
    (setf (slot-value this 'f_initUpdatePaintable) (NullInitUpdatePaintable.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this RTSLayerInfoPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_update_0 (slot-value this 'f_initUpdatePaintable)))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this RTSLayerInfoPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_paint_1 (slot-value this 'f_initUpdatePaintable) _graphics))))

    
(unless (fboundp 'jm_updateRTSLayerInfoInit_1) (defgeneric jm_updateRTSLayerInfoInit_1 (this p1)))
(defmethod jm_updateRTSLayerInfoInit_1 ((this RTSLayerInfoPaintable) _hudPaintable)
  (declare (ignorable this _hudPaintable))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_initUpdatePaintable) _hudPaintable))))

    
(unless (fboundp 'jm_updateRTSLayerInfoSelection_1) (defgeneric jm_updateRTSLayerInfoSelection_1 (this p1)))
(defmethod jm_updateRTSLayerInfoSelection_1 ((this RTSLayerInfoPaintable) _hudPaintable)
  (declare (ignorable this _hudPaintable))
  (let ()
    (block jreturn
        (jm_updateSelectionInfo_0 _hudPaintable)
        (setf (slot-value this 'f_initUpdatePaintable) _hudPaintable))))
(JR.inheritStatics "RTSLayerInfoPaintable" "InitUpdatePaintable")


(JR.classPackage "RTSLayerInfoPaintable" "org.allbinary.game.layer")

