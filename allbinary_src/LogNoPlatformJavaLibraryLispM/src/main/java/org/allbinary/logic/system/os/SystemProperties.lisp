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
;;;; package org.allbinary.logic.system.os

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;NoPlatform
(defclass SystemProperties (JObject)
  ())

(defvar SystemProperties.jcell_instance :jnone)
(defun SystemProperties.jstatic_instance ()
  (when (eq SystemProperties.jcell_instance :jnone) (setf SystemProperties.jcell_instance (SystemProperties.jnew_0)))
  SystemProperties.jcell_instance)
(defun (setf SystemProperties.jstatic_instance) (value) (setf SystemProperties.jcell_instance value))

    
(defun SystemProperties.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (SystemProperties.jstatic_instance)))))

    
(defun SystemProperties.jnew_0 ()
  (let ((this (make-instance 'SystemProperties)))
    (SystemProperties.jinit_0 this)
    this))

(defun SystemProperties.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this SystemProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getArch_0) (defgeneric jm_getArch_0 (this)))
(defmethod jm_getArch_0 ((this SystemProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getVersion_0) (defgeneric jm_getVersion_0 (this)))
(defmethod jm_getVersion_0 ((this SystemProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getUserHomePath_0) (defgeneric jm_getUserHomePath_0 (this)))
(defmethod jm_getUserHomePath_0 ((this SystemProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "SystemProperties" "org.allbinary.logic.system.os")

