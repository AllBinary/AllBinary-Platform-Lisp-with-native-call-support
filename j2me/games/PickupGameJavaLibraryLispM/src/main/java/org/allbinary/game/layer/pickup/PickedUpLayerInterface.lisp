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

(defclass PickedUpLayerInterface (JObject)
  ())

(defun PickedUpLayerInterface.jnew_0 ()
  (let ((this (make-instance 'PickedUpLayerInterface)))
    (PickedUpLayerInterface.jinit_0 this)
    this))

(defun PickedUpLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPickedUpLayerInterfaceFactoryInterface_0) (defgeneric jm_getPickedUpLayerInterfaceFactoryInterface_0 (this)))
(defmethod jm_getPickedUpLayerInterfaceFactoryInterface_0 ((this PickedUpLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getPickedUpLayerInterfaceFactoryInterface")))

    
(unless (fboundp 'jm_setPickedUp_0) (defgeneric jm_setPickedUp_0 (this)))
(defmethod jm_setPickedUp_0 ((this PickedUpLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "setPickedUp")))
(JR.inheritStatics "PickedUpLayerInterface" "LayerInterface")


(JR.classPackage "PickedUpLayerInterface" "org.allbinary.game.layer.pickup")

