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
;;;; package org.allbinary.game.health

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass HealthInterfaceCompositeInterface (JObject)
  ())

(defun HealthInterfaceCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'HealthInterfaceCompositeInterface)))
    (HealthInterfaceCompositeInterface.jinit_0 this)
    this))

(defun HealthInterfaceCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getHealthInterface_0) (defgeneric jm_getHealthInterface_0 (this)))
(defmethod jm_getHealthInterface_0 ((this HealthInterfaceCompositeInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getHealthInterface")))


(JR.classPackage "HealthInterfaceCompositeInterface" "org.allbinary.game.health")

