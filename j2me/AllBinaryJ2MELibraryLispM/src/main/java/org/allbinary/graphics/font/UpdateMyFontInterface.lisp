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
;;;; package org.allbinary.graphics.font

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass UpdateMyFontInterface (JObject)
  ())

(defun UpdateMyFontInterface.jnew_0 ()
  (let ((this (make-instance 'UpdateMyFontInterface)))
    (UpdateMyFontInterface.jinit_0 this)
    this))

(defun UpdateMyFontInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this UpdateMyFontInterface) _graphics)
  (declare (ignorable this _graphics))
  (error (JR.newException "AbstractMethodError" "updateMeasurement")))


(JR.classPackage "UpdateMyFontInterface" "org.allbinary.graphics.font")

