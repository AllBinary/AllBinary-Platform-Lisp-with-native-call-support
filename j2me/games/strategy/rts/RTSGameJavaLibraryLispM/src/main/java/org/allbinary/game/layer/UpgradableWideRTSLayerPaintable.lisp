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

(defclass UpgradableWideRTSLayerPaintable (RTSLayerCompositePaintable)
  ((f_cost :initform nil)))

    
(defun UpgradableWideRTSLayerPaintable.jnew_1 (_upgradableRTSLayerHudPaintable)
  (declare (ignorable _upgradableRTSLayerHudPaintable))
  (let ((this (make-instance 'UpgradableWideRTSLayerPaintable)))
    (UpgradableWideRTSLayerPaintable.jinit_1 this _upgradableRTSLayerHudPaintable)
    this))

(defun UpgradableWideRTSLayerPaintable.jinit_1 (this _upgradableRTSLayerHudPaintable)
  (declare (ignorable this _upgradableRTSLayerHudPaintable))
  (let ()
    (block jreturn
        (progn (JR.superInit "RTSLayerCompositePaintable" 1 this _upgradableRTSLayerHudPaintable)
    (setf (slot-value this 'f_cost) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) nil)))
  this)

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this UpgradableWideRTSLayerPaintable) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (call-next-method this _rtsLayer)
        (jm_setCost_1 this (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getUpgradeCost_0 this)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_getDownGradeCost_0 this)))))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this UpgradableWideRTSLayerPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_drawString_4 _graphics (jm_getCost_0 this) (slot-value (slot-value this 'f_upgradableRTSLayerHudPaintable) 'f_textX) (slot-value (slot-value this 'f_upgradableRTSLayerHudPaintable) 'f_costY) 0))))

    
(unless (fboundp 'jm_setCost_1) (defgeneric jm_setCost_1 (this p1)))
(defmethod jm_setCost_1 ((this UpgradableWideRTSLayerPaintable) _cost)
  (declare (ignorable this _cost))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_cost) _cost))))

    
(unless (fboundp 'jm_getCost_0) (defgeneric jm_getCost_0 (this)))
(defmethod jm_getCost_0 ((this UpgradableWideRTSLayerPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_cost)))))
(JR.inheritStatics "UpgradableWideRTSLayerPaintable" "RTSLayerCompositePaintable")


(JR.classPackage "UpgradableWideRTSLayerPaintable" "org.allbinary.game.layer")

