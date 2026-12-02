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
;;;; package org.allbinary.animation

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TimedVectorAnimationFactory (JObject)
  ())

(defun TimedVectorAnimationFactory.jnew_0 ()
  (let ((this (make-instance 'TimedVectorAnimationFactory)))
    (TimedVectorAnimationFactory.jinit_0 this)
    this))

(defun TimedVectorAnimationFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_2) (defgeneric jm_getInstance_2 (this p1 p2)))
(defmethod jm_getInstance_2 ((this TimedVectorAnimationFactory) _points _basicColor)
  (declare (ignorable this _points _basicColor))
  (let ()
    (block jreturn
        (return-from jreturn (TimedVectorAnimation.jnew_3 _points _basicColor (AnimationBehavior.jm_getInstance_0))))))
(JR.inheritStatics "TimedVectorAnimationFactory" "VectorAnimationFactoryInterface")


(JR.classPackage "TimedVectorAnimationFactory" "org.allbinary.animation")

