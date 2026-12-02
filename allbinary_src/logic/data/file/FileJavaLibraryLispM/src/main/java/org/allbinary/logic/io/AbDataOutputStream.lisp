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

(defclass AbDataOutputStream (DataOutputStream)
  ())

    
(defun AbDataOutputStream.jnew_1 (_out)
  (declare (ignorable _out))
  (let ((this (make-instance 'AbDataOutputStream)))
    (AbDataOutputStream.jinit_1 this _out)
    this))

(defun AbDataOutputStream.jinit_1 (this _out)
  (declare (ignorable this _out))
  (let ()
    (block jreturn
        (progn (JR.superInit "DataOutputStream" 1 this _out) nil)))
  this)
(JR.inheritStatics "AbDataOutputStream" "DataOutputStream")


(JR.classPackage "AbDataOutputStream" "org.allbinary.logic.io")

