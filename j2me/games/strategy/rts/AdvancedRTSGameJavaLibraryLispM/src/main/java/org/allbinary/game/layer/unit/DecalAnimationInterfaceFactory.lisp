;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.unit

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass DecalAnimationInterfaceFactory (JObject)
  ())

(defvar DecalAnimationInterfaceFactory.jcell_instance :jnone)
(defun DecalAnimationInterfaceFactory.jstatic_instance ()
  (when (eq DecalAnimationInterfaceFactory.jcell_instance :jnone) (setf DecalAnimationInterfaceFactory.jcell_instance (DecalAnimationInterfaceFactory.jnew_0)))
  DecalAnimationInterfaceFactory.jcell_instance)
(defun (setf DecalAnimationInterfaceFactory.jstatic_instance) (value) (setf DecalAnimationInterfaceFactory.jcell_instance value))

(defun DecalAnimationInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'DecalAnimationInterfaceFactory)))
    (DecalAnimationInterfaceFactory.jinit_0 this)
    this))

(defun DecalAnimationInterfaceFactory.jinit_0 (this)
  this)

    
(defun DecalAnimationInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (DecalAnimationInterfaceFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getAnimationFactory_2) (defgeneric jm_getAnimationFactory_2 (this p1 p2)))
(defmethod jm_getAnimationFactory_2 ((this DecalAnimationInterfaceFactory) _basicGameResources _basicColor)
  (declare (ignorable this _basicGameResources _basicColor))
  (let (_animationInterfaceFactoryInterface)
  (declare (ignorable _animationInterfaceFactoryInterface))
    (block jreturn
        (setf _animationInterfaceFactoryInterface nil)
        (if (eq _basicColor (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))
            (progn
            (setf _animationInterfaceFactoryInterface (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value _basicGameResources 'f_RESOURCE))))
            (progn
            (setf _animationInterfaceFactoryInterface (NullRotationAnimationFactory.jm_getFactoryInstance_0))))
        (return-from jreturn _animationInterfaceFactoryInterface))))


(JR.classPackage "DecalAnimationInterfaceFactory" "org.allbinary.game.layer.unit")

