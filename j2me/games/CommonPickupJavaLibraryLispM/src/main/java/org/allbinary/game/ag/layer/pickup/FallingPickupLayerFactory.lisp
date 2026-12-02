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
;;;; package org.allbinary.game.ag.layer.pickup

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass FallingPickupLayerFactory (JObject)
  ())

(defun FallingPickupLayerFactory.jnew_0 ()
  (let ((this (make-instance 'FallingPickupLayerFactory)))
    (FallingPickupLayerFactory.jinit_0 this)
    this))

(defun FallingPickupLayerFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (defgeneric jm_getInstance_0 (this)))
(defmethod jm_getInstance_0 ((this FallingPickupLayerFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (FallingPickupLayer.jnew_1 (RemoteInfo.jstatic_REMOTE_INFO))))))
(JR.inheritStatics "FallingPickupLayerFactory" "AllBinaryLayerFactoryInterface")


(JR.classPackage "FallingPickupLayerFactory" "org.allbinary.game.ag.layer.pickup")

