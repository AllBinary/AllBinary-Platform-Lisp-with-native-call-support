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

(defclass TechEventHandler (BasicEventHandler)
  ())

(defvar TechEventHandler.jcell_eventHandler :jnone)
(defun TechEventHandler.jstatic_eventHandler ()
  (when (eq TechEventHandler.jcell_eventHandler :jnone) (setf TechEventHandler.jcell_eventHandler (TechEventHandler.jnew_0)))
  TechEventHandler.jcell_eventHandler)
(defun (setf TechEventHandler.jstatic_eventHandler) (value) (setf TechEventHandler.jcell_eventHandler value))

    
(defun TechEventHandler.jnew_0 ()
  (let ((this (make-instance 'TechEventHandler)))
    (TechEventHandler.jinit_0 this)
    this))

(defun TechEventHandler.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(defun TechEventHandler.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TechEventHandler.jstatic_eventHandler)))))

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this TechEventHandler) _eventObject _eventListenerInterface)
  (declare (ignorable this _eventObject _eventListenerInterface))
  (let (_techEventListenerInterface)
  (declare (ignorable _techEventListenerInterface))
    (block jreturn
        (setf _techEventListenerInterface _eventListenerInterface)
        (jm_onTechEvent_1 _techEventListenerInterface _eventObject))))
(JR.inheritStatics "TechEventHandler" "BasicEventHandler")


(JR.classPackage "TechEventHandler" "org.allbinary.game.rts.technology.event")

