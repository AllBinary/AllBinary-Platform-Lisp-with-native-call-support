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
;;;; package org.allbinary

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AndroidUtil (JObject)
  ())

    
(defun AndroidUtil.jnew_0 ()
  (let ((this (make-instance 'AndroidUtil)))
    (AndroidUtil.jinit_0 this)
    this))

(defun AndroidUtil.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(defun AndroidUtil.jm_isMemoryRestrictive_0 ()
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(defun AndroidUtil.jm_isAndroid_0 ()
  (let ()
    (block jreturn
        (return-from jreturn nil))))


(JR.classPackage "AndroidUtil" "org.allbinary")

