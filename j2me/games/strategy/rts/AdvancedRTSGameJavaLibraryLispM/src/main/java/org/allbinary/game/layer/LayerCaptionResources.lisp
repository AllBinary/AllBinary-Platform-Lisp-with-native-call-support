;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LayerCaptionResources (JObject)
  ((f_RESOURCE :initform nil)))

(defvar LayerCaptionResources.jcell_instance :jnone)
(defun LayerCaptionResources.jstatic_instance ()
  (when (eq LayerCaptionResources.jcell_instance :jnone) (setf LayerCaptionResources.jcell_instance (LayerCaptionResources.jnew_0)))
  LayerCaptionResources.jcell_instance)
(defun (setf LayerCaptionResources.jstatic_instance) (value) (setf LayerCaptionResources.jcell_instance value))

    
(defun LayerCaptionResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (LayerCaptionResources.jstatic_instance)))))

    
(defun LayerCaptionResources.jnew_0 ()
  (let ((this (make-instance 'LayerCaptionResources)))
    (LayerCaptionResources.jinit_0 this)
    this))

(defun LayerCaptionResources.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_RESOURCE) "/unit_message_bubbled_box.png")
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "LayerCaptionResources" "org.allbinary.game.layer")

