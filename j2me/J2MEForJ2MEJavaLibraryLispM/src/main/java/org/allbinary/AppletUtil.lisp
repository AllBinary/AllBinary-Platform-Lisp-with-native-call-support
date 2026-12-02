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

(defclass AppletUtil (JObject)
  ())

    
(defun AppletUtil.jnew_0 ()
  (let ((this (make-instance 'AppletUtil)))
    (AppletUtil.jinit_0 this)
    this))

(defun AppletUtil.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(defun AppletUtil.jm_isAppletLoader_1 (_anyType)
  (declare (ignorable _anyType))
  (let ()
    (block jreturn
        (return-from jreturn nil))))


(JR.classPackage "AppletUtil" "org.allbinary")

