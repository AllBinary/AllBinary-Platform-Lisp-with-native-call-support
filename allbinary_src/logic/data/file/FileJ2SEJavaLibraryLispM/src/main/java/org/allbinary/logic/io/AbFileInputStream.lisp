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

(defclass AbFileInputStream (FileInputStream)
  ())

    
(defun AbFileInputStream.jnew_1 (_name)
  (declare (ignorable _name))
  (let ((this (make-instance 'AbFileInputStream)))
    (AbFileInputStream.jinit_1 this _name)
    this))

(defun AbFileInputStream.jinit_1 (this _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (progn (JR.superInit "FileInputStream" 1 this _name) nil)))
  this)

    
(defun AbFileInputStream.jm_createFromAbFile_1 (_file)
  (declare (ignorable _file))
  (let ()
    (block jreturn
        (return-from jreturn (AbFileInputStream.jnew_1 (jm_getPath_0 (AbFileNativeUtil.jm_get_1 _file)))))))

    
(defun AbFileInputStream.jm_createFromFile_1 (_file)
  (declare (ignorable _file))
  (let ()
    (block jreturn
        (return-from jreturn (AbFileInputStream.jnew_1 (jm_getPath_0 _file))))))
(JR.inheritStatics "AbFileInputStream" "FileInputStream")


(JR.classPackage "AbFileInputStream" "org.allbinary.logic.io")

