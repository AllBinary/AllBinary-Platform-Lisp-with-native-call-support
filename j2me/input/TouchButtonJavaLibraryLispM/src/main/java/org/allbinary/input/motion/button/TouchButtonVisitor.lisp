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

(defclass TouchButtonVisitor (JObject)
  ())

(defun TouchButtonVisitor.jnew_0 ()
  (let ((this (make-instance 'TouchButtonVisitor)))
    (TouchButtonVisitor.jinit_0 this)
    this))

(defun TouchButtonVisitor.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this TouchButtonVisitor) _touchButtonInput _string)
  (declare (ignorable this _touchButtonInput _string))
  (let ()
    (block jreturn nil)))


(JR.classPackage "TouchButtonVisitor" "org.allbinary.input.motion.button")

