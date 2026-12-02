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
;;;; package org.allbinary.input.motion.button

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TouchButtonsPaintableFactory (JObject)
  ())

(defun TouchButtonsPaintableFactory.jnew_0 ()
  (let ((this (make-instance 'TouchButtonsPaintableFactory)))
    (TouchButtonsPaintableFactory.jinit_0 this)
    this))

(defun TouchButtonsPaintableFactory.jinit_0 (this)
  this)

    
(defun TouchButtonsPaintableFactory.jm_getInstance_1 (_basicColor)
  (declare (ignorable _basicColor))
  (let ()
    (block jreturn
        (return-from jreturn (TouchButtonsPaintable.jnew_1 _basicColor)))))


(JR.classPackage "TouchButtonsPaintableFactory" "org.allbinary.input.motion.button")

