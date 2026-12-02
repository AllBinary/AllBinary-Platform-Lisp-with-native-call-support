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

(defclass UpgradableRTSLayerHudPaintable (SelectionHudPaintable)
  ((f_PERCENT :initform nil)
   (f_rtsLayer :initform nil)
   (f_costY :initform 0)
   (f_costY1 :initform 0)
   (f_percentCompleteX2 :initform 0)
   (f_rtsLayerCompositePaintableLateInit :initform nil)
   (f_charHeight :initform 0)
   (f_charWidth :initform 0)
   (f_percentComplete :initform 0)
   (f_percentCompleteX :initform 0)
   (f_percentCompleteArray :initform nil)
   (f_currentTotalDigits :initform 0)))

(defvar UpgradableRTSLayerHudPaintable.jcell_instance :jnone)
(defun UpgradableRTSLayerHudPaintable.jstatic_instance ()
  (when (eq UpgradableRTSLayerHudPaintable.jcell_instance :jnone) (setf UpgradableRTSLayerHudPaintable.jcell_instance (UpgradableRTSLayerHudPaintable.jnew_0)))
  UpgradableRTSLayerHudPaintable.jcell_instance)
(defun (setf UpgradableRTSLayerHudPaintable.jstatic_instance) (value) (setf UpgradableRTSLayerHudPaintable.jcell_instance value))

    
(defun UpgradableRTSLayerHudPaintable.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (UpgradableRTSLayerHudPaintable.jstatic_instance)))))

    
(defun UpgradableRTSLayerHudPaintable.jnew_0 ()
  (let ((this (make-instance 'UpgradableRTSLayerHudPaintable)))
    (UpgradableRTSLayerHudPaintable.jinit_0 this)
    this))

(defun UpgradableRTSLayerHudPaintable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "SelectionHudPaintable" 0 this)
    (setf (slot-value this 'f_PERCENT) "%")
    (setf (slot-value this 'f_rtsLayer) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_percentCompleteArray) (jm_getZeroCharArray_0 (CharArrayFactory.jm_getInstance_0)))
    
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this UpgradableRTSLayerHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
        (call-next-method this _graphics)
        (setf _font (jm_getFont_0 _graphics))
        (setf (slot-value this 'f_charHeight) (jm_getHeight_0 _font))
        (setf (slot-value this 'f_charWidth) (MyFontProcessor.jm_defaultCharWidth_1 _font)))))

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this UpgradableRTSLayerHudPaintable))
  (declare (ignorable this))
  (let (_commonButtons _displayInfoSingleton)
  (declare (ignorable _commonButtons _displayInfoSingleton))
    (block jreturn
        (call-next-method this)
        (setf _commonButtons (CommonButtons.jm_getInstance_0))
        (setf (slot-value this 'f_costY) (JR.i32 (+ (slot-value this 'f_y) (slot-value _commonButtons 'f_STANDARD_BUTTON_SIZE))))
        (setf (slot-value this 'f_costY1) (JR.i32 (- (JR.i32 (+ (slot-value this 'f_y) (slot-value _commonButtons 'f_STANDARD_BUTTON_SIZE))) (slot-value this 'f_charHeight))))
        (setf (slot-value this 'f_percentCompleteX2) (JR.i32 (- (JR.i32 (+ (slot-value this 'f_imageX) (slot-value _commonButtons 'f_STANDARD_BUTTON_SIZE))) (slot-value this 'f_charWidth))))
        (setf _displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (jm_getLastWidth_0 _displayInfoSingleton) 320)
            (progn
            (setf (slot-value this 'f_rtsLayerCompositePaintableLateInit) (UpgradableWideRTSLayerPaintable.jnew_1 this)))
            (progn
            (setf (slot-value this 'f_rtsLayerCompositePaintableLateInit) (RTSLayerCompositePaintable.jnew_1 this)))))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (defgeneric jm_updateSelectionInfo_0 (this)))
(defmethod jm_updateSelectionInfo_0 ((this UpgradableRTSLayerHudPaintable))
  (declare (ignorable this))
  (let (_rtsLayer)
  (declare (ignorable _rtsLayer))
    (block jreturn
        (setf _rtsLayer (jm_getRtsLayer_0 this))
        (jm_update_1 (slot-value this 'f_rtsLayerCompositePaintableLateInit) _rtsLayer)
        (jm_setAnimationInterface_1 this (jm_getVerticleBuildAnimationInterface_0 _rtsLayer))
        (jm_setName_1 this (jm_getName_0 _rtsLayer)))))

    
(unless (fboundp 'jm_updateInfo_0) (defgeneric jm_updateInfo_0 (this)))
(defmethod jm_updateInfo_0 ((this UpgradableRTSLayerHudPaintable))
  (declare (ignorable this))
  (let (_rtsLayer)
  (declare (ignorable _rtsLayer))
    (block jreturn
        (setf _rtsLayer (jm_getRtsLayer_0 this))
        (setf (slot-value this 'f_percentComplete) (jm_getPercentComplete_0 _rtsLayer))
        (if (< (slot-value this 'f_percentComplete) 10)
            (progn
            (setf (slot-value this 'f_percentCompleteX) 32))
            (if (< (slot-value this 'f_percentComplete) 100)
            (progn
            (setf (slot-value this 'f_percentCompleteX) 24))
            (progn
            (setf (slot-value this 'f_percentCompleteX) 16))))
        (setf (slot-value this 'f_percentCompleteArray) (jm_getCharArray_1 (jm_getPrimitiveLongUtil_0 this) (slot-value this 'f_percentComplete)))
        (setf (slot-value this 'f_currentTotalDigits) (jm_getCurrentTotalDigits_0 (jm_getPrimitiveLongUtil_0 this))))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this UpgradableRTSLayerHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (call-next-method this _graphics)
        (jm_paint_1 (slot-value this 'f_rtsLayerCompositePaintableLateInit) _graphics)
        (jm_drawChars_6 _graphics (slot-value this 'f_percentCompleteArray) 0 (slot-value this 'f_currentTotalDigits) (JR.i32 (+ (slot-value this 'f_imageX) (slot-value this 'f_percentCompleteX))) (slot-value this 'f_costY) 0)
        (jm_drawString_4 _graphics (slot-value this 'f_PERCENT) (slot-value this 'f_percentCompleteX2) (slot-value this 'f_costY) 0)
        (jm_paintXY_3 (jm_getAnimationInterface_0 this) _graphics (slot-value this 'f_imageX) (slot-value this 'f_y)))))

    
(unless (fboundp 'jm_setRtsLayer_1) (defgeneric jm_setRtsLayer_1 (this p1)))
(defmethod jm_setRtsLayer_1 ((this UpgradableRTSLayerHudPaintable) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_rtsLayer) _rtsLayer))))

    
(unless (fboundp 'jm_getRtsLayer_0) (defgeneric jm_getRtsLayer_0 (this)))
(defmethod jm_getRtsLayer_0 ((this UpgradableRTSLayerHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_rtsLayer)))))
(JR.inheritStatics "UpgradableRTSLayerHudPaintable" "SelectionHudPaintable")


(JR.classPackage "UpgradableRTSLayerHudPaintable" "org.allbinary.game.layer")

