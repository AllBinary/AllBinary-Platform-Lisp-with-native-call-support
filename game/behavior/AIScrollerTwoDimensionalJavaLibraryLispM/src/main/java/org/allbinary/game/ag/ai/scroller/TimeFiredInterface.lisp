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
;;;; package org.allbinary.game.ag.ai.scroller

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TimeFiredInterface (JObject)
  ())

(defun TimeFiredInterface.jnew_0 ()
  (let ((this (make-instance 'TimeFiredInterface)))
    (TimeFiredInterface.jinit_0 this)
    this))

(defun TimeFiredInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getLastFireTime_0) (defgeneric jm_getLastFireTime_0 (this)))
(defmethod jm_getLastFireTime_0 ((this TimeFiredInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getLastFireTime")))


(JR.classPackage "TimeFiredInterface" "org.allbinary.game.ag.ai.scroller")

