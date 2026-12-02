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
;;;; package org.allbinary

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AvianUtil (JObject)
  ())

(defun AvianUtil.jnew_0 ()
  (let ((this (make-instance 'AvianUtil)))
    (AvianUtil.jinit_0 this)
    this))

(defun AvianUtil.jinit_0 (this)
  this)

    
(defun AvianUtil.jm_isAvian_0 ()
  (let ()
    (block jreturn
        (return-from jreturn nil))))


(JR.classPackage "AvianUtil" "org.allbinary")

