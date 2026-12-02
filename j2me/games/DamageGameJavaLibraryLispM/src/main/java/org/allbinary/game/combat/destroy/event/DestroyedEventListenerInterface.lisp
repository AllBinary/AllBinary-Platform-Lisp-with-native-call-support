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
;;;; package org.allbinary.game.combat.destroy.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass DestroyedEventListenerInterface (JObject)
  ())

(defun DestroyedEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'DestroyedEventListenerInterface)))
    (DestroyedEventListenerInterface.jinit_0 this)
    this))

(defun DestroyedEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onDestroyed_1) (defgeneric jm_onDestroyed_1 (this p1)))
(defmethod jm_onDestroyed_1 ((this DestroyedEventListenerInterface) _destroyedEvent)
  (declare (ignorable this _destroyedEvent))
  (error (JR.newException "AbstractMethodError" "onDestroyed")))
(JR.inheritStatics "DestroyedEventListenerInterface" "EventListenerInterface")


(JR.classPackage "DestroyedEventListenerInterface" "org.allbinary.game.combat.destroy.event")

