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
;;;; package org.allbinary.graphics.displayable.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass DisplayChangeEvent (AllBinaryEventObject)
  ())

    
(defun DisplayChangeEvent.jnew_1 (_anyType)
  (declare (ignorable _anyType))
  (let ((this (make-instance 'DisplayChangeEvent)))
    (DisplayChangeEvent.jinit_1 this _anyType)
    this))

(defun DisplayChangeEvent.jinit_1 (this _anyType)
  (declare (ignorable this _anyType))
  (let ()
    (block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this _anyType) nil)))
  this)
(JR.inheritStatics "DisplayChangeEvent" "AllBinaryEventObject")


(JR.classPackage "DisplayChangeEvent" "org.allbinary.graphics.displayable.event")

