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
;;;; package org.eclipse.swt.widgets

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass EclipseDisplay (JObject)
  ())

(defun EclipseDisplay.jnew_0 ()
  (let ((this (make-instance 'EclipseDisplay)))
    (EclipseDisplay.jinit_0 this)
    this))

(defun EclipseDisplay.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_sleep_0) (defgeneric jm_sleep_0 (this)))
(defmethod jm_sleep_0 ((this EclipseDisplay))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))


(JR.classPackage "EclipseDisplay" "org.eclipse.swt.widgets")

