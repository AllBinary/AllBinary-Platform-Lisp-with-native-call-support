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

(defclass RTSLayerCompositePaintable (Paintable)
  ((f_upgradeCost :initform nil)
   (f_downGradeCost :initform nil)
   (f_UPGRADE :initform nil)
   (f_DOWNGRADE :initform nil)
   (f_upgradableRTSLayerHudPaintable :initform nil)))

    
(defun RTSLayerCompositePaintable.jnew_1 (_upgradableRTSLayerHudPaintable)
  (declare (ignorable _upgradableRTSLayerHudPaintable))
  (let ((this (make-instance 'RTSLayerCompositePaintable)))
    (RTSLayerCompositePaintable.jinit_1 this _upgradableRTSLayerHudPaintable)
    this))

(defun RTSLayerCompositePaintable.jinit_1 (this _upgradableRTSLayerHudPaintable)
  (declare (ignorable this _upgradableRTSLayerHudPaintable))
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_upgradeCost) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_downGradeCost) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_UPGRADE) "Up: $")
    (setf (slot-value this 'f_DOWNGRADE) "Down: $-")
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_upgradableRTSLayerHudPaintable) _upgradableRTSLayerHudPaintable)))
  this)

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this RTSLayerCompositePaintable) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (if (jm_isUpgradeable_0 _rtsLayer)
            (progn
            (jm_setUpgradeCost_1 this (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value this 'f_UPGRADE)) (jm_getUpgradeCost_0 _rtsLayer)))))
            (progn
            (jm_setUpgradeCost_1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
        (if (jm_isDowngradeable_0 _rtsLayer)
            (progn
            (jm_setDownGradeCost_1 this (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value this 'f_DOWNGRADE)) (jm_getDowngradeCost_0 _rtsLayer)))))
            (progn
            (jm_setDownGradeCost_1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this RTSLayerCompositePaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_drawString_4 _graphics (jm_getDownGradeCost_0 this) (slot-value (slot-value this 'f_upgradableRTSLayerHudPaintable) 'f_textX) (slot-value (slot-value this 'f_upgradableRTSLayerHudPaintable) 'f_costY1) 0)
        (jm_drawString_4 _graphics (jm_getUpgradeCost_0 this) (slot-value (slot-value this 'f_upgradableRTSLayerHudPaintable) 'f_textX) (slot-value (slot-value this 'f_upgradableRTSLayerHudPaintable) 'f_costY) 0))))

    
(unless (fboundp 'jm_setUpgradeCost_1) (defgeneric jm_setUpgradeCost_1 (this p1)))
(defmethod jm_setUpgradeCost_1 ((this RTSLayerCompositePaintable) _upgradeCost)
  (declare (ignorable this _upgradeCost))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_upgradeCost) _upgradeCost))))

    
(unless (fboundp 'jm_getUpgradeCost_0) (defgeneric jm_getUpgradeCost_0 (this)))
(defmethod jm_getUpgradeCost_0 ((this RTSLayerCompositePaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_upgradeCost)))))

    
(unless (fboundp 'jm_setDownGradeCost_1) (defgeneric jm_setDownGradeCost_1 (this p1)))
(defmethod jm_setDownGradeCost_1 ((this RTSLayerCompositePaintable) _downGradeCost)
  (declare (ignorable this _downGradeCost))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_downGradeCost) _downGradeCost))))

    
(unless (fboundp 'jm_getDownGradeCost_0) (defgeneric jm_getDownGradeCost_0 (this)))
(defmethod jm_getDownGradeCost_0 ((this RTSLayerCompositePaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_downGradeCost)))))
(JR.inheritStatics "RTSLayerCompositePaintable" "Paintable")


(JR.classPackage "RTSLayerCompositePaintable" "org.allbinary.game.layer")

