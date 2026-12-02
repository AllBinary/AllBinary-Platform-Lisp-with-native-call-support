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
;;;; package org.allbinary.game.input.mapping.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass InputMappingEventListenerInterface (JObject)
  ())

(defun InputMappingEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'InputMappingEventListenerInterface)))
    (InputMappingEventListenerInterface.jinit_0 this)
    this))

(defun InputMappingEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onInputMappingEvent_1) (defgeneric jm_onInputMappingEvent_1 (this p1)))
(defmethod jm_onInputMappingEvent_1 ((this InputMappingEventListenerInterface) _inputMappingEvent)
  (declare (ignorable this _inputMappingEvent))
  (error (JR.newException "AbstractMethodError" "onInputMappingEvent")))
(JR.inheritStatics "InputMappingEventListenerInterface" "EventListenerInterface")


(JR.classPackage "InputMappingEventListenerInterface" "org.allbinary.game.input.mapping.event")

