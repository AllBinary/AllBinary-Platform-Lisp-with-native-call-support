;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.rts.technology.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TechEventListenerInterface (JObject)
  ())

(defun TechEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'TechEventListenerInterface)))
    (TechEventListenerInterface.jinit_0 this)
    this))

(defun TechEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onTechEvent_1) (defgeneric jm_onTechEvent_1 (this p1)))
(defmethod jm_onTechEvent_1 ((this TechEventListenerInterface) _event)
  (declare (ignorable this _event))
  (error (JR.newException "AbstractMethodError" "onTechEvent")))
(JR.inheritStatics "TechEventListenerInterface" "EventListenerInterface")


(JR.classPackage "TechEventListenerInterface" "org.allbinary.game.rts.technology.event")

