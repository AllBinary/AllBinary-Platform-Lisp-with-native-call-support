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
;;;; package org.allbinary.game.layer.drop

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass DropLayerInterface (JObject)
  ())

(defun DropLayerInterface.jnew_0 ()
  (let ((this (make-instance 'DropLayerInterface)))
    (DropLayerInterface.jinit_0 this)
    this))

(defun DropLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getDroppedLayer_0) (defgeneric jm_getDroppedLayer_0 (this)))
(defmethod jm_getDroppedLayer_0 ((this DropLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getDroppedLayer")))
(JR.inheritStatics "DropLayerInterface" "LayerInterface")


(JR.classPackage "DropLayerInterface" "org.allbinary.game.layer.drop")

