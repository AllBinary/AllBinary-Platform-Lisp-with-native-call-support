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
;;;; package org.allbinary.input.motion.button

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TouchButtonGenericActionResource (TouchButtonResource)
  ())

(defvar TouchButtonGenericActionResource.jcell_instance :jnone)
(defun TouchButtonGenericActionResource.jstatic_instance ()
  (when (eq TouchButtonGenericActionResource.jcell_instance :jnone) (setf TouchButtonGenericActionResource.jcell_instance (TouchButtonGenericActionResource.jnew_0)))
  TouchButtonGenericActionResource.jcell_instance)
(defun (setf TouchButtonGenericActionResource.jstatic_instance) (value) (setf TouchButtonGenericActionResource.jcell_instance value))

    
(defun TouchButtonGenericActionResource.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TouchButtonGenericActionResource.jstatic_instance)))))

    
(defun TouchButtonGenericActionResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonGenericActionResource)))
    (TouchButtonGenericActionResource.jinit_0 this)
    this))

(defun TouchButtonGenericActionResource.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_generic_action_64_by_64.png" "/touch_button_generic_action_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonGenericActionResource" "TouchButtonResource")


(JR.classPackage "TouchButtonGenericActionResource" "org.allbinary.input.motion.button")

