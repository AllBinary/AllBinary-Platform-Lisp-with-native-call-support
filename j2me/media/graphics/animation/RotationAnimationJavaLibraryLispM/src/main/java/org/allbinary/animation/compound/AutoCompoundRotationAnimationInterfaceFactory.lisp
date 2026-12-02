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

(defclass AutoCompoundRotationAnimationInterfaceFactory (CompoundAnimationInterfaceFactory)
  ())

    
(defun AutoCompoundRotationAnimationInterfaceFactory.jnew_2 (_basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  (declare (ignorable _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory))
  (let ((this (make-instance 'AutoCompoundRotationAnimationInterfaceFactory)))
    (AutoCompoundRotationAnimationInterfaceFactory.jinit_2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
    this))

(defun AutoCompoundRotationAnimationInterfaceFactory.jinit_2 (this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory)
  (declare (ignorable this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompoundAnimationInterfaceFactory" 2 this _basicAnimationInterfaceFactoryInterfaceArray _animationBehaviorFactory) nil)))
  this)

    
(unless (fboundp 'jm_createArray_1) (defgeneric jm_createArray_1 (this p1)))
(defmethod jm_createArray_1 ((this AutoCompoundRotationAnimationInterfaceFactory) _size)
  (declare (ignorable this _size))
  (let ()
    (block jreturn
        (return-from jreturn (JR.newArray nil _size)))))

    
(unless (fboundp 'jm_createAnimation_1) (defgeneric jm_createAnimation_1 (this p1)))
(defmethod jm_createAnimation_1 ((this AutoCompoundRotationAnimationInterfaceFactory) _animationInterfaceArray)
  (declare (ignorable this _animationInterfaceArray))
  (let ()
    (block jreturn
        (return-from jreturn (AutoCompoundRotationAnimation.jnew_2 _animationInterfaceArray (jm_getOrCreateInstance_0 (slot-value this 'f_animationBehaviorFactory)))))))
(JR.inheritStatics "AutoCompoundRotationAnimationInterfaceFactory" "CompoundAnimationInterfaceFactory")


(JR.classPackage "AutoCompoundRotationAnimationInterfaceFactory" "org.allbinary.animation.compound")

