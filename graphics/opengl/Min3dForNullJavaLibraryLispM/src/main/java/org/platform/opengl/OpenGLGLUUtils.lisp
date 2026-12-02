;;;; Generated Code Do Not Modify
;;;; package org.platform.opengl

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLGLUUtils (JObject)
  ())

(defvar OpenGLGLUUtils.jcell_instance :jnone)
(defun OpenGLGLUUtils.jstatic_instance ()
  (when (eq OpenGLGLUUtils.jcell_instance :jnone) (setf OpenGLGLUUtils.jcell_instance (OpenGLGLUUtils.jnew_0)))
  OpenGLGLUUtils.jcell_instance)
(defun (setf OpenGLGLUUtils.jstatic_instance) (value) (setf OpenGLGLUUtils.jcell_instance value))

(defun OpenGLGLUUtils.jnew_0 ()
  (let ((this (make-instance 'OpenGLGLUUtils)))
    (OpenGLGLUUtils.jinit_0 this)
    this))

(defun OpenGLGLUUtils.jinit_0 (this)
  this)

    
(defun OpenGLGLUUtils.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLGLUUtils.jstatic_instance)))))

    
(unless (fboundp 'jm_makeByteBuffer_2) (defgeneric jm_makeByteBuffer_2 (this p1 p2)))
(defmethod jm_makeByteBuffer_2 ((this OpenGLGLUUtils) _bmp _flip)
  (declare (ignorable this _bmp _flip))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
;; Java overload texImage2D has the Lisp parameter classes of a later overload, which CLOS keeps

    
(unless (fboundp 'jm_texImage2D_8) (defgeneric jm_texImage2D_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_texImage2D_8 ((this OpenGLGLUUtils) (_gl t) (_glVersion string) (_target integer) (_level integer) (_generateMipMap t) (_bitmap t) (_border integer) (_flip t))
  (declare (ignorable this _gl _glVersion _target _level _generateMipMap _bitmap _border _flip))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "OpenGLGLUUtils" "org.platform.opengl")

