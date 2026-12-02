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
;;;; package org.allbinary.input.motion.gesture

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass MotionGestureInput (Input)
  ())

    
(defun MotionGestureInput.jnew_2 (_id _name)
  (declare (ignorable _id _name))
  (let ((this (make-instance 'MotionGestureInput)))
    (MotionGestureInput.jinit_2 this _id _name)
    this))

(defun MotionGestureInput.jinit_2 (this _id _name)
  (declare (ignorable this _id _name))
  (let (_inputFactory)
  (declare (ignorable _inputFactory))
    (block jreturn
        (progn (JR.superInit "Input" 2 this _id _name) nil)
        (setf _inputFactory (InputFactory.jm_getInstance_0))
        (jm_add_2 _inputFactory (jm_getId_0 this) this)))
  this)
(JR.inheritStatics "MotionGestureInput" "Input")


(JR.classPackage "MotionGestureInput" "org.allbinary.input.motion.gesture")

