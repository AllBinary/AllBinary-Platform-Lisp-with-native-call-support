;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SensorActionFactory (JObject)
  ((f_ATTACK :initform nil)
   (f_EVADE :initform nil)))

(defvar SensorActionFactory.jcell_instance :jnone)
(defun SensorActionFactory.jstatic_instance ()
  (when (eq SensorActionFactory.jcell_instance :jnone) (setf SensorActionFactory.jcell_instance (SensorActionFactory.jnew_0)))
  SensorActionFactory.jcell_instance)
(defun (setf SensorActionFactory.jstatic_instance) (value) (setf SensorActionFactory.jcell_instance value))

    
(defun SensorActionFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (SensorActionFactory.jstatic_instance)))))

    
(defun SensorActionFactory.jnew_0 ()
  (let ((this (make-instance 'SensorActionFactory)))
    (SensorActionFactory.jinit_0 this)
    this))

(defun SensorActionFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_ATTACK) (SensorAction.jnew_1 "Attack"))
    (setf (slot-value this 'f_EVADE) (SensorAction.jnew_1 "Evade"))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "SensorActionFactory" "org.allbinary.game.layer")

