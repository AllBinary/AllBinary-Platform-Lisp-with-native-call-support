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
;;;; package org.allbinary.logic.io

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AbFileLocalInputStream (AbFileInputStream)
  ())

    
(defun AbFileLocalInputStream.jnew_1 (_file)
  (declare (ignorable _file))
  (let ((this (make-instance 'AbFileLocalInputStream)))
    (AbFileLocalInputStream.jinit_1 this _file)
    this))

(defun AbFileLocalInputStream.jinit_1 (this _file)
  (declare (ignorable this _file))
  (let ()
    (block jreturn
        (progn (JR.superInit "AbFileInputStream" 1 this (jm_getPath_0 (AbFileNativeUtil.jm_get_1 _file))) nil)))
  this)
(JR.inheritStatics "AbFileLocalInputStream" "AbFileInputStream")


(JR.classPackage "AbFileLocalInputStream" "org.allbinary.logic.io")

