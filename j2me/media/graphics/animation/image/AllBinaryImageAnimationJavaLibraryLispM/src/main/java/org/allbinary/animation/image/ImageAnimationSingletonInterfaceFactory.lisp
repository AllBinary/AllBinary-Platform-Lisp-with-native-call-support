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
;;;; package org.allbinary.animation.image

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ImageAnimationSingletonInterfaceFactory (SingletonAnimationInterfaceFactory)
  ())

    
(defun ImageAnimationSingletonInterfaceFactory.jnew_3 (_animationInterface _width _height)
  (declare (ignorable _animationInterface _width _height))
  (let ((this (make-instance 'ImageAnimationSingletonInterfaceFactory)))
    (ImageAnimationSingletonInterfaceFactory.jinit_3 this _animationInterface _width _height)
    this))

(defun ImageAnimationSingletonInterfaceFactory.jinit_3 (this _animationInterface _width _height)
  (declare (ignorable this _animationInterface _width _height))
  (let ()
    (block jreturn
        (progn (JR.superInit "SingletonAnimationInterfaceFactory" 1 this (ImageAnimation.jnew_2 (jm_getInstanceWH_3 (AnimationFrameToImageUtil.jm_getInstance_0) _width _height _animationInterface) (AnimationBehavior.jm_getInstance_0))) nil)))
  this)
(JR.inheritStatics "ImageAnimationSingletonInterfaceFactory" "SingletonAnimationInterfaceFactory")


(JR.classPackage "ImageAnimationSingletonInterfaceFactory" "org.allbinary.animation.image")

