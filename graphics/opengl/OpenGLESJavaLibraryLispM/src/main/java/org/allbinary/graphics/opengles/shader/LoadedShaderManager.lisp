;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.graphics.opengles.shader

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LoadedShaderManager (JObject)
  ())

(defvar LoadedShaderManager.jcell_instance :jnone)
(defun LoadedShaderManager.jstatic_instance ()
  (when (eq LoadedShaderManager.jcell_instance :jnone) (setf LoadedShaderManager.jcell_instance (ShaderManager.jnew_2 (JR.i32 (- 1)) (JR.i32 (- 1)))))
  LoadedShaderManager.jcell_instance)
(defun (setf LoadedShaderManager.jstatic_instance) (value) (setf LoadedShaderManager.jcell_instance value))

(defun LoadedShaderManager.jnew_0 ()
  (let ((this (make-instance 'LoadedShaderManager)))
    (LoadedShaderManager.jinit_0 this)
    this))

(defun LoadedShaderManager.jinit_0 (this)
  this)

    
(defun LoadedShaderManager.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (LoadedShaderManager.jstatic_instance)))))


(JR.classPackage "LoadedShaderManager" "org.allbinary.graphics.opengles.shader")

