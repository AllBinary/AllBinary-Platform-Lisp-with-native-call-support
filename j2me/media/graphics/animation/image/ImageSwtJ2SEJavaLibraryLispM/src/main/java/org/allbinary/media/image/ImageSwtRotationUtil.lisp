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

(defclass ImageSwtRotationUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_imageUtil :initform nil)
   (f_gameFeatureFactory :initform nil)
   (f_features :initform nil)
   (f_NO_COPY :initform nil)))

(defvar ImageSwtRotationUtil.jcell_instance :jnone)
(defun ImageSwtRotationUtil.jstatic_instance ()
  (when (eq ImageSwtRotationUtil.jcell_instance :jnone) (setf ImageSwtRotationUtil.jcell_instance (ImageSwtRotationUtil.jnew_0)))
  ImageSwtRotationUtil.jcell_instance)
(defun (setf ImageSwtRotationUtil.jstatic_instance) (value) (setf ImageSwtRotationUtil.jcell_instance value))

    
(defun ImageSwtRotationUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ImageSwtRotationUtil.jstatic_instance)))))

    
(defun ImageSwtRotationUtil.jnew_0 ()
  (let ((this (make-instance 'ImageSwtRotationUtil)))
    (ImageSwtRotationUtil.jinit_0 this)
    this))

(defun ImageSwtRotationUtil.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_imageUtil) (ImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameFeatureFactory) (GameFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_NO_COPY) "SWT should not copy images after initial loading as the alpha is not honored")
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getRotatedImage_2) (defgeneric jm_getRotatedImage_2 (this p1 p2)))
(defmethod jm_getRotatedImage_2 ((this ImageSwtRotationUtil) _bufferedImage _totalAngle)
  (declare (ignorable this _bufferedImage _totalAngle))
  (let ()
    (block jreturn
        (if (not (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value this 'f_NO_COPY) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))
            (return-from jreturn _bufferedImage)))
        (return-from jreturn _bufferedImage))))

    
(unless (fboundp 'jm_getRotatedImage2_4) (defgeneric jm_getRotatedImage2_4 (this p1 p2 p3 p4)))
(defmethod jm_getRotatedImage2_4 ((this ImageSwtRotationUtil) _bufferedImage _newBufferedImage _gc _angle)
  (declare (ignorable this _bufferedImage _newBufferedImage _gc _angle))
  (let ()
    (block jreturn
        (if (not (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value this 'f_NO_COPY) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))
            (return-from jreturn _bufferedImage)))
        (return-from jreturn _bufferedImage))))

    
(unless (fboundp 'jm_rotateImage_4) (defgeneric jm_rotateImage_4 (this p1 p2 p3 p4)))
(defmethod jm_rotateImage_4 ((this ImageSwtRotationUtil) _originalSwtImage _newSwtImage _gc _totalAngle)
  (declare (ignorable this _originalSwtImage _newSwtImage _gc _totalAngle))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getRotatedImage2_4 this _originalSwtImage _newSwtImage _gc _totalAngle)))))

    
(unless (fboundp 'jm_getRotatedImageSWT_4) (defgeneric jm_getRotatedImageSWT_4 (this p1 p2 p3 p4)))
(defmethod jm_getRotatedImageSWT_4 ((this ImageSwtRotationUtil) _bufferedImage _newSwtImage _gc _totalAngle)
  (declare (ignorable this _bufferedImage _newSwtImage _gc _totalAngle))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getRotatedImage2_4 this _bufferedImage _newSwtImage _gc _totalAngle)))))

    
(unless (fboundp 'jm_getRotatedImages_3) (defgeneric jm_getRotatedImages_3 (this p1 p2 p3)))
(defmethod jm_getRotatedImages_3 ((this ImageSwtRotationUtil) _bufferedImage _numberOfFrames _totalAngle)
  (declare (ignorable this _bufferedImage _numberOfFrames _totalAngle))
  (let (_bufferedImageArray _angle _size _index)
  (declare (ignorable _bufferedImageArray _angle _size _index))
    (block jreturn
        (setf _bufferedImageArray (JR.newArray nil _numberOfFrames))
        (setf _angle 0)
        (setf _size (length _bufferedImageArray))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _angle (JR.i32 (* (JR.idiv _totalAngle _size) _index)))
            (setf (aref _bufferedImageArray _index) (jm_getRotatedImage_2 this _bufferedImage _angle)))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _bufferedImageArray))))

    
(unless (fboundp 'jm_createSpriteImage_1) (defgeneric jm_createSpriteImage_1 (this p1)))
(defmethod jm_createSpriteImage_1 ((this ImageSwtRotationUtil) _bufferedImageArray)
  (declare (ignorable this _bufferedImageArray))
  (let (_columns _rows _size _firstBufferedImage _imageData _bufferedImage _gc _columnIndex _rowIndex _nextBufferedImage _index)
  (declare (ignorable _columns _rows _size _firstBufferedImage _imageData _bufferedImage _gc _columnIndex _rowIndex _nextBufferedImage _index))
    (block jreturn
        (setf _columns 9)
        (setf _rows 0)
        (setf _size (length _bufferedImageArray))
        (if (< _size _columns)
            (progn
            (setf _columns _size)))
        (setf _rows (JR.idiv _size _columns))
        (if (/= (rem _size _columns) 0)
            (progn
            (setf _rows (JR.i32 (+ _rows 1)))))
        (setf _firstBufferedImage (aref _bufferedImageArray 0))
        (setf _imageData (jm_getImageData_0 _firstBufferedImage))
        (setf _bufferedImage (jm_create_2 (slot-value this 'f_imageUtil) (JR.i32 (* (slot-value _imageData 'f_width) _columns)) (JR.i32 (* (slot-value _imageData 'f_height) _rows))))
        (setf _gc (GC.jnew_1 _bufferedImage))
        (jm_setAntialias_1 _gc (SWT.jstatic_ON))
        (jm_setInterpolation_1 _gc (SWT.jstatic_HIGH))
        (setf _columnIndex 0)
        (setf _rowIndex 0)
        (setf _nextBufferedImage nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (if (and (/= (JR.idiv _index 9) 0) (= (rem _index 9) 0))
                (progn
                (setf _rowIndex (JR.i32 (+ _rowIndex 1)))
                (setf _columnIndex 0)))
            (setf _nextBufferedImage (aref _bufferedImageArray _index))
            (setf _imageData (jm_getImageData_0 _nextBufferedImage))
            (jm_drawImage_9 _gc _bufferedImage 0 0 (slot-value (jm_getBounds_0 _bufferedImage) 'f_width) (slot-value (jm_getBounds_0 _bufferedImage) 'f_height) (JR.i32 (* (slot-value _imageData 'f_width) _columnIndex)) (JR.i32 (* (slot-value _imageData 'f_height) _rowIndex)) (slot-value _imageData 'f_width) (slot-value _imageData 'f_height))
            (setf _columnIndex (JR.i32 (+ _columnIndex 1))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_dispose_0 _gc)
        (return-from jreturn _bufferedImage))))


(JR.classPackage "ImageSwtRotationUtil" "org.allbinary.media.image")

