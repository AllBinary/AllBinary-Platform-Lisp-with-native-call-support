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

(defclass NoCacheableFactory (JObject)
  ())

    
(defun NoCacheableFactory.jnew_0 ()
  (let ((this (make-instance 'NoCacheableFactory)))
    (NoCacheableFactory.jinit_0 this)
    this))

(defun NoCacheableFactory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this NoCacheableFactory) _key)
  (declare (ignorable this _key))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "Exception" "This Factory Does Not")))))
(JR.inheritStatics "NoCacheableFactory" "CacheableInterfaceFactoryInterface")


(JR.classPackage "NoCacheableFactory" "org.allbinary.logic.util.cache")

