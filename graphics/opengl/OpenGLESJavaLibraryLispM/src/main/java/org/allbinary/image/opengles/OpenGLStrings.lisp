;;;; Generated Code Do Not Modify
;;;; package org.allbinary.image.opengles

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLStrings (JObject)
  ((f_GL_ERROR_LABEL :initform nil)
   (f_SET :initform nil)))

(defvar OpenGLStrings.jcell_instance :jnone)
(defun OpenGLStrings.jstatic_instance ()
  (when (eq OpenGLStrings.jcell_instance :jnone) (setf OpenGLStrings.jcell_instance (OpenGLStrings.jnew_0)))
  OpenGLStrings.jcell_instance)
(defun (setf OpenGLStrings.jstatic_instance) (value) (setf OpenGLStrings.jcell_instance value))

(defun OpenGLStrings.jnew_0 ()
  (let ((this (make-instance 'OpenGLStrings)))
    (OpenGLStrings.jinit_0 this)
    this))

(defun OpenGLStrings.jinit_0 (this)
    (setf (slot-value this 'f_GL_ERROR_LABEL) "GLError: ")
    (setf (slot-value this 'f_SET) "set(GL10)")
  this)

    
(defun OpenGLStrings.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLStrings.jstatic_instance)))))


(JR.classPackage "OpenGLStrings" "org.allbinary.image.opengles")

