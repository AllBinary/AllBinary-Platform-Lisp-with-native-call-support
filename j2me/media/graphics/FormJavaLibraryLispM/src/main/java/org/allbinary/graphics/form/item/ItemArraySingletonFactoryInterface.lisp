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
;;;; package org.allbinary.graphics.form.item

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ItemArraySingletonFactoryInterface (JObject)
  ())

(defun ItemArraySingletonFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'ItemArraySingletonFactoryInterface)))
    (ItemArraySingletonFactoryInterface.jinit_0 this)
    this))

(defun ItemArraySingletonFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getItems_0) (defgeneric jm_getItems_0 (this)))
(defmethod jm_getItems_0 ((this ItemArraySingletonFactoryInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getItems")))


(JR.classPackage "ItemArraySingletonFactoryInterface" "org.allbinary.graphics.form.item")

