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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SelectAdvancedRTSLayerVisitorFactory (JObject)
  ())

(defvar SelectAdvancedRTSLayerVisitorFactory.jcell_instance :jnone)
(defun SelectAdvancedRTSLayerVisitorFactory.jstatic_instance ()
  (when (eq SelectAdvancedRTSLayerVisitorFactory.jcell_instance :jnone) (setf SelectAdvancedRTSLayerVisitorFactory.jcell_instance (SelectAdvancedRTSLayerVisitorFactory.jnew_0)))
  SelectAdvancedRTSLayerVisitorFactory.jcell_instance)
(defun (setf SelectAdvancedRTSLayerVisitorFactory.jstatic_instance) (value) (setf SelectAdvancedRTSLayerVisitorFactory.jcell_instance value))

    
(defun SelectAdvancedRTSLayerVisitorFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (SelectAdvancedRTSLayerVisitorFactory.jstatic_instance)))))

    
(defun SelectAdvancedRTSLayerVisitorFactory.jnew_0 ()
  (let ((this (make-instance 'SelectAdvancedRTSLayerVisitorFactory)))
    (SelectAdvancedRTSLayerVisitorFactory.jinit_0 this)
    this))

(defun SelectAdvancedRTSLayerVisitorFactory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_create_1) (defgeneric jm_create_1 (this p1)))
(defmethod jm_create_1 ((this SelectAdvancedRTSLayerVisitorFactory) _selectedRTSLayersPlayerGameInput)
  (declare (ignorable this _selectedRTSLayersPlayerGameInput))
  (let ()
    (block jreturn
        (return-from jreturn (SelectAdvancedRTSLayerVisitor.jnew_1 _selectedRTSLayersPlayerGameInput)))))
(JR.inheritStatics "SelectAdvancedRTSLayerVisitorFactory" "SelectRTSLayerVisitorFactoryInterface")


(JR.classPackage "SelectAdvancedRTSLayerVisitorFactory" "org.allbinary.game.input")

