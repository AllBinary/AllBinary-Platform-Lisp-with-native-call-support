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
;;;; package org.allbinary.init

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass UpdateInterface (JObject)
  ())

(defun UpdateInterface.jnew_0 ()
  (let ((this (make-instance 'UpdateInterface)))
    (UpdateInterface.jinit_0 this)
    this))

(defun UpdateInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this UpdateInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "update")))


(JR.classPackage "UpdateInterface" "org.allbinary.init")

