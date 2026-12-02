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
;;;; package org.allbinary.game.midlet

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LicenseCheckRunnableFactory (JObject)
  ())

(defun LicenseCheckRunnableFactory.jnew_0 ()
  (let ((this (make-instance 'LicenseCheckRunnableFactory)))
    (LicenseCheckRunnableFactory.jinit_0 this)
    this))

(defun LicenseCheckRunnableFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this LicenseCheckRunnableFactory) _specialDemoGameMidlet)
  (declare (ignorable this _specialDemoGameMidlet))
  (let ()
    (block jreturn
        (return-from jreturn (NullABRunnable.jm_getInstance_0)))))


(JR.classPackage "LicenseCheckRunnableFactory" "org.allbinary.game.midlet")

