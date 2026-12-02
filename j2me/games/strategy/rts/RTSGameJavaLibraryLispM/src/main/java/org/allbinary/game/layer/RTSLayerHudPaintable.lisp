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

(defclass RTSLayerHudPaintable (SelectionHudPaintable)
  ((f_weaponProperties :initform nil)
   (f_rtsLayer :initform nil)
   (f_costY :initform 0)
   (f_costY1 :initform 0)
   (f_fontHeight :initform 0)))

(defvar RTSLayerHudPaintable.jcell_instance :jnone)
(defun RTSLayerHudPaintable.jstatic_instance ()
  (when (eq RTSLayerHudPaintable.jcell_instance :jnone) (setf RTSLayerHudPaintable.jcell_instance (RTSLayerHudPaintable.jnew_0)))
  RTSLayerHudPaintable.jcell_instance)
(defun (setf RTSLayerHudPaintable.jstatic_instance) (value) (setf RTSLayerHudPaintable.jcell_instance value))

    
(defun RTSLayerHudPaintable.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RTSLayerHudPaintable.jstatic_instance)))))

    
(defun RTSLayerHudPaintable.jnew_0 ()
  (let ((this (make-instance 'RTSLayerHudPaintable)))
    (RTSLayerHudPaintable.jinit_0 this)
    this))

(defun RTSLayerHudPaintable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "SelectionHudPaintable" 0 this)
    (setf (slot-value this 'f_weaponProperties) (jm_getArrayInstance_0 (StringUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_rtsLayer) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    
    
    
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this RTSLayerHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
        (call-next-method this _graphics)
        (setf _font (jm_getFont_0 _graphics))
        (setf (slot-value this 'f_fontHeight) (jm_getHeight_0 _font))
        (setf (slot-value this 'f_costY1) (JR.i32 (+ (slot-value this 'f_y) (JR.i32 (* (JR.i32 (+ (length (slot-value this 'f_weaponProperties)) 1)) (slot-value this 'f_fontHeight))))))
        (if (not (AndroidUtil.jm_isAndroid_0))
            (progn
            (setf (slot-value this 'f_costY) (slot-value this 'f_costY1)))
            (progn
            (setf (slot-value this 'f_costY) (JR.i32 (+ (slot-value this 'f_y) (JR.i32 (* (JR.i32 (+ (length (slot-value this 'f_weaponProperties)) 2)) (slot-value this 'f_fontHeight)))))))))))

    
(unless (fboundp 'jm_updateSelectionInfo_0) (defgeneric jm_updateSelectionInfo_0 (this)))
(defmethod jm_updateSelectionInfo_0 ((this RTSLayerHudPaintable))
  (declare (ignorable this))
  (let (_partInterface)
  (declare (ignorable _partInterface))
    (block jreturn
        (jm_setName_1 this (jm_getName_0 (jm_getRtsLayer_0 this)))
        (setf _partInterface (aref (jm_getPartInterfaceArray_0 (jm_getRtsLayer_0 this)) 0))
        (setf (slot-value this 'f_weaponProperties) (jm_toStringArray_0 (jm_getWeaponProperties_0 _partInterface)))
        (setf (slot-value this 'f_myFontProcessor) (slot-value this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this RTSLayerHudPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (call-next-method this _graphics)
        (setf _size (length (slot-value this 'f_weaponProperties)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_drawString_4 _graphics (aref (slot-value this 'f_weaponProperties) _index) (slot-value this 'f_textX) (JR.i32 (+ (slot-value this 'f_y) (JR.i32 (* (JR.i32 (+ _index 1)) (slot-value this 'f_fontHeight))))) 0))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_setRtsLayer_1) (defgeneric jm_setRtsLayer_1 (this p1)))
(defmethod jm_setRtsLayer_1 ((this RTSLayerHudPaintable) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_rtsLayer) _rtsLayer))))

    
(unless (fboundp 'jm_getRtsLayer_0) (defgeneric jm_getRtsLayer_0 (this)))
(defmethod jm_getRtsLayer_0 ((this RTSLayerHudPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_rtsLayer)))))
(JR.inheritStatics "RTSLayerHudPaintable" "SelectionHudPaintable")
(JR.inheritStatics "RTSLayerHudPaintable" "UpdateMyFontInterface")


(JR.classPackage "RTSLayerHudPaintable" "org.allbinary.game.layer")

