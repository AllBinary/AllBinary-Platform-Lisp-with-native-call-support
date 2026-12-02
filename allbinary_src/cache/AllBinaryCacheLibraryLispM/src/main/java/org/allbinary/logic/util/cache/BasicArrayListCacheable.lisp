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

(defclass BasicArrayListCacheable (BasicArrayListD)
  ())

(defun BasicArrayListCacheable.jnew_0 ()
  (let ((this (make-instance 'BasicArrayListCacheable)))
    (BasicArrayListCacheable.jinit_0 this)
    this))

(defun BasicArrayListCacheable.jinit_0 (this)
  (JR.superInit "BasicArrayListD" 0 this)
  this)

    
(unless (fboundp 'jm_getKey_0) (defgeneric jm_getKey_0 (this)))
(defmethod jm_getKey_0 ((this BasicArrayListCacheable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))
(JR.inheritStatics "BasicArrayListCacheable" "BasicArrayListD")
(JR.inheritStatics "BasicArrayListCacheable" "CacheableInterface")


(JR.classPackage "BasicArrayListCacheable" "org.allbinary.logic.util.cache")

