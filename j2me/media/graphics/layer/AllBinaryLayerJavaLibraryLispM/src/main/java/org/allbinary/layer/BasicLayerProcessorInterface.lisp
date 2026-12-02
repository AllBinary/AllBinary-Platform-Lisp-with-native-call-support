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
;;;; package org.allbinary.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BasicLayerProcessorInterface (JObject)
  ())

(defun BasicLayerProcessorInterface.jnew_0 ()
  (let ((this (make-instance 'BasicLayerProcessorInterface)))
    (BasicLayerProcessorInterface.jinit_0 this)
    this))

(defun BasicLayerProcessorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_1) (defgeneric jm_process_1 (this p1)))
(defmethod jm_process_1 ((this BasicLayerProcessorInterface) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (error (JR.newException "AbstractMethodError" "process")))


(JR.classPackage "BasicLayerProcessorInterface" "org.allbinary.layer")

