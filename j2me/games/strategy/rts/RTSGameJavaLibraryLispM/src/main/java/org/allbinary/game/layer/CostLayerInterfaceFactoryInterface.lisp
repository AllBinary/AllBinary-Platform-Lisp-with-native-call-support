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

(defclass CostLayerInterfaceFactoryInterface (JObject)
  ())

(defun CostLayerInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'CostLayerInterfaceFactoryInterface)))
    (CostLayerInterfaceFactoryInterface.jinit_0 this)
    this))

(defun CostLayerInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getCost_0) (defgeneric jm_getCost_0 (this)))
(defmethod jm_getCost_0 ((this CostLayerInterfaceFactoryInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getCost")))
(JR.inheritStatics "CostLayerInterfaceFactoryInterface" "LayerInterfaceFactoryInterface")


(JR.classPackage "CostLayerInterfaceFactoryInterface" "org.allbinary.game.layer")

