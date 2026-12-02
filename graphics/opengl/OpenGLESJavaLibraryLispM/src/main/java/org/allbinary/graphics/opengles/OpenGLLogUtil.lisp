;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLLogUtil (JObject)
  ((f_MAX_TEXTURE :initform nil)
   (f_LOG_ERROR :initform nil)
   (f_IMAGE :initform nil)))

(defvar OpenGLLogUtil.jcell_instance :jnone)
(defun OpenGLLogUtil.jstatic_instance ()
  (when (eq OpenGLLogUtil.jcell_instance :jnone) (setf OpenGLLogUtil.jcell_instance (OpenGLLogUtil.jnew_0)))
  OpenGLLogUtil.jcell_instance)
(defun (setf OpenGLLogUtil.jstatic_instance) (value) (setf OpenGLLogUtil.jcell_instance value))

(defun OpenGLLogUtil.jnew_0 ()
  (let ((this (make-instance 'OpenGLLogUtil)))
    (OpenGLLogUtil.jinit_0 this)
    this))

(defun OpenGLLogUtil.jinit_0 (this)
    (setf (slot-value this 'f_MAX_TEXTURE) " Max Texture Size: ")
    (setf (slot-value this 'f_LOG_ERROR) "logError")
    (setf (slot-value this 'f_IMAGE) " Image: ")
  this)

    
(defun OpenGLLogUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLLogUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_logError_1) (defgeneric jm_logError_1 (this p1)))
(defmethod jm_logError_1 ((this OpenGLLogUtil) _gl)
  (declare (ignorable this _gl))
  (let (_error _stringBuffer _maxTextureSize)
  (declare (ignorable _error _stringBuffer _maxTextureSize))
    (block jreturn
        (setf _error (jm_glGetError_0 _gl))
        (if (/= _error (GL10.jstatic_GL_NO_ERROR))
            (progn
            (setf _stringBuffer (StringMaker.jnew_0))
            (jm_append_1 _stringBuffer (slot-value (OpenGLStrings.jm_getInstance_0) 'f_GL_ERROR_LABEL))
            (jm_appendint_1 _stringBuffer _error)
            (if (= _error 1281)
                (progn
                (jm_append_1 _stringBuffer (slot-value this 'f_MAX_TEXTURE))
                (setf _maxTextureSize (JR.tagArray "I" (JR.newArray 0 1)))
                (jm_glGetIntegerv_3 _gl (GL10.jstatic_GL_MAX_TEXTURE_SIZE) _maxTextureSize 0)
                (jm_appendint_1 _stringBuffer (aref _maxTextureSize 0))))
            (if (= _error 1280)
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 _stringBuffer) this (slot-value (OpenGLStrings.jm_getInstance_0) 'f_SET)))
                (progn
                (ForcedLogUtil.jm_log_2 (jm_toString_0 _stringBuffer) this))))))))

    
(unless (fboundp 'jm_logError_2) (defgeneric jm_logError_2 (this p1 p2)))
(defmethod jm_logError_2 ((this OpenGLLogUtil) _gl _image)
  (declare (ignorable this _gl _image))
  (let (_error _stringBuffer _maxTextureSize)
  (declare (ignorable _error _stringBuffer _maxTextureSize))
    (block jreturn
        (setf _error (jm_glGetError_0 _gl))
        (if (/= _error (GL10.jstatic_GL_NO_ERROR))
            (progn
            (setf _stringBuffer (StringMaker.jnew_0))
            (jm_append_1 _stringBuffer (slot-value (OpenGLStrings.jm_getInstance_0) 'f_GL_ERROR_LABEL))
            (jm_appendint_1 _stringBuffer _error)
            (if (= _error 1281)
                (progn
                (jm_append_1 _stringBuffer (slot-value this 'f_MAX_TEXTURE))
                (setf _maxTextureSize (JR.tagArray "I" (JR.newArray 0 1)))
                (jm_glGetIntegerv_3 _gl (GL10.jstatic_GL_MAX_TEXTURE_SIZE) _maxTextureSize 0)
                (jm_appendint_1 _stringBuffer (aref _maxTextureSize 0))))
            (jm_append_1 _stringBuffer (slot-value this 'f_IMAGE))
            (jm_append_1 _stringBuffer (jm_toString_0 _image))
            (PreLogUtil.jm_put_3 (jm_toString_0 _stringBuffer) this (slot-value this 'f_LOG_ERROR)))))))


(JR.classPackage "OpenGLLogUtil" "org.allbinary.graphics.opengles")

