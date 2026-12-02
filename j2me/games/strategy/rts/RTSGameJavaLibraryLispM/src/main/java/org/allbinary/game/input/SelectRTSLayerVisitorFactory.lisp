;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SelectRTSLayerVisitorFactory (JObject)
  ())

(defvar SelectRTSLayerVisitorFactory.jcell_instance :jnone)
(defun SelectRTSLayerVisitorFactory.jstatic_instance ()
  (when (eq SelectRTSLayerVisitorFactory.jcell_instance :jnone) (setf SelectRTSLayerVisitorFactory.jcell_instance (SelectRTSLayerVisitorFactory.jnew_0)))
  SelectRTSLayerVisitorFactory.jcell_instance)
(defun (setf SelectRTSLayerVisitorFactory.jstatic_instance) (value) (setf SelectRTSLayerVisitorFactory.jcell_instance value))

    
(defun SelectRTSLayerVisitorFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (SelectRTSLayerVisitorFactory.jstatic_instance)))))

    
(defun SelectRTSLayerVisitorFactory.jnew_0 ()
  (let ((this (make-instance 'SelectRTSLayerVisitorFactory)))
    (SelectRTSLayerVisitorFactory.jinit_0 this)
    this))

(defun SelectRTSLayerVisitorFactory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_create_1) (defgeneric jm_create_1 (this p1)))
(defmethod jm_create_1 ((this SelectRTSLayerVisitorFactory) _selectedRTSLayersPlayerGameInput)
  (declare (ignorable this _selectedRTSLayersPlayerGameInput))
  (let ()
    (block jreturn
        (return-from jreturn (SelectRTSLayerVisitor.jnew_0)))))
(JR.inheritStatics "SelectRTSLayerVisitorFactory" "SelectRTSLayerVisitorFactoryInterface")


(JR.classPackage "SelectRTSLayerVisitorFactory" "org.allbinary.game.input")

