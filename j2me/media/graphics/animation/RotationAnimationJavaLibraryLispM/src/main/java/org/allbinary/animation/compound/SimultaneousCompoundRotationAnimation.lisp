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
;;;; package org.allbinary.animation.compound

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SimultaneousCompoundRotationAnimation (RotationAnimation)
  ((f_animationInterfaceArray :initform nil)))

    
(defun SimultaneousCompoundRotationAnimation.jnew_2 (_animationInterfaceArray _animationBehavior)
  (declare (ignorable _animationInterfaceArray _animationBehavior))
  (let ((this (make-instance 'SimultaneousCompoundRotationAnimation)))
    (SimultaneousCompoundRotationAnimation.jinit_2 this _animationInterfaceArray _animationBehavior)
    this))

(defun SimultaneousCompoundRotationAnimation.jinit_2 (this _animationInterfaceArray _animationBehavior)
  (declare (ignorable this _animationInterfaceArray _animationBehavior))
  (let ()
    (block jreturn
        (progn (JR.superInit "RotationAnimation" 3 this (AngleInfo.jm_getInstance_1 (slot-value (AngleFactory.jm_getInstance_0) 'f_QUARTER_TOTAL_ANGLE)) (CircularIndexUtil.jm_createInstance_1 4) _animationBehavior)
     nil)
        (setf (slot-value this 'f_animationInterfaceArray) _animationInterfaceArray)))
  this)

    
(unless (fboundp 'jm_setFrame_1) (defgeneric jm_setFrame_1 (this p1)))
(defmethod jm_setFrame_1 ((this SimultaneousCompoundRotationAnimation) _frameIndex)
  (declare (ignorable this _frameIndex))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_setFrame_1 (aref (slot-value this 'f_animationInterfaceArray) _index) _frameIndex))))))))

    
(unless (fboundp 'jm_getFrame_0) (defgeneric jm_getFrame_0 (this)))
(defmethod jm_getFrame_0 ((this SimultaneousCompoundRotationAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getFrame_0 (aref (slot-value this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_getAnimationSize_0) (defgeneric jm_getAnimationSize_0 (this)))
(defmethod jm_getAnimationSize_0 ((this SimultaneousCompoundRotationAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getAnimationSize_0 (aref (slot-value this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_getSize_0) (defgeneric jm_getSize_0 (this)))
(defmethod jm_getSize_0 ((this SimultaneousCompoundRotationAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getSize_0 (aref (slot-value this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_previousFrame_0) (defgeneric jm_previousFrame_0 (this)))
(defmethod jm_previousFrame_0 ((this SimultaneousCompoundRotationAnimation))
  (declare (ignorable this))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_previousFrame_0 (aref (slot-value this 'f_animationInterfaceArray) _index)))))))))

    
(unless (fboundp 'jm_nextFrame_0) (defgeneric jm_nextFrame_0 (this)))
(defmethod jm_nextFrame_0 ((this SimultaneousCompoundRotationAnimation))
  (declare (ignorable this))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_nextFrame_0 (aref (slot-value this 'f_animationInterfaceArray) _index)))))))))

    
(unless (fboundp 'jm_previousRotation_0) (defgeneric jm_previousRotation_0 (this)))
(defmethod jm_previousRotation_0 ((this SimultaneousCompoundRotationAnimation))
  (declare (ignorable this))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_previousRotation_0 (aref (slot-value this 'f_animationInterfaceArray) _index)))))))))

    
(unless (fboundp 'jm_nextRotation_0) (defgeneric jm_nextRotation_0 (this)))
(defmethod jm_nextRotation_0 ((this SimultaneousCompoundRotationAnimation))
  (declare (ignorable this))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_nextRotation_0 (aref (slot-value this 'f_animationInterfaceArray) _index)))))))))

    
(unless (fboundp 'jm_setSequence_1) (defgeneric jm_setSequence_1 (this p1)))
(defmethod jm_setSequence_1 ((this SimultaneousCompoundRotationAnimation) _sequence)
  (declare (ignorable this _sequence))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (defgeneric jm_getSequence_0 (this)))
(defmethod jm_getSequence_0 ((this SimultaneousCompoundRotationAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this SimultaneousCompoundRotationAnimation) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_paintXY_3 (aref (slot-value this 'f_animationInterfaceArray) _index) _graphics _x _y))))))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(defmethod jm_paintThreedXYZ_4 ((this SimultaneousCompoundRotationAnimation) _graphics _x _y _z)
  (declare (ignorable this _graphics _x _y _z))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_paintThreedXYZ_4 (aref (slot-value this 'f_animationInterfaceArray) _index) _graphics _x _y _z))))))))

    
(unless (fboundp 'jm_setFrameByDirection_1) (defgeneric jm_setFrameByDirection_1 (this p1)))
(defmethod jm_setFrameByDirection_1 ((this SimultaneousCompoundRotationAnimation) _direction)
  (declare (ignorable this _direction))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_setFrameByDirection_1 (aref (slot-value this 'f_animationInterfaceArray) _index) _direction))))))))

    
(unless (fboundp 'jm_setFrameToAngle_1) (defgeneric jm_setFrameToAngle_1 (this p1)))
(defmethod jm_setFrameToAngle_1 ((this SimultaneousCompoundRotationAnimation) _angle)
  (declare (ignorable this _angle))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_setFrameToAngle_1 (aref (slot-value this 'f_animationInterfaceArray) _index) _angle))))))))

    
(unless (fboundp 'jm_adjustFrameToAngle_1) (defgeneric jm_adjustFrameToAngle_1 (this p1)))
(defmethod jm_adjustFrameToAngle_1 ((this SimultaneousCompoundRotationAnimation) _newAngle)
  (declare (ignorable this _newAngle))
  (let ()
    (block jreturn
        (jm_adjustFrame_1 this (jm_getValue_0 _newAngle)))))

    
(unless (fboundp 'jm_adjustFrame_1) (defgeneric jm_adjustFrame_1 (this p1)))
(defmethod jm_adjustFrame_1 ((this SimultaneousCompoundRotationAnimation) _angle)
  (declare (ignorable this _angle))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_adjustFrame_1 (aref (slot-value this 'f_animationInterfaceArray) _index) _angle))))))))

    
(unless (fboundp 'jm_getAngleInfoP_0) (defgeneric jm_getAngleInfoP_0 (this)))
(defmethod jm_getAngleInfoP_0 ((this SimultaneousCompoundRotationAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getAngleInfoP_0 (aref (slot-value this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_getAnimationInterfaceArray_0) (defgeneric jm_getAnimationInterfaceArray_0 (this)))
(defmethod jm_getAnimationInterfaceArray_0 ((this SimultaneousCompoundRotationAnimation))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_animationInterfaceArray)))))

    
(unless (fboundp 'jm_setAnimationInterfaceArray_1) (defgeneric jm_setAnimationInterfaceArray_1 (this p1)))
(defmethod jm_setAnimationInterfaceArray_1 ((this SimultaneousCompoundRotationAnimation) _animationInterfaceArray)
  (declare (ignorable this _animationInterfaceArray))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_animationInterfaceArray) _animationInterfaceArray))))

    
(unless (fboundp 'jm_set_1) (defgeneric jm_set_1 (this p1)))
(defmethod jm_set_1 ((this SimultaneousCompoundRotationAnimation) _gl)
  (declare (ignorable this _gl))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (length (slot-value this 'f_animationInterfaceArray)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_set_1 (aref (slot-value this 'f_animationInterfaceArray) _index) _gl))))))))
(JR.inheritStatics "SimultaneousCompoundRotationAnimation" "RotationAnimation")


(JR.classPackage "SimultaneousCompoundRotationAnimation" "org.allbinary.animation.compound")

