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

(defclass CapitalEventListenerInterface (JObject)
  ())

(defun CapitalEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'CapitalEventListenerInterface)))
    (CapitalEventListenerInterface.jinit_0 this)
    this))

(defun CapitalEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onCapitalChangeEvent_1) (defgeneric jm_onCapitalChangeEvent_1 (this p1)))
(defmethod jm_onCapitalChangeEvent_1 ((this CapitalEventListenerInterface) _event)
  (declare (ignorable this _event))
  (error (JR.newException "AbstractMethodError" "onCapitalChangeEvent")))
(JR.inheritStatics "CapitalEventListenerInterface" "EventListenerInterface")


(JR.classPackage "CapitalEventListenerInterface" "org.allbinary.game.layer.capital.event")

