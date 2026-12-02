;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2007 AllBinary 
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
;;;; package org.allbinary.game.input.resource

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TouchButtonDowngradeResource (TouchButtonResource)
  ())

(defvar TouchButtonDowngradeResource.jcell_instance :jnone)
(defun TouchButtonDowngradeResource.jstatic_instance ()
  (when (eq TouchButtonDowngradeResource.jcell_instance :jnone) (setf TouchButtonDowngradeResource.jcell_instance (TouchButtonDowngradeResource.jnew_0)))
  TouchButtonDowngradeResource.jcell_instance)
(defun (setf TouchButtonDowngradeResource.jstatic_instance) (value) (setf TouchButtonDowngradeResource.jcell_instance value))

    
(defun TouchButtonDowngradeResource.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TouchButtonDowngradeResource.jstatic_instance)))))

    
(defun TouchButtonDowngradeResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonDowngradeResource)))
    (TouchButtonDowngradeResource.jinit_0 this)
    this))

(defun TouchButtonDowngradeResource.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_downgrade_64_by_64.png" "/touch_button_downgrade_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonDowngradeResource" "TouchButtonResource")


(JR.classPackage "TouchButtonDowngradeResource" "org.allbinary.game.input.resource")

