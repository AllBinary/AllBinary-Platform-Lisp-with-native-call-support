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
;;;; package org.allbinary.graphics

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ResizableEmptyListener (JObject)
  ())

(defun ResizableEmptyListener.jnew_0 ()
  (let ((this (make-instance 'ResizableEmptyListener)))
    (ResizableEmptyListener.jinit_0 this)
    this))

(defun ResizableEmptyListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onResizable_1) (defgeneric jm_onResizable_1 (this p1)))
(defmethod jm_onResizable_1 ((this ResizableEmptyListener) _isResizable)
  (declare (ignorable this _isResizable))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "ResizableEmptyListener" "ResizableListenerInterface")


(JR.classPackage "ResizableEmptyListener" "org.allbinary.graphics")

