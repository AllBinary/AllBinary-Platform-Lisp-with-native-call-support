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
;;;; package org.allbinary.game.gd.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDLazyResources (JObject)
  ((f_imageResourceWidthArray :initform nil)
   (f_imageResourceHeightArray :initform nil)
   (f_requiredResourcesBeforeLoadingArray :initform nil)))

(defvar GDLazyResources.jcell_instance :jnone)
(defun GDLazyResources.jstatic_instance ()
  (when (eq GDLazyResources.jcell_instance :jnone) (setf GDLazyResources.jcell_instance (GDLazyResources.jnew_0)))
  GDLazyResources.jcell_instance)
(defun (setf GDLazyResources.jstatic_instance) (value) (setf GDLazyResources.jcell_instance value))

(defun GDLazyResources.jnew_0 ()
  (let ((this (make-instance 'GDLazyResources)))
    (GDLazyResources.jinit_0 this)
    this))

(defun GDLazyResources.jinit_0 (this)
    (setf (slot-value this 'f_imageResourceWidthArray) (vector))
    (setf (slot-value this 'f_imageResourceHeightArray) (vector))
    (setf (slot-value this 'f_requiredResourcesBeforeLoadingArray) (vector))
  this)

    
(defun GDLazyResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GDLazyResources.jstatic_instance)))))


(JR.classPackage "GDLazyResources" "org.allbinary.game.gd.resource")

