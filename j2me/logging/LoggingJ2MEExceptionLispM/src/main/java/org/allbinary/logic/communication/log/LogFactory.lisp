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
;;;; package org.allbinary.logic.communication.log

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;ActualPlatform
(defclass LogFactory (JObject)
  ())

(defvar LogFactory.jcell_LOG :jnone)
(defun LogFactory.jstatic_LOG ()
  (when (eq LogFactory.jcell_LOG :jnone) (setf LogFactory.jcell_LOG (Log.jnew_4 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))
  LogFactory.jcell_LOG)
(defun (setf LogFactory.jstatic_LOG) (value) (setf LogFactory.jcell_LOG value))

(defun LogFactory.jnew_0 ()
  (let ((this (make-instance 'LogFactory)))
    (LogFactory.jinit_0 this)
    this))

(defun LogFactory.jinit_0 (this)
  this)

    
(defun LogFactory.jm_getInstanceD_0 ()
  (let (_stringUtil _nullUtil)
  (declare (ignorable _stringUtil _nullUtil))
    (block jreturn
        (setf _stringUtil (StringUtil.jm_getInstance_0))
        (setf _nullUtil (NullUtil.jm_getInstance_0))
        (return-from jreturn (Log.jnew_4 (slot-value _stringUtil 'f_EMPTY_STRING) (slot-value _nullUtil 'f_NULL_OBJECT) (slot-value _stringUtil 'f_EMPTY_STRING) (slot-value _nullUtil 'f_NULL_OBJECT))))))

    
(defun LogFactory.jm_getInstance_4 (_specialMessage _anyType _functionName _exception)
  (declare (ignorable _specialMessage _anyType _functionName _exception))
  (let ()
    (block jreturn
        (return-from jreturn (Log.jnew_4 _specialMessage _anyType _functionName _exception)))))

    
(defun LogFactory.jm_getInstanceF_3 (_specialMessage _anyType _functionName)
  (declare (ignorable _specialMessage _anyType _functionName))
  (let ()
    (block jreturn
        (return-from jreturn (LogFactory.jstatic_LOG)))))


(JR.classPackage "LogFactory" "org.allbinary.logic.communication.log")

