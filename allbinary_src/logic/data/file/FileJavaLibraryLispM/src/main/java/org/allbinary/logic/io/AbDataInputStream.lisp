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

(defclass AbDataInputStream (DataInputStream)
  ())

    
(defun AbDataInputStream.jnew_1 (_out)
  (declare (ignorable _out))
  (let ((this (make-instance 'AbDataInputStream)))
    (AbDataInputStream.jinit_1 this _out)
    this))

(defun AbDataInputStream.jinit_1 (this _out)
  (declare (ignorable this _out))
  (let ()
    (block jreturn
        (progn (JR.superInit "DataInputStream" 1 this _out) nil)))
  this)
(JR.inheritStatics "AbDataInputStream" "DataInputStream")


(JR.classPackage "AbDataInputStream" "org.allbinary.logic.io")

