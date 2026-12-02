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
;;;; package org.allbinary.animation.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass FeatureResourceAnimationInterfaceFactoryInterface (JObject)
  ())

(defun FeatureResourceAnimationInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'FeatureResourceAnimationInterfaceFactoryInterface)))
    (FeatureResourceAnimationInterfaceFactoryInterface.jinit_0 this)
    this))

(defun FeatureResourceAnimationInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getHashtable_0) (defgeneric jm_getHashtable_0 (this)))
(defmethod jm_getHashtable_0 ((this FeatureResourceAnimationInterfaceFactoryInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getHashtable")))
(JR.inheritStatics "FeatureResourceAnimationInterfaceFactoryInterface" "ResourceAnimationInterfaceFactoryInterface")
(JR.inheritStatics "FeatureResourceAnimationInterfaceFactoryInterface" "RectangleResourceFactoryInterface")
(JR.inheritStatics "FeatureResourceAnimationInterfaceFactoryInterface" "GameFeatureControlledInterface")


(JR.classPackage "FeatureResourceAnimationInterfaceFactoryInterface" "org.allbinary.animation.resource")

