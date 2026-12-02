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

(defclass TopToBottomImageAnimationFactory (BaseImageAnimationFactory)
  ())

    
(defun TopToBottomImageAnimationFactory.jnew_3 (_image _sequenceArray _animationBehaviorFactory)
  (declare (ignorable _image _sequenceArray _animationBehaviorFactory))
  (let ((this (make-instance 'TopToBottomImageAnimationFactory)))
    (TopToBottomImageAnimationFactory.jinit_3 this _image _sequenceArray _animationBehaviorFactory)
    this))

(defun TopToBottomImageAnimationFactory.jinit_3 (this _image _sequenceArray _animationBehaviorFactory)
  (declare (ignorable this _image _sequenceArray _animationBehaviorFactory))
  (let ()
    (block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this _image _sequenceArray (jm_getWidth_0 _image) (jm_getHeight_0 _image) 0 0 _animationBehaviorFactory) nil)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this TopToBottomImageAnimationFactory) _instanceId)
  (declare (ignorable this _instanceId))
  (let (_scaledImage)
  (declare (ignorable _scaledImage))
    (block jreturn
        (setf _scaledImage (jm_createImage_5 (slot-value this 'f_animationFactoryImageScaleUtil) (jm_getImage_0 this) (slot-value (slot-value this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (slot-value this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (slot-value this 'f_scaleProperties) 'f_scaleWidth) (slot-value (slot-value this 'f_scaleProperties) 'f_scaleHeight)))
        (return-from jreturn (TopToBottomImageAnimation.jnew_3 _scaledImage (jm_getSequenceArray_0 this) (jm_getOrCreateInstance_0 (slot-value this 'f_animationBehaviorFactory)))))))
(JR.inheritStatics "TopToBottomImageAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "TopToBottomImageAnimationFactory" "org.allbinary.animation.image")

