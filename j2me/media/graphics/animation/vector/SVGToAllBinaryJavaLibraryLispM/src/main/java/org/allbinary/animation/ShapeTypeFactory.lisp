;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.animation

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ShapeTypeFactory (JObject)
  ((f_KEY_LINE :initform nil)
   (f_KEY_CIRCLE :initform nil)
   (f_KEY_RECTANGLE :initform nil)
   (f_KEY_RECT :initform nil)
   (f_LINE :initform nil)
   (f_CIRCLE :initform nil)
   (f_RECTANGLE :initform nil)))

(defvar ShapeTypeFactory.jcell_instance :jnone)
(defun ShapeTypeFactory.jstatic_instance ()
  (when (eq ShapeTypeFactory.jcell_instance :jnone) (setf ShapeTypeFactory.jcell_instance (ShapeTypeFactory.jnew_0)))
  ShapeTypeFactory.jcell_instance)
(defun (setf ShapeTypeFactory.jstatic_instance) (value) (setf ShapeTypeFactory.jcell_instance value))

    
(defun ShapeTypeFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ShapeTypeFactory.jstatic_instance)))))

    
(defun ShapeTypeFactory.jnew_0 ()
  (let ((this (make-instance 'ShapeTypeFactory)))
    (ShapeTypeFactory.jinit_0 this)
    this))

(defun ShapeTypeFactory.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_KEY_LINE) "line")
    (setf (slot-value this 'f_KEY_CIRCLE) "circle")
    (setf (slot-value this 'f_KEY_RECTANGLE) "rectangle")
    (setf (slot-value this 'f_KEY_RECT) "rect")
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_LINE) (ShapeType.jnew_1 (slot-value this 'f_KEY_LINE)))
        (setf (slot-value this 'f_CIRCLE) (ShapeType.jnew_1 (slot-value this 'f_KEY_CIRCLE)))
        (setf (slot-value this 'f_RECTANGLE) (ShapeType.jnew_1 (slot-value this 'f_KEY_RECTANGLE)))))
  this)


(JR.classPackage "ShapeTypeFactory" "org.allbinary.animation")

