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

(defclass CompoundAnimationInterfaceFactory (JObject)
  ((f_basicAnimationInterfaceFactoryInterfaceArrayP :initform nil)
   (f_animationBehaviorFactory :initform nil)))

    
(defun CompoundAnimationInterfaceFactory.jnew_2 (_basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  (declare (ignorable _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory))
  (let ((this (make-instance 'CompoundAnimationInterfaceFactory)))
    (CompoundAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
    this))

(defun CompoundAnimationInterfaceFactory.jinit_2 (this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  (declare (ignorable this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory))
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_basicAnimationInterfaceFactoryInterfaceArrayP) _basicAnimationInterfaceFactoryInterfaceArray)
        (setf (slot-value this 'f_animationBehaviorFactory) _animationBehaviorFactory)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this CompoundAnimationInterfaceFactory) _instanceId)
  (declare (ignorable this _instanceId))
  (let (_size _animationInterfaceArray _index)
  (declare (ignorable _size _animationInterfaceArray _index))
    (block jreturn
        (setf _size (length (slot-value this 'f_basicAnimationInterfaceFactoryInterfaceArrayP)))
        (setf _animationInterfaceArray (jm_createArray_1 this _size))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf (aref _animationInterfaceArray _index) (jm_getInstance_1 (aref (slot-value this 'f_basicAnimationInterfaceFactoryInterfaceArrayP) _index) _instanceId)))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (jm_createAnimation_1 this _animationInterfaceArray)))))

    
(unless (fboundp 'jm_createArray_1) (defgeneric jm_createArray_1 (this p1)))
(defmethod jm_createArray_1 ((this CompoundAnimationInterfaceFactory) _size)
  (declare (ignorable this _size))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (NullAnimationFactory.jm_getFactoryInstance_0) 'f_EMPTY_ARRAY)))))

    
(unless (fboundp 'jm_createAnimation_1) (defgeneric jm_createAnimation_1 (this p1)))
(defmethod jm_createAnimation_1 ((this CompoundAnimationInterfaceFactory) _animationInterfaceArray)
  (declare (ignorable this _animationInterfaceArray))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0)))))

    
(unless (fboundp 'jm_getBasicAnimationInterfaceFactoryInterfaceArray_0) (defgeneric jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 (this)))
(defmethod jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ((this CompoundAnimationInterfaceFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_basicAnimationInterfaceFactoryInterfaceArrayP)))))

    
(unless (fboundp 'jm_setInitialScale_1) (defgeneric jm_setInitialScale_1 (this p1)))
(defmethod jm_setInitialScale_1 ((this CompoundAnimationInterfaceFactory) _scaleProperties)
  (declare (ignorable this _scaleProperties))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf _size (length (slot-value this 'f_basicAnimationInterfaceFactoryInterfaceArrayP)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_setInitialScale_1 (aref (slot-value this 'f_basicAnimationInterfaceFactoryInterfaceArrayP) _index) _scaleProperties))
                (setf _index (JR.i32 (+ _index 1)))))))))
(JR.inheritStatics "CompoundAnimationInterfaceFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "CompoundAnimationInterfaceFactory" "org.allbinary.animation.compound")

