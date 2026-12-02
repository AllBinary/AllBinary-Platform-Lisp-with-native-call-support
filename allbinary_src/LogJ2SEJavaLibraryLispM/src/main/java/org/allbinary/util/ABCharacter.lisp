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

(defclass ABCharacter (JObject)
  ())

(defun ABCharacter.jnew_0 ()
  (let ((this (make-instance 'ABCharacter)))
    (ABCharacter.jinit_0 this)
    this))

(defun ABCharacter.jinit_0 (this)
  this)

    
(defun ABCharacter.jm_toString_1 (_ch)
  (declare (ignorable _ch))
  (let ()
    (block jreturn
        (return-from jreturn (JR.charString _ch)))))


(JR.classPackage "ABCharacter" "org.allbinary.util")

