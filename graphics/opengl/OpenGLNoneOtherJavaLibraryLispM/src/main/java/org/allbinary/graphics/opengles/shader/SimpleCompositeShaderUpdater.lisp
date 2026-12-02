;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.graphics.opengles.shader

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SimpleCompositeShaderUpdater (CompositeShaderUpdater)
  ())

    
(defun SimpleCompositeShaderUpdater.jnew_4 (_uniformBlockArray _uniformArray _attributeArray _attributeHandleArray)
  (declare (ignorable _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray))
  (let ((this (make-instance 'SimpleCompositeShaderUpdater)))
    (SimpleCompositeShaderUpdater.jinit_4 this _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray)
    this))

(defun SimpleCompositeShaderUpdater.jinit_4 (this _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray)
  (declare (ignorable this _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray))
  (let ()
    (block jreturn
        (progn (JR.superInit "CompositeShaderUpdater" 4 this _uniformBlockArray _uniformArray _attributeArray _attributeHandleArray) nil)))
  this)
(JR.inheritStatics "SimpleCompositeShaderUpdater" "CompositeShaderUpdater")


(JR.classPackage "SimpleCompositeShaderUpdater" "org.allbinary.graphics.opengles.shader")

