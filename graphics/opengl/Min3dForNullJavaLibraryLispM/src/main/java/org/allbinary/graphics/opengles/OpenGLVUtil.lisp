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
;;;; package org.allbinary.graphics.opengles

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLVUtil (OpenGLVUtilBase)
  ())

(defvar OpenGLVUtil.jcell_instance :jnone)
(defun OpenGLVUtil.jstatic_instance ()
  (when (eq OpenGLVUtil.jcell_instance :jnone) (setf OpenGLVUtil.jcell_instance (OpenGLVUtil.jnew_0)))
  OpenGLVUtil.jcell_instance)
(defun (setf OpenGLVUtil.jstatic_instance) (value) (setf OpenGLVUtil.jcell_instance value))

(defun OpenGLVUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLVUtil)))
    (OpenGLVUtil.jinit_0 this)
    this))

(defun OpenGLVUtil.jinit_0 (this)
  (JR.superInit "OpenGLVUtilBase" 0 this)
  this)

    
(defun OpenGLVUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLVUtil.jstatic_instance)))))
(JR.inheritStatics "OpenGLVUtil" "OpenGLVUtilBase")


(JR.classPackage "OpenGLVUtil" "org.allbinary.graphics.opengles")

