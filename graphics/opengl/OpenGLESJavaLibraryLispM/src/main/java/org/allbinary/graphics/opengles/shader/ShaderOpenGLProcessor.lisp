;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles.shader

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ShaderOpenGLProcessor (OpenGLProcessor)
  ())

    
(defun ShaderOpenGLProcessor.jnew_0 ()
  (let ((this (make-instance 'ShaderOpenGLProcessor)))
    (ShaderOpenGLProcessor.jinit_0 this)
    this))

(defun ShaderOpenGLProcessor.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "OpenGLProcessor" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_process0_1) (defgeneric jm_process0_1 (this p1)))
(defmethod jm_process0_1 ((this ShaderOpenGLProcessor) _gl)
  (declare (ignorable this _gl))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_process1_1) (defgeneric jm_process1_1 (this p1)))
(defmethod jm_process1_1 ((this ShaderOpenGLProcessor) _gl)
  (declare (ignorable this _gl))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_process_1) (defgeneric jm_process_1 (this p1)))
(defmethod jm_process_1 ((this ShaderOpenGLProcessor) _gl)
  (declare (ignorable this _gl))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_process2_1) (defgeneric jm_process2_1 (this p1)))
(defmethod jm_process2_1 ((this ShaderOpenGLProcessor) _gl)
  (declare (ignorable this _gl))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_process3_1) (defgeneric jm_process3_1 (this p1)))
(defmethod jm_process3_1 ((this ShaderOpenGLProcessor) _gl)
  (declare (ignorable this _gl))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "ShaderOpenGLProcessor" "OpenGLProcessor")


(JR.classPackage "ShaderOpenGLProcessor" "org.allbinary.graphics.opengles.shader")

