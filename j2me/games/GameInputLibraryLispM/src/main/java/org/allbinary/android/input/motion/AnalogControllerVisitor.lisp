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
;;;; package org.allbinary.android.input.motion

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AnalogControllerVisitor (JObject)
  ())

(defun AnalogControllerVisitor.jnew_0 ()
  (let ((this (make-instance 'AnalogControllerVisitor)))
    (AnalogControllerVisitor.jinit_0 this)
    this))

(defun AnalogControllerVisitor.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_2) (defgeneric jm_process_2 (this p1 p2)))
(defmethod jm_process_2 ((this AnalogControllerVisitor) _allbinaryLayerManager _analogLocationInputProcessor)
  (declare (ignorable this _allbinaryLayerManager _analogLocationInputProcessor))
  (let ()
    (block jreturn nil)))


(JR.classPackage "AnalogControllerVisitor" "org.allbinary.android.input.motion")

