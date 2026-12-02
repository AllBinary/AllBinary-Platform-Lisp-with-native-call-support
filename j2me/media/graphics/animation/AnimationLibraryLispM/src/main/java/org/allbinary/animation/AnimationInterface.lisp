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

(defclass AnimationInterface (JObject)
  ())

(defun AnimationInterface.jnew_0 ()
  (let ((this (make-instance 'AnimationInterface)))
    (AnimationInterface.jinit_0 this)
    this))

(defun AnimationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_nextFrame_0) (defgeneric jm_nextFrame_0 (this)))
(defmethod jm_nextFrame_0 ((this AnimationInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "nextFrame")))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(defmethod jm_paintThreedXYZ_4 ((this AnimationInterface) _graphics _x _y _z)
  (declare (ignorable this _graphics _x _y _z))
  (error (JR.newException "AbstractMethodError" "paintThreedXYZ")))
(JR.inheritStatics "AnimationInterface" "LocationPaintableInterface")


(JR.classPackage "AnimationInterface" "org.allbinary.animation")

