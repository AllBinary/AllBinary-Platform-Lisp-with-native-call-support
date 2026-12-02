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

(defclass TouchButtonStrafeRightResource (TouchButtonResource)
  ())

(defvar TouchButtonStrafeRightResource.jcell_instance :jnone)
(defun TouchButtonStrafeRightResource.jstatic_instance ()
  (when (eq TouchButtonStrafeRightResource.jcell_instance :jnone) (setf TouchButtonStrafeRightResource.jcell_instance (TouchButtonStrafeRightResource.jnew_0)))
  TouchButtonStrafeRightResource.jcell_instance)
(defun (setf TouchButtonStrafeRightResource.jstatic_instance) (value) (setf TouchButtonStrafeRightResource.jcell_instance value))

    
(defun TouchButtonStrafeRightResource.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TouchButtonStrafeRightResource.jstatic_instance)))))

    
(defun TouchButtonStrafeRightResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonStrafeRightResource)))
    (TouchButtonStrafeRightResource.jinit_0 this)
    this))

(defun TouchButtonStrafeRightResource.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_strafe_right_arrow_64_by_64.png" "/touch_button_strafe_right_arrow_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonStrafeRightResource" "TouchButtonResource")


(JR.classPackage "TouchButtonStrafeRightResource" "org.allbinary.input.motion.button")

