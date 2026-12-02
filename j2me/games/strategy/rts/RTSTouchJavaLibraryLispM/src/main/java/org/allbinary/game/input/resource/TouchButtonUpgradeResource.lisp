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

(defclass TouchButtonUpgradeResource (TouchButtonResource)
  ())

(defvar TouchButtonUpgradeResource.jcell_instance :jnone)
(defun TouchButtonUpgradeResource.jstatic_instance ()
  (when (eq TouchButtonUpgradeResource.jcell_instance :jnone) (setf TouchButtonUpgradeResource.jcell_instance (TouchButtonUpgradeResource.jnew_0)))
  TouchButtonUpgradeResource.jcell_instance)
(defun (setf TouchButtonUpgradeResource.jstatic_instance) (value) (setf TouchButtonUpgradeResource.jcell_instance value))

    
(defun TouchButtonUpgradeResource.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TouchButtonUpgradeResource.jstatic_instance)))))

    
(defun TouchButtonUpgradeResource.jnew_0 ()
  (let ((this (make-instance 'TouchButtonUpgradeResource)))
    (TouchButtonUpgradeResource.jinit_0 this)
    this))

(defun TouchButtonUpgradeResource.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "TouchButtonResource" 2 this "/touch_button_upgrade_64_by_64.png" "/touch_button_upgrade_hint_64_by_64.png") nil)))
  this)
(JR.inheritStatics "TouchButtonUpgradeResource" "TouchButtonResource")


(JR.classPackage "TouchButtonUpgradeResource" "org.allbinary.game.input.resource")

