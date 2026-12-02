;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.animation

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ShapeType (JObject)
  ((f_name :initform nil)))

    
(defun ShapeType.jnew_1 (_name)
  (declare (ignorable _name))
  (let ((this (make-instance 'ShapeType)))
    (ShapeType.jinit_1 this _name)
    this))

(defun ShapeType.jinit_1 (this _name)
  (declare (ignorable this _name))
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_name) _name)))
  this)

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this ShapeType))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_name)))))


(JR.classPackage "ShapeType" "org.allbinary.animation")

