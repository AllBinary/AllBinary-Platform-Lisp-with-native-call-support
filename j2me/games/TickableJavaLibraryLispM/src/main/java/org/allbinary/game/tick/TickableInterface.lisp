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
;;;; package org.allbinary.game.tick

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TickableInterface (JObject)
  ())

(defun TickableInterface.jnew_0 ()
  (let ((this (make-instance 'TickableInterface)))
    (TickableInterface.jinit_0 this)
    this))

(defun TickableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_processTick_1) (defgeneric jm_processTick_1 (this p1)))
(defmethod jm_processTick_1 ((this TickableInterface) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (error (JR.newException "AbstractMethodError" "processTick")))
(JR.inheritStatics "TickableInterface" "NamedInterface")


(JR.classPackage "TickableInterface" "org.allbinary.game.tick")

