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
;;;; package org.allbinary.graphics.paint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ProcessPaintable (Paintable)
  ())

(defun ProcessPaintable.jnew_0 ()
  (let ((this (make-instance 'ProcessPaintable)))
    (ProcessPaintable.jinit_0 this)
    this))

(defun ProcessPaintable.jinit_0 (this)
  (JR.superInit "Paintable" 0 this)
  this)

    
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this ProcessPaintable))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "ProcessPaintable" "Paintable")


(JR.classPackage "ProcessPaintable" "org.allbinary.graphics.paint")

