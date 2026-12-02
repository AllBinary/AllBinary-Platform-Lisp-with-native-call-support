;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass ImageModifierUtil (JObject)
  ((f_logUtil :initform nil)
   (f_imageCopyUtil :initform nil)
   (f_features :initform nil)))

(defvar ImageModifierUtil.jcell_instance :jnone)
(defun ImageModifierUtil.jstatic_instance ()
  (when (eq ImageModifierUtil.jcell_instance :jnone) (setf ImageModifierUtil.jcell_instance (ImageModifierUtil.jnew_0)))
  ImageModifierUtil.jcell_instance)
(defun (setf ImageModifierUtil.jstatic_instance) (value) (setf ImageModifierUtil.jcell_instance value))

(defun ImageModifierUtil.jnew_0 ()
  (let ((this (make-instance 'ImageModifierUtil)))
    (ImageModifierUtil.jinit_0 this)
    this))

(defun ImageModifierUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_imageCopyUtil) (ImageCopyUtil.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
  this)

    
(defun ImageModifierUtil.jm_getInstanceOrCreate_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ImageModifierUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (defgeneric jm_setBasicColorP_1 (this p1)))
(defmethod jm_setBasicColorP_1 ((this ImageModifierUtil) _basicColor)
  (declare (ignorable this _basicColor))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setColor_4) (defgeneric jm_setColor_4 (this p1 p2 p3 p4)))
(defmethod jm_setColor_4 ((this ImageModifierUtil) _unusedOriginalImage _image _imageIndex _basicColor)
  (declare (ignorable this _unusedOriginalImage _image _imageIndex _basicColor))
  (let (_newBufferedImage _swtImage _r _g _b _width _height _imageData _rx _gx _bx _index3 _index2 _index)
  (declare (ignorable _newBufferedImage _swtImage _r _g _b _width _height _imageData _rx _gx _bx _index3 _index2 _index))
    (block jreturn
        (setf _newBufferedImage nil)
        (if (jm_isMutable_0 _image)
            (progn
            (setf _swtImage _image)
            (setf _newBufferedImage (jm_getImage_0 _swtImage)))
            (progn
            (setf _swtImage _image)
            (setf _newBufferedImage (jm_getImage_0 _swtImage))))
        (setf _r (slot-value _basicColor 'f_red))
        (setf _g (slot-value _basicColor 'f_green))
        (setf _b (slot-value _basicColor 'f_blue))
        (setf _width (jm_getWidth_0 _image))
        (setf _height (jm_getHeight_0 _image))
        (setf _imageData (jm_getImageData_0 _newBufferedImage))
        (if (eq (slot-value _imageData 'f_depth) 24)
            (progn
            (setf _rx 0)
            (setf _gx 0)
            (setf _bx 0)
            (setf _index3 0)
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _width) do
                    (block jcontinue
                (progn
                    (setf _index2 0)
                    (block jbreak (loop while (< _index2 _height) do
                        (block jcontinue
                    (setf _index3 (JR.i32 (+ (JR.i32 (* _index2 (slot-value _imageData 'f_bytesPerLine))) (JR.i32 (* _index 4)))))
                    (setf _rx (JR.i32 (ash (logand (aref (slot-value _imageData 'f_data) _index3) #xFF) (logand 16 31))))
                    (setf _gx (JR.i32 (ash (logand (aref (slot-value _imageData 'f_data) (JR.i32 (+ _index3 1))) #xFF) (logand 8 31))))
                    (setf _bx (logand (aref (slot-value _imageData 'f_data) (JR.i32 (+ _index3 2))) #xFF))
                    (if (or (or (/= _rx 0) (/= _gx 0)) (/= _bx 0))
                        (progn
                        (setf (aref (slot-value _imageData 'f_data) _index3) (JR.i8 _r))
                        (setf (aref (slot-value _imageData 'f_data) (JR.i32 (+ _index3 1))) (JR.i8 _g))
                        (setf (aref (slot-value _imageData 'f_data) (JR.i32 (+ _index3 2))) (JR.i8 _b)))))
                        (setf _index2 (JR.i32 (+ _index2 1)))))))
                    (setf _index (JR.i32 (+ _index 1)))))))))))

    
(unless (fboundp 'jm_changeColor_4) (defgeneric jm_changeColor_4 (this p1 p2 p3 p4)))
(defmethod jm_changeColor_4 ((this ImageModifierUtil) _unusedOriginalImage _image _imageIndex _basicColor)
  (declare (ignorable this _unusedOriginalImage _image _imageIndex _basicColor))
  (let (_openGLESImage _newBufferedImage _swtImage _MAX _r _g _b _rx _gx _bx _imageData _size _index)
  (declare (ignorable _openGLESImage _newBufferedImage _swtImage _MAX _r _g _b _rx _gx _bx _imageData _size _index))
    (block jreturn
        (if (jm_isFeature_1 (slot-value this 'f_features) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (if (>= (jm_getType_0 _image) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _image))
                (setf (slot-value _openGLESImage 'f_imageProcessor) (ModifierOpenGLESImageProcessor.jm_getInstance_0))
                (setf (slot-value (slot-value _openGLESImage 'f_openGLESImageProperties) 'f_redf) (jm_getRedComponent_0 _basicColor))
                (setf (slot-value (slot-value _openGLESImage 'f_openGLESImageProperties) 'f_greenf) (jm_getGreenComponent_0 _basicColor))
                (setf (slot-value (slot-value _openGLESImage 'f_openGLESImageProperties) 'f_bluef) (jm_getBlueComponent_0 _basicColor))
                (return-from jreturn)))))
        (setf _newBufferedImage nil)
        (if (jm_isMutable_0 _image)
            (progn
            (setf _swtImage _image)
            (setf _newBufferedImage (jm_getImage_0 _swtImage)))
            (progn
            (setf _swtImage _image)
            (setf _newBufferedImage (jm_getImage_0 _swtImage))))
        (setf _MAX 255.0f0)
        (setf _r (/ (coerce (slot-value _basicColor 'f_red) 'single-float) _MAX))
        (setf _g (/ (coerce (slot-value _basicColor 'f_green) 'single-float) _MAX))
        (setf _b (/ (coerce (slot-value _basicColor 'f_blue) 'single-float) _MAX))
        (setf _rx 0)
        (setf _gx 0)
        (setf _bx 0)
        (setf _imageData (jm_getImageData_0 _newBufferedImage))
        (if (eq (slot-value _imageData 'f_depth) 24)
            (progn
            (setf _size (length (slot-value _imageData 'f_data)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _rx (JR.i32 (ash (logand (aref (slot-value _imageData 'f_data) _index) #xFF) (logand 16 31))))
                (setf _gx (JR.i32 (ash (logand (aref (slot-value _imageData 'f_data) (JR.i32 (+ _index 1))) #xFF) (logand 8 31))))
                (setf _bx (logand (aref (slot-value _imageData 'f_data) (JR.i32 (+ _index 2))) #xFF))
                (setf _rx (JR.d2i (* _rx _r)))
                (setf _gx (JR.d2i (* _gx _g)))
                (setf _bx (JR.d2i (* _bx _b)))
                (setf (aref (slot-value _imageData 'f_data) _index) (JR.i8 _rx))
                (setf (aref (slot-value _imageData 'f_data) (JR.i32 (+ _index 1))) (JR.i8 _gx))
                (setf (aref (slot-value _imageData 'f_data) (JR.i32 (+ _index 2))) (JR.i8 _bx)))
                    (setf _index (JR.i32 (+ _index 4)))))))))))

    
(unless (fboundp 'jm_setAlpha_4) (defgeneric jm_setAlpha_4 (this p1 p2 p3 p4)))
(defmethod jm_setAlpha_4 ((this ImageModifierUtil) _unusedOriginalImage _image _imageIndex _alphaInt)
  (declare (ignorable this _unusedOriginalImage _image _imageIndex _alphaInt))
  (let (_openGLESImage)
  (declare (ignorable _openGLESImage))
    (block jreturn
        (if (jm_isFeature_1 (slot-value this 'f_features) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (if (>= (jm_getType_0 _image) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _image))
                (setf (slot-value _openGLESImage 'f_imageProcessor) (ModifierOpenGLESImageProcessor.jm_getInstance_0))
                (setf (slot-value (slot-value _openGLESImage 'f_openGLESImageProperties) 'f_alphaf) (/ (coerce _alphaInt 'single-float) 255f0))
                (return-from jreturn)))))
        (jm_setAlphaSWT_2 this _image _alphaInt))))

    
(unless (fboundp 'jm_setAlphaSWT_2) (defgeneric jm_setAlphaSWT_2 (this p1 p2)))
(defmethod jm_setAlphaSWT_2 ((this ImageModifierUtil) _image _alphaInt)
  (declare (ignorable this _image _alphaInt))
  (let (_alpha _newBufferedImage _swtImage)
  (declare (ignorable _alpha _newBufferedImage _swtImage))
    (block jreturn
        (setf _alpha (JR.i8 _alphaInt))
        (setf _newBufferedImage nil)
        (if (jm_isMutable_0 _image)
            (progn
            (setf _swtImage _image)
            (setf _newBufferedImage (jm_getImage_0 _swtImage)))
            (progn
            (setf _swtImage _image)
            (setf _newBufferedImage (jm_getImage_0 _swtImage))))
        (setf (slot-value (jm_getImageData_0 _newBufferedImage) 'f_alpha) _alpha))))

    
(unless (fboundp 'jm_getImageArray_1) (defgeneric jm_getImageArray_1 (this p1)))
(defmethod jm_getImageArray_1 ((this ImageModifierUtil) _originalImageArray)
  (declare (ignorable this _originalImageArray))
  (let (_newImageArray _size _originalImage _image _index _commonStrings)
  (declare (ignorable _newImageArray _size _originalImage _image _index _commonStrings))
    (block jreturn
        (handler-case (progn
            (setf _newImageArray (JR.newArray nil (length _originalImageArray)))
            (setf _size (length _newImageArray))
            (setf _originalImage nil)
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _originalImage (aref _originalImageArray _index))
                (setf _image (jm_createImage_1 (slot-value this 'f_imageCopyUtil) _originalImage))
                (setf (aref _newImageArray _index) _image))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn _newImageArray))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value _commonStrings 'f_EXCEPTION) this "getImageArray" _e)
            (return-from jreturn _originalImageArray)))))))

    
(unless (fboundp 'jm_handleImage_3) (defgeneric jm_handleImage_3 (this p1 p2 p3)))
(defmethod jm_handleImage_3 ((this ImageModifierUtil) _imageArray _index _image)
  (declare (ignorable this _imageArray _index _image))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this ImageModifierUtil))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))


(JR.classPackage "ImageModifierUtil" "org.allbinary.media.image")

