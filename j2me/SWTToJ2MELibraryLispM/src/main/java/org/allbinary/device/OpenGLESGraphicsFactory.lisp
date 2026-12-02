;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.device

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLESGraphicsFactory (JObject)
  ())

(defun OpenGLESGraphicsFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLESGraphicsFactory)))
    (OpenGLESGraphicsFactory.jinit_0 this)
    this))

(defun OpenGLESGraphicsFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getOpenGLESGraphicsInstance_0) (defgeneric jm_getOpenGLESGraphicsInstance_0 (this)))
(defmethod jm_getOpenGLESGraphicsInstance_0 ((this OpenGLESGraphicsFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))


(JR.classPackage "OpenGLESGraphicsFactory" "org.allbinary.device")

