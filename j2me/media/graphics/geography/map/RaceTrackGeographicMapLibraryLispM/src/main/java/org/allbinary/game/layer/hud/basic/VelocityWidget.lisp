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
;;;; package org.allbinary.game.layer.hud.basic

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass VelocityWidget (BasicHud)
  ((f_KILOMETERS_PER_HOUR_STR :initform nil)
   (f_totalChars :initform 0)
   (f_velocity :initform 0)
   (f_maxVelocity :initform 0)
   (f_string :initform nil)
   (f_totalDigits :initform 0)
   (f_powerOfTenVelocity :initform 0)
   (f_primitiveLongUtil :initform nil)
   (f_offset :initform 0)
   (f_offset2 :initform 0)))

    
(defun VelocityWidget.jnew_4 (_powerOfTenVelocity _location _direction _basicColor)
  (declare (ignorable _powerOfTenVelocity _location _direction _basicColor))
  (let ((this (make-instance 'VelocityWidget)))
    (VelocityWidget.jinit_4 this _powerOfTenVelocity _location _direction _basicColor)
    this))

(defun VelocityWidget.jinit_4 (this _powerOfTenVelocity _location _direction _basicColor)
  (declare (ignorable this _powerOfTenVelocity _location _direction _basicColor))
  (let ()
    (block jreturn
        (progn (JR.superInit "BasicHud" 4 this _location _direction 2 _basicColor)
    (setf (slot-value this 'f_KILOMETERS_PER_HOUR_STR) (vector (char-code #\ ) (char-code #\k) (char-code #\m) (char-code #\/) (char-code #\h)))
    (setf (slot-value this 'f_totalChars) (length (slot-value this 'f_KILOMETERS_PER_HOUR_STR)))
    
    
    (setf (slot-value this 'f_string) (slot-value (PrimitiveLongSingleton.jm_getInstance_0) 'f_ZERO))
    (setf (slot-value this 'f_totalDigits) 1)
    
    
    (setf (slot-value this 'f_offset) 0)
    (setf (slot-value this 'f_offset2) 0) nil)
        (setf (slot-value this 'f_powerOfTenVelocity) _powerOfTenVelocity)
        (setf (slot-value this 'f_maxVelocity) _powerOfTenVelocity)
        (setf (slot-value this 'f_velocity) 0)
        (setf (slot-value this 'f_primitiveLongUtil) (PrimitiveLongUtil.jm_createPowerOfTen_1 _powerOfTenVelocity))
        (setf (slot-value this 'f_updateMaxHeight) 14)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this VelocityWidget) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
        (setf _font (jm_getFont_0 _graphics))
        (setf (slot-value this 'f_updateMaxWidth) (JR.i32 (* (jm_getSize_0 _font) (JR.i32 (+ (JR.i32 (+ 5 (jm_getTotalDigits_1 (MathUtil.jm_getInstance_0) (slot-value this 'f_powerOfTenVelocity)))) 1)))))
        (call-next-method this _graphics)
        (setf (slot-value this 'f_offset) (JR.i32 (+ (MyFontProcessor.jm_defaultStringWidth_2 _font (jm_getMaxDigits_0 (slot-value this 'f_primitiveLongUtil))) (MyFontProcessor.jm_defaultStringWidth_2 _font 2))))
        (setf (slot-value this 'f_offset2) (JR.i32 (- (JR.i32 (- (slot-value this 'f_offset) (MyFontProcessor.jm_defaultStringWidth_2 _font (slot-value this 'f_totalDigits)))) (MyFontProcessor.jm_defaultStringWidth_2 _font 2)))))))

    
(unless (fboundp 'jm_get_0) (defgeneric jm_get_0 (this)))
(defmethod jm_get_0 ((this VelocityWidget))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_velocity)))))

    
(unless (fboundp 'jm_add_1) (defgeneric jm_add_1 (this p1)))
(defmethod jm_add_1 ((this VelocityWidget) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (jm_set_1 this (JR.i32 (+ (slot-value this 'f_velocity) _value))))))

    
(unless (fboundp 'jm_set_1) (defgeneric jm_set_1 (this p1)))
(defmethod jm_set_1 ((this VelocityWidget) _value)
  (declare (ignorable this _value))
  (let (_lastVelocity)
  (declare (ignorable _lastVelocity))
    (block jreturn
        (setf _lastVelocity (slot-value this 'f_velocity))
        (setf (slot-value this 'f_velocity) _value)
        (if (> (slot-value this 'f_velocity) (slot-value this 'f_maxVelocity))
            (progn
            (setf (slot-value this 'f_velocity) 0)))
        (if (/= _lastVelocity (slot-value this 'f_velocity))
            (progn
            (setf (slot-value this 'f_string) (jm_getCharArray_1 (slot-value this 'f_primitiveLongUtil) (JR.i32 (* (slot-value this 'f_velocity) 18))))
            (if (jm_isAnyThreed_0 (OpenGLFeatureUtil.jm_getInstance_0))
                (progn
                (setf (slot-value this 'f_totalDigits) (JR.i32 (+ (jm_getCurrentTotalDigits_0 (slot-value this 'f_primitiveLongUtil)) 1))))
                (progn
                (setf (slot-value this 'f_totalDigits) (jm_getCurrentTotalDigits_0 (slot-value this 'f_primitiveLongUtil)))))
            (setf (slot-value this 'f_myFontProcessor) (slot-value this 'f_updateMyFontProcessor)))))))

    
(unless (fboundp 'jm_reduce_1) (defgeneric jm_reduce_1 (this p1)))
(defmethod jm_reduce_1 ((this VelocityWidget) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (jm_set_1 this (JR.i32 (- (slot-value this 'f_velocity) _value))))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this VelocityWidget) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_paintDXY_9 this _graphics (slot-value this 'f_string) 0 (slot-value this 'f_totalDigits) (slot-value this 'f_KILOMETERS_PER_HOUR_STR) 0 (slot-value this 'f_totalChars) (slot-value this 'f_offset2) (slot-value this 'f_offset)))))
(JR.inheritStatics "VelocityWidget" "BasicHud")


(JR.classPackage "VelocityWidget" "org.allbinary.game.layer.hud.basic")

