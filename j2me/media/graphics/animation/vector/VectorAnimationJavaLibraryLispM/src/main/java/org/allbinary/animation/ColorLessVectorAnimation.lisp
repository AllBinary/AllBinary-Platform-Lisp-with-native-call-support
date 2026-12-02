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

(defclass ColorLessVectorAnimation (VectorAnimation)
  ())

    
(defun ColorLessVectorAnimation.jnew_2 (_currentPoints _animationBehavior)
  (declare (ignorable _currentPoints _animationBehavior))
  (let ((this (make-instance 'ColorLessVectorAnimation)))
    (ColorLessVectorAnimation.jinit_2 this _currentPoints _animationBehavior)
    this))

(defun ColorLessVectorAnimation.jinit_2 (this _currentPoints _animationBehavior)
  (declare (ignorable this _currentPoints _animationBehavior))
  (let ()
    (block jreturn
        (progn (JR.superInit "VectorAnimation" 3 this _currentPoints (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE) _animationBehavior) nil)))
  this)

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this ColorLessVectorAnimation) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let ()
    (block jreturn
        (jm_paintVectors_3 this _graphics _x _y))))
(JR.inheritStatics "ColorLessVectorAnimation" "VectorAnimation")


(JR.classPackage "ColorLessVectorAnimation" "org.allbinary.animation")

