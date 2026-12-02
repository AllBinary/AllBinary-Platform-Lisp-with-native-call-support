;;;; Generated Code Do Not Modify
;;;; package org.platform.graphics

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLImageUtil (OpenGLImageUtilBase)
  ())

(defvar OpenGLImageUtil.jcell_instance :jnone)
(defun OpenGLImageUtil.jstatic_instance ()
  (when (eq OpenGLImageUtil.jcell_instance :jnone) (setf OpenGLImageUtil.jcell_instance (OpenGLImageUtil.jnew_0)))
  OpenGLImageUtil.jcell_instance)
(defun (setf OpenGLImageUtil.jstatic_instance) (value) (setf OpenGLImageUtil.jcell_instance value))

(defun OpenGLImageUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLImageUtil)))
    (OpenGLImageUtil.jinit_0 this)
    this))

(defun OpenGLImageUtil.jinit_0 (this)
  (JR.superInit "OpenGLImageUtilBase" 0 this)
  this)

    
(defun OpenGLImageUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLImageUtil.jstatic_instance)))))
(JR.inheritStatics "OpenGLImageUtil" "OpenGLImageUtilBase")


(JR.classPackage "OpenGLImageUtil" "org.platform.graphics")

