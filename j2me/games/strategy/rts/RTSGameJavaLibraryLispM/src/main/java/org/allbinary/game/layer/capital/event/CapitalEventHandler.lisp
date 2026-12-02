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
;;;; package org.allbinary.game.layer.capital.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass CapitalEventHandler (BasicEventHandler)
  ())

    
(defun CapitalEventHandler.jnew_0 ()
  (let ((this (make-instance 'CapitalEventHandler)))
    (CapitalEventHandler.jinit_0 this)
    this))

(defun CapitalEventHandler.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this CapitalEventHandler) _eventObject _eventListenerInterface)
  (declare (ignorable this _eventObject _eventListenerInterface))
  (let (_capitalEventListenerInterface)
  (declare (ignorable _capitalEventListenerInterface))
    (block jreturn
        (setf _capitalEventListenerInterface _eventListenerInterface)
        (jm_onCapitalChangeEvent_1 _capitalEventListenerInterface _eventObject))))
(JR.inheritStatics "CapitalEventHandler" "BasicEventHandler")


(JR.classPackage "CapitalEventHandler" "org.allbinary.game.layer.capital.event")

