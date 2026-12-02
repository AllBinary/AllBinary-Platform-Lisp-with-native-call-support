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

(defclass SensorAction (JObject)
  ((f_name :initform nil)))

    
(defun SensorAction.jnew_1 (_name)
  (declare (ignorable _name))
  (let ((this (make-instance 'SensorAction)))
    (SensorAction.jinit_1 this _name)
    this))

(defun SensorAction.jinit_1 (this _name)
  (declare (ignorable this _name))
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_name) _name)))
  this)


(JR.classPackage "SensorAction" "org.allbinary.game.layer")

