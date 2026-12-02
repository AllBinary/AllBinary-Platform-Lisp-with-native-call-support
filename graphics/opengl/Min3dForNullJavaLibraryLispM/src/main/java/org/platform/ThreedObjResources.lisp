;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.platform

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ThreedObjResources (JObject)
  ((f_hashtable :initform nil)))

(defvar ThreedObjResources.jcell_instance :jnone)
(defun ThreedObjResources.jstatic_instance ()
  (when (eq ThreedObjResources.jcell_instance :jnone) (setf ThreedObjResources.jcell_instance (ThreedObjResources.jnew_0)))
  ThreedObjResources.jcell_instance)
(defun (setf ThreedObjResources.jstatic_instance) (value) (setf ThreedObjResources.jcell_instance value))

(defun ThreedObjResources.jnew_0 ()
  (let ((this (make-instance 'ThreedObjResources)))
    (ThreedObjResources.jinit_0 this)
    this))

(defun ThreedObjResources.jinit_0 (this)
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
  this)

    
(defun ThreedObjResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ThreedObjResources.jstatic_instance)))))

    
(unless (fboundp 'jm_get_1) (defgeneric jm_get_1 (this p1)))
(defmethod jm_get_1 ((this ThreedObjResources) _resourceName)
  (declare (ignorable this _resourceName))
  (let (_resourceName2)
  (declare (ignorable _resourceName2))
    (block jreturn
        (setf _resourceName2 (jm_get_1 (slot-value this 'f_hashtable) _resourceName))
        (if (not (null _resourceName2))
            (progn
            (return-from jreturn _resourceName2)))
        (return-from jreturn _resourceName))))


(JR.classPackage "ThreedObjResources" "org.platform")

