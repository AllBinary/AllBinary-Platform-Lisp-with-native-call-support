;;;; Generated Code Do Not Modify
;;;; package org.platform.opengl

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLGLU (JObject)
  ())

(defvar OpenGLGLU.jcell_instance :jnone)
(defun OpenGLGLU.jstatic_instance ()
  (when (eq OpenGLGLU.jcell_instance :jnone) (setf OpenGLGLU.jcell_instance (OpenGLGLU.jnew_0)))
  OpenGLGLU.jcell_instance)
(defun (setf OpenGLGLU.jstatic_instance) (value) (setf OpenGLGLU.jcell_instance value))

(defun OpenGLGLU.jnew_0 ()
  (let ((this (make-instance 'OpenGLGLU)))
    (OpenGLGLU.jinit_0 this)
    this))

(defun OpenGLGLU.jinit_0 (this)
  this)

    
(defun OpenGLGLU.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLGLU.jstatic_instance)))))

    
(unless (fboundp 'jm_gluLookAt_10) (defgeneric jm_gluLookAt_10 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10)))
(defmethod jm_gluLookAt_10 ((this OpenGLGLU) _gl _eyeX _eyeY _eyeZ _centerX _centerY _centerZ _upX _upY _upZ)
  (declare (ignorable this _gl _eyeX _eyeY _eyeZ _centerX _centerY _centerZ _upX _upY _upZ))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_gluProject_12) (defgeneric jm_gluProject_12 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12)))
(defmethod jm_gluProject_12 ((this OpenGLGLU) _gl _objX _objY _objZ _model _modelOffset _project _projectOffset _view _viewOffset _win _winOffset)
  (declare (ignorable this _gl _objX _objY _objZ _model _modelOffset _project _projectOffset _view _viewOffset _win _winOffset))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_gluUnProject_12) (defgeneric jm_gluUnProject_12 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12)))
(defmethod jm_gluUnProject_12 ((this OpenGLGLU) _gl _winX _winY _winZ _model _modelOffset _project _projectOffset _view _viewOffset _obj _objOffset)
  (declare (ignorable this _gl _winX _winY _winZ _model _modelOffset _project _projectOffset _view _viewOffset _obj _objOffset))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_glFrustumf_7) (defgeneric jm_glFrustumf_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_glFrustumf_7 ((this OpenGLGLU) _gl _lt _rt _btm _top _zNear _zFar)
  (declare (ignorable this _gl _lt _rt _btm _top _zNear _zFar))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "OpenGLGLU" "org.platform.opengl")

