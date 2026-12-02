;;;; Generated Code Do Not Modify
;;;; package org.platform.opengl

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLTextureFactory (PlatformTextureBaseFactory)
  ((f_gluUtils :initform nil)))

(defvar OpenGLTextureFactory.jcell_instance :jnone)
(defun OpenGLTextureFactory.jstatic_instance ()
  (when (eq OpenGLTextureFactory.jcell_instance :jnone) (setf OpenGLTextureFactory.jcell_instance (OpenGLTextureFactory.jnew_0)))
  OpenGLTextureFactory.jcell_instance)
(defun (setf OpenGLTextureFactory.jstatic_instance) (value) (setf OpenGLTextureFactory.jcell_instance value))

    
(defun OpenGLTextureFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLTextureFactory.jstatic_instance)))))

    
(defun OpenGLTextureFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLTextureFactory)))
    (OpenGLTextureFactory.jinit_0 this)
    this))

(defun OpenGLTextureFactory.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "PlatformTextureBaseFactory" 0 this)
    (setf (slot-value this 'f_gluUtils) (OpenGLGLUUtils.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_load_6) (defgeneric jm_load_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_load_6 ((this OpenGLTextureFactory) _gl _target _level _image _border _flip)
  (declare (ignorable this _gl _target _level _image _border _flip))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "OpenGLTextureFactory" "PlatformTextureBaseFactory")


(JR.classPackage "OpenGLTextureFactory" "org.platform.opengl")

