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
;;;; package org.allbinary.view

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ViewPositionFactory (JObject)
  ())

(defun ViewPositionFactory.jnew_0 ()
  (let ((this (make-instance 'ViewPositionFactory)))
    (ViewPositionFactory.jinit_0 this)
    this))

(defun ViewPositionFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_0) (defgeneric jm_getInstance_0 (this)))
(defmethod jm_getInstance_0 ((this ViewPositionFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (ViewPosition.jm_getInstanceD_0)))))
(JR.inheritStatics "ViewPositionFactory" "ViewPositionFactoryInterface")


(JR.classPackage "ViewPositionFactory" "org.allbinary.view")

