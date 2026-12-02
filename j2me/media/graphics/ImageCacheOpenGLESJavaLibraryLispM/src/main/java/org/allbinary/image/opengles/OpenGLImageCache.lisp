;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.image.opengles

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;ImageCacheOpenGLESJavaLibrary
(defclass OpenGLImageCache (ImageCache)
  ((f_imageCache :initform nil)
   (f_preResourceImageUtil :initform nil)
   (f_gl :initform nil)
   (f_lock :initform nil)
   (f_list :initform nil)
   (f_renderer :initform nil)))

    
(defun OpenGLImageCache.jnew_0 ()
  (let ((this (make-instance 'OpenGLImageCache)))
    (OpenGLImageCache.jinit_0 this)
    this))

(defun OpenGLImageCache.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "ImageCache" 0 this)
    (setf (slot-value this 'f_imageCache) (ImageCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_preResourceImageUtil) (PreResourceImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gl) (NullGL10.jstatic_NULL_GL10))
    (setf (slot-value this 'f_lock) (SynchObject.jnew_0))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_renderer) (AllBinaryRendererBase3.jnew_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (defgeneric jm_addListener_1 (this p1)))
(defmethod jm_addListener_1 ((this OpenGLImageCache) _renderer)
  (declare (ignorable this _renderer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_renderer) _renderer))))

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this OpenGLImageCache) _gl)
  (declare (ignorable this _gl))
  (let (_openGLESImage _index)
  (declare (ignorable _openGLESImage _index))
    (block jreturn
        (setf (slot-value this 'f_gl) _gl)
        (progn
            (progn
                (setf _index (JR.i32 (- (jm_size_0 (slot-value this 'f_list)) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _openGLESImage (aref (slot-value (slot-value this 'f_list) 'f_objectArray) _index))
                (if (not (eq _openGLESImage (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE)))
                    (progn
                    (jm_set_1 _openGLESImage _gl))))
                    (setf _index (JR.i32 (- _index 1))))))))))

    
(unless (fboundp 'jm_createImage_3) (defgeneric jm_createImage_3 (this p1 p2 p3)))
(defmethod jm_createImage_3 ((this OpenGLImageCache) _caller _width _height)
  (declare (ignorable this _caller _width _height))
  (let (_textureSize _image2 _image)
  (declare (ignorable _textureSize _image2 _image))
    (block jreturn
        (setf _textureSize _width)
        (if (> _height _width)
            (progn
            (setf _textureSize _height)))
        (block jbreak (loop while (/= (rem _textureSize 4) 0) do
                (block jcontinue
            (setf _textureSize (JR.i32 (+ _textureSize 1))))))
        (setf _width _textureSize)
        (setf _height _textureSize)
        (setf _image2 (jm_get_3 (slot-value this 'f_imageCache) _caller _width _height))
        (setf _image (jm_encapsulate_1 (slot-value this 'f_preResourceImageUtil) _image2))
        (progn
            (if (not (eq _image (NullImage.jstatic_NULL_IMAGE)))
                (progn
                (jm_add_1 (slot-value this 'f_list) _image))))
        (return-from jreturn _image))))

    
(unless (fboundp 'jm_createImageFromInputStream_2) (defgeneric jm_createImageFromInputStream_2 (this p1 p2)))
(defmethod jm_createImageFromInputStream_2 ((this OpenGLImageCache) _key _inputStream)
  (declare (ignorable this _key _inputStream))
  (let (_cachedImage _image)
  (declare (ignorable _cachedImage _image))
    (block jreturn
        (setf _cachedImage (jm_getWithKey_1 (slot-value this 'f_imageCache) _key))
        (setf _image (jm_encapsulate_1 (slot-value this 'f_preResourceImageUtil) _cachedImage))
        (progn
            (if (not (eq _image (NullImage.jstatic_NULL_IMAGE)))
                (progn
                (jm_add_1 (slot-value this 'f_list) _image))))
        (return-from jreturn _image))))

    
(unless (fboundp 'jm_getGlP_0) (defgeneric jm_getGlP_0 (this)))
(defmethod jm_getGlP_0 ((this OpenGLImageCache))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_gl)))))

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this OpenGLImageCache) _image)
  (declare (ignorable this _image))
  (let ()
    (block jreturn
        (handler-case (progn
            (progn
                (if (jm_contains_1 (slot-value this 'f_list) _image)
                    (progn
                    (JR.throw (JR.newException "RuntimeException"))))
                (jm_add_1 (slot-value this 'f_list) _image))
            (jm_add_1 (slot-value this 'f_renderer) _image))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_commonStrings) 'f_INIT) _e)))))))
(JR.inheritStatics "OpenGLImageCache" "ImageCache")


(JR.classPackage "OpenGLImageCache" "org.allbinary.image.opengles")

