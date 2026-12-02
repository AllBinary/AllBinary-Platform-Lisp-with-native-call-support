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
;;;; package org.allbinary.game.layer.pickup

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PickupProcessorInterface (JObject)
  ())

(defun PickupProcessorInterface.jnew_0 ()
  (let ((this (make-instance 'PickupProcessorInterface)))
    (PickupProcessorInterface.jinit_0 this)
    this))

(defun PickupProcessorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_1) (defgeneric jm_process_1 (this p1)))
(defmethod jm_process_1 ((this PickupProcessorInterface) _sourceLayerInterface)
  (declare (ignorable this _sourceLayerInterface))
  (error (JR.newException "AbstractMethodError" "process")))


(JR.classPackage "PickupProcessorInterface" "org.allbinary.game.layer.pickup")

