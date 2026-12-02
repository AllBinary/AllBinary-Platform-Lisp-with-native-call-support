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
;;;; package org.allbinary.media.image

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ImageScaleUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_imageCopyUtil :initform nil)
   (f_gameFeatureFactory :initform nil)
   (f_features :initform nil)
   (f_NO_COPY :initform nil)))

(defvar ImageScaleUtil.jcell_instance :jnone)
(defun ImageScaleUtil.jstatic_instance ()
  (when (eq ImageScaleUtil.jcell_instance :jnone) (setf ImageScaleUtil.jcell_instance (ImageScaleUtil.jnew_0)))
  ImageScaleUtil.jcell_instance)
(defun (setf ImageScaleUtil.jstatic_instance) (value) (setf ImageScaleUtil.jcell_instance value))

    
(defun ImageScaleUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ImageScaleUtil.jstatic_instance)))))

    
(defun ImageScaleUtil.jnew_0 ()
  (let ((this (make-instance 'ImageScaleUtil)))
    (ImageScaleUtil.jinit_0 this)
    this))

(defun ImageScaleUtil.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_imageCopyUtil) (ImageCopyUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameFeatureFactory) (GameFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_NO_COPY) "SWT should not copy images after initial loading as the alpha is not honored")
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_createImage2_7) (defgeneric jm_createImage2_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_createImage2_7 ((this ImageScaleUtil) _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached)
  (declare (ignorable this _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached))
  (let ()
    (block jreturn
        (return-from jreturn (jm_createImage3_8 this _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached t)))))

    
(unless (fboundp 'jm_createImage3_8) (defgeneric jm_createImage3_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_createImage3_8 ((this ImageScaleUtil) _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached _mutable)
  (declare (ignorable this _imageCache _originalImage _scaleNominatorX _scaleDenominatorX _scaleNominatorY _scaleDenominatorY _cached _mutable))
  (let (_width _height _scaleX _scaleY _scaledImage)
  (declare (ignorable _width _height _scaleX _scaleY _scaledImage))
    (block jreturn
        (if (not (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value this 'f_NO_COPY) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))
            (return-from jreturn _originalImage)))
        (setf _width (jm_getWidth_0 _originalImage))
        (setf _height (jm_getHeight_0 _originalImage))
        (setf _scaleX (/ _scaleNominatorX _scaleDenominatorX))
        (setf _scaleY (/ _scaleNominatorY _scaleDenominatorY))
        (setf _scaledImage (jm_createImageWH_4 (slot-value this 'f_imageCopyUtil) _originalImage (JR.d2i (* _scaleX (coerce _width 'single-float))) (JR.d2i (* _scaleY (coerce _height 'single-float))) _mutable))
        (return-from jreturn _scaledImage))))

    
(unless (fboundp 'jm_scale2_8) (defgeneric jm_scale2_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_scale2_8 ((this ImageScaleUtil) _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY)
  (declare (ignorable this _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY))
  (let ()
    (block jreturn
        (jm_scale_9 this _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY t))))

    
(unless (fboundp 'jm_scale_9) (defgeneric jm_scale_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(defmethod jm_scale_9 ((this ImageScaleUtil) _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY _mutable)
  (declare (ignorable this _originalImage _originalImageArray _ximageToShowArray _unused _scaleX _scaleY _maxScaleX _maxScaleY _mutable))
  (let (_width _height _scaledImage)
  (declare (ignorable _width _height _scaledImage))
    (block jreturn
        (setf _width (jm_getWidth_0 _originalImage))
        (setf _height (jm_getHeight_0 _originalImage))
        (setf _scaledImage (jm_createImageWH_4 (slot-value this 'f_imageCopyUtil) _originalImage (JR.d2i (* _scaleX (coerce _width 'single-float))) (JR.d2i (* _scaleY (coerce _height 'single-float))) _mutable))
        (setf (aref _originalImageArray 0) _scaledImage))))


(JR.classPackage "ImageScaleUtil" "org.allbinary.media.image")

