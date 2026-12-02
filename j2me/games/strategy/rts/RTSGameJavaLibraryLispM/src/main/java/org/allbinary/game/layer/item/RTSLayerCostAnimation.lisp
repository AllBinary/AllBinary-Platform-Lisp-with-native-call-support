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
;;;; package org.allbinary.game.layer.item

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RTSLayerCostAnimation (Animation)
  ((f_logUtil :initform nil)
   (f_primitiveLongUtil :initform nil)
   (f_DOLLAR :initform nil)
   (f_image :initform nil)
   (f_layerInterfaceFactoryInterface :initform nil)
   (f_myFontProcessor :initform nil)
   (f_costString :initform nil)
   (f_len :initform 0)
   (f_adjustedCostX :initform 0)
   (f_fontHeight :initform 0)))

    
(defun RTSLayerCostAnimation.jnew_2 (_image _layerInterfaceFactoryInterface)
  (declare (ignorable _image _layerInterfaceFactoryInterface))
  (let ((this (make-instance 'RTSLayerCostAnimation)))
    (RTSLayerCostAnimation.jinit_2 this _image _layerInterfaceFactoryInterface)
    this))

(defun RTSLayerCostAnimation.jinit_2 (this _image _layerInterfaceFactoryInterface)
  (declare (ignorable this _image _layerInterfaceFactoryInterface))
  (JR.superInit "Animation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 10000))
    (setf (slot-value this 'f_DOLLAR) "$")
    
    
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_costString) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_CHAR_ARRAY))
    
    
    (setf (slot-value this 'f_fontHeight) 0)
  (let ()
    (block jreturn
        (setf (slot-value this 'f_image) _image)
        (setf (slot-value this 'f_layerInterfaceFactoryInterface) _layerInterfaceFactoryInterface)
        (jm_update_0 this)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this RTSLayerCostAnimation) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
        (setf _font (jm_getFont_0 _graphics))
        (setf (slot-value this 'f_fontHeight) (jm_getHeight_0 _font))
        (setf (slot-value this 'f_adjustedCostX) (jm_stringWidth_1 _font (slot-value this 'f_DOLLAR)))
        (setf (slot-value this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this RTSLayerCostAnimation) _event)
  (declare (ignorable this _event))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onTechEvent_1) (defgeneric jm_onTechEvent_1 (this p1)))
(defmethod jm_onTechEvent_1 ((this RTSLayerCostAnimation) _event)
  (declare (ignorable this _event))
  (let (_commonStrings)
  (declare (ignorable _commonStrings))
    (block jreturn
        (handler-case (progn
            (jm_update_0 this))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this "onTechEvent" _e)))))))

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this RTSLayerCostAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_len) 0)
        (setf (slot-value this 'f_costString) (jm_getCharArray_1 (slot-value this 'f_primitiveLongUtil) (jm_getCost_0 (slot-value this 'f_layerInterfaceFactoryInterface))))
        (setf (slot-value this 'f_len) (jm_getCurrentTotalDigits_0 (slot-value this 'f_primitiveLongUtil))))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this RTSLayerCostAnimation) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_adjustedCostY _xa)
  (declare (ignorable _adjustedCostY _xa))
    (block jreturn
        (jm_process_1 (slot-value this 'f_myFontProcessor) _graphics)
        (call-next-method this _graphics _x _y)
        (setf _adjustedCostY (JR.i32 (- (jm_getHeight_0 (slot-value this 'f_image)) (slot-value this 'f_fontHeight))))
        (setf _xa (JR.i32 (+ _x 2)))
        (jm_drawString_4 _graphics (slot-value this 'f_DOLLAR) _xa (JR.i32 (+ _y _adjustedCostY)) 0)
        (jm_drawChars_6 _graphics (slot-value this 'f_costString) 0 (slot-value this 'f_len) (JR.i32 (+ _x (slot-value this 'f_adjustedCostX))) (JR.i32 (+ _y _adjustedCostY)) 0))))
(JR.inheritStatics "RTSLayerCostAnimation" "Animation")
(JR.inheritStatics "RTSLayerCostAnimation" "TechEventListenerInterface")
(JR.inheritStatics "RTSLayerCostAnimation" "UpdateMyFontInterface")


(JR.classPackage "RTSLayerCostAnimation" "org.allbinary.game.layer.item")

