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
;;;; package org.allbinary.logic.communication.log.config.type

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LogConfigTypes (JObject)
  ())

(defvar LogConfigTypes.jcell_LOGGING :jnone)
(defun LogConfigTypes.jstatic_LOGGING ()
  (when (eq LogConfigTypes.jcell_LOGGING :jnone) (setf LogConfigTypes.jcell_LOGGING (BasicArrayListD.jnew_0)))
  LogConfigTypes.jcell_LOGGING)
(defun (setf LogConfigTypes.jstatic_LOGGING) (value) (setf LogConfigTypes.jcell_LOGGING value))

    
(defun LogConfigTypes.jnew_0 ()
  (let ((this (make-instance 'LogConfigTypes)))
    (LogConfigTypes.jinit_0 this)
    this))

(defun LogConfigTypes.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "LogConfigTypes" "org.allbinary.logic.communication.log.config.type")

