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
;;;; package org.allbinary.logic.util.cache

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PoolInterface (JObject)
  ())

(defun PoolInterface.jnew_0 ()
  (let ((this (make-instance 'PoolInterface)))
    (PoolInterface.jinit_0 this)
    this))

(defun PoolInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_remove_1) (defgeneric jm_remove_1 (this p1)))
(defmethod jm_remove_1 ((this PoolInterface) _key)
  (declare (ignorable this _key))
  (error (JR.newException "AbstractMethodError" "remove")))
(JR.inheritStatics "PoolInterface" "CacheInterface")


(JR.classPackage "PoolInterface" "org.allbinary.logic.util.cache")

