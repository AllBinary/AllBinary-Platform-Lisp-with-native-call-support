;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass DemoLockedWithCostLayerInterfaceFactoryInterface (JObject)
  ())

(defun DemoLockedWithCostLayerInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'DemoLockedWithCostLayerInterfaceFactoryInterface)))
    (DemoLockedWithCostLayerInterfaceFactoryInterface.jinit_0 this)
    this))

(defun DemoLockedWithCostLayerInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isDemoLocked_0) (defgeneric jm_isDemoLocked_0 (this)))
(defmethod jm_isDemoLocked_0 ((this DemoLockedWithCostLayerInterfaceFactoryInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "isDemoLocked")))
(JR.inheritStatics "DemoLockedWithCostLayerInterfaceFactoryInterface" "CostLayerInterfaceFactoryInterface")


(JR.classPackage "DemoLockedWithCostLayerInterfaceFactoryInterface" "org.allbinary.game.layer")

