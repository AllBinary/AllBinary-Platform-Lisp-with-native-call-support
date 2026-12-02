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
;;;; package org.allbinary.util

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ABHashtable (Hashtable)
  ())

    
(defun ABHashtable.jnew_1 (_initialCapacity)
  (declare (ignorable _initialCapacity))
  (let ((this (make-instance 'ABHashtable)))
    (ABHashtable.jinit_1 this _initialCapacity)
    this))

(defun ABHashtable.jinit_1 (this _initialCapacity)
  (declare (ignorable this _initialCapacity))
  (let ()
    (block jreturn
        (progn (JR.superInit "Hashtable" 1 this _initialCapacity) nil)))
  this)

    
(defun ABHashtable.jnew_0 ()
  (let ((this (make-instance 'ABHashtable)))
    (ABHashtable.jinit_0 this)
    this))

(defun ABHashtable.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "Hashtable" 0 this) nil)))
  this)
(JR.inheritStatics "ABHashtable" "Hashtable")


(JR.classPackage "ABHashtable" "org.allbinary.util")

