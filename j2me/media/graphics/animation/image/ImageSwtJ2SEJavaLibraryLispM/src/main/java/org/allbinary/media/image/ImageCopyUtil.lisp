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

(defclass ImageCopyUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_gameFeatureFactory :initform nil)
   (f_features :initform nil)
   (f_openGLFeatureFactory :initform nil)
   (f_openGLUtil :initform nil)
   (f_openGLESImageExclusionUtil :initform nil)
   (f_NO_COPY :initform nil)
   (f_UNABLE :initform nil)
   (f_INFORMATION :initform nil)
   (f_LEADERBOARD :initform nil)))

(defvar ImageCopyUtil.jcell_instance :jnone)
(defun ImageCopyUtil.jstatic_instance ()
  (when (eq ImageCopyUtil.jcell_instance :jnone) (setf ImageCopyUtil.jcell_instance (ImageCopyUtil.jnew_0)))
  ImageCopyUtil.jcell_instance)
(defun (setf ImageCopyUtil.jstatic_instance) (value) (setf ImageCopyUtil.jcell_instance value))

    
(defun ImageCopyUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ImageCopyUtil.jstatic_instance)))))

    
(defun ImageCopyUtil.jnew_0 ()
  (let ((this (make-instance 'ImageCopyUtil)))
    (ImageCopyUtil.jinit_0 this)
    this))

(defun ImageCopyUtil.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gameFeatureFactory) (GameFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_openGLFeatureFactory) (OpenGLFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_openGLUtil) (OpenGLUtil.jm_getInstance_0))
    (setf (slot-value this 'f_openGLESImageExclusionUtil) (OpenGLESImageExclusionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_NO_COPY) "SWT should not copy images after initial loading as the alpha is not honored")
    (setf (slot-value this 'f_UNABLE) "Unable to scale image without dimensions")
    (setf (slot-value this 'f_INFORMATION) "about_")
    (setf (slot-value this 'f_LEADERBOARD) "leaderboard")
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_createImageForRotation_1) (defgeneric jm_createImageForRotation_1 (this p1)))
(defmethod jm_createImageForRotation_1 ((this ImageCopyUtil) _originalImage)
  (declare (ignorable this _originalImage))
  (let (_image)
  (declare (ignorable _image))
    (block jreturn
        (if (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_openGLFeatureFactory) 'f_OPENGL))
            (progn
            (setf _image _originalImage)
            (setf _image (SwtOpenGLESImageBridge.jm_addImage_2 (slot-value this 'f_openGLUtil) _image))
            (return-from jreturn _image))
            (progn
            (return-from jreturn (jm_createImage_1 this _originalImage)))))))

    
(unless (fboundp 'jm_createImage_1) (defgeneric jm_createImage_1 (this p1)))
(defmethod jm_createImage_1 ((this ImageCopyUtil) _originalImage)
  (declare (ignorable this _originalImage))
  (let (_originalImage2 _openGLESImage _image _originalImmutableImage _originalMutableImage)
  (declare (ignorable _originalImage2 _openGLESImage _image _originalImmutableImage _originalMutableImage))
    (block jreturn
        (if (not (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value this 'f_NO_COPY) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))
            (return-from jreturn _originalImage)))
        (setf _originalImage2 _originalImage)
        (if (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_openGLFeatureFactory) 'f_OPENGL))
            (progn
            (if (>= (jm_getType_0 _originalImage) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _originalImage))
                (setf _originalImage2 (SwtOpenGLESImageBridge.jm_getBitmapImage_1 _openGLESImage))))))
        (setf _image nil)
        (if (jm_isMutable_0 _originalImage2)
            (progn
            (setf _originalMutableImage _originalImage2)
            (setf _image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 (jm_getImageData_0 (slot-value _originalMutableImage 'f_image))))))
            (progn
            (setf _originalImmutableImage _originalImage2)
            (setf _image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 (jm_getImageData_0 (slot-value _originalImmutableImage 'f_image)))))))
        (setf _image (SwtOpenGLESImageBridge.jm_addImage_2 (slot-value this 'f_openGLUtil) _image))
        (return-from jreturn _image))))

    
(unless (fboundp 'jm_createImageWH_4) (defgeneric jm_createImageWH_4 (this p1 p2 p3 p4)))
(defmethod jm_createImageWH_4 ((this ImageCopyUtil) _originalImage _width _height _mutable)
  (declare (ignorable this _originalImage _width _height _mutable))
  (let (_originalImage2 _openGLESImage _image _originalImmutableImage _imageData2 _imageData _originalMutableImage)
  (declare (ignorable _originalImage2 _openGLESImage _image _originalImmutableImage _imageData2 _imageData _originalMutableImage))
    (block jreturn
        (setf _originalImage2 _originalImage)
        (if (not (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value this 'f_NO_COPY) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))
            (return-from jreturn _originalImage)))
        (if (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_openGLFeatureFactory) 'f_OPENGL))
            (progn
            (if (SwtOpenGLESImageBridge.jm_isCustomScaling_2 (slot-value this 'f_openGLESImageExclusionUtil) _originalImage)
                (progn
                (return-from jreturn (jm_createImage2_4 this _originalImage _width _height _mutable))))
            (if (>= (jm_getType_0 _originalImage) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _originalImage))
                (setf _originalImage2 (SwtOpenGLESImageBridge.jm_getBitmapImage_1 _openGLESImage))))))
        (setf _image nil)
        (if (and (jm_isMutable_0 _originalImage2) _mutable)
            (progn
            (setf _originalMutableImage _originalImage2)
            (if (not (null (jm_getImage_0 _originalMutableImage)))
                (progn
                (setf _imageData2 (jm_getImageData_0 (slot-value _originalMutableImage 'f_image)))
                (setf _imageData (jm_scaledTo_2 _imageData2 _width _height))
                (setf _image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 _imageData))))
                (progn
                (setf _image (SwtMutableImage.jnew_2 (jm_getName_0 _originalMutableImage) (PostLoadSwtMutableImageProcessor.jnew_1 _originalMutableImage))))))
            (progn
            (setf _originalImmutableImage _originalImage2)
            (if (not (null (jm_getImage_0 _originalImmutableImage)))
                (progn
                (setf _imageData2 (jm_getImageData_0 (slot-value _originalImmutableImage 'f_image)))
                (if (and (> _width 0) (> _height 0))
                    (progn
                    (setf _imageData (jm_scaledTo_2 _imageData2 _width _height))
                    (setf _image (SwtImmutableImage.jnew_2 (jm_getName_0 _originalImage) (SwtDeviceComponent.jm_createImage_1 _imageData))))
                    (progn
                    (jm_putF_3 (slot-value this 'f_logUtil) (slot-value this 'f_UNABLE) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))
                    (setf _image (SwtImmutableImage.jnew_2 (jm_getName_0 _originalImmutableImage) (PostLoadSwtImmutableImageProcessor.jnew_1 _originalImmutableImage))))))
                (progn
                (setf _image (SwtImmutableImage.jnew_2 (jm_getName_0 _originalImmutableImage) (PostLoadSwtImmutableImageProcessor.jnew_1 _originalImmutableImage)))))))
        (setf _image (SwtOpenGLESImageBridge.jm_addImage_2 (slot-value this 'f_openGLUtil) _image))
        (return-from jreturn _image))))

    
(unless (fboundp 'jm_createImage2_4) (defgeneric jm_createImage2_4 (this p1 p2 p3 p4)))
(defmethod jm_createImage2_4 ((this ImageCopyUtil) _originalImage _width _height _mutable)
  (declare (ignorable this _originalImage _width _height _mutable))
  (let (_originalImage2 _image _originalImmutableImage _imageData2 _imageData _originalMutableImage _displayInfoSingleton _openGLESImage _openGLESImageProperties _openGLESDeviceImageTranslate _openGLWidth _openGLHeight)
  (declare (ignorable _originalImage2 _image _originalImmutableImage _imageData2 _imageData _originalMutableImage _displayInfoSingleton _openGLESImage _openGLESImageProperties _openGLESDeviceImageTranslate _openGLWidth _openGLHeight))
    (block jreturn
        (setf _originalImage2 _originalImage)
        (if (not (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value this 'f_NO_COPY) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))
            (return-from jreturn _originalImage)))
        (setf _image nil)
        (if (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_openGLFeatureFactory) 'f_OPENGL))
            (progn
            (setf _displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
            (if (>= (jm_getType_0 _originalImage) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _originalImage))
                (setf _openGLESImageProperties (slot-value _openGLESImage 'f_openGLESImageProperties))
                (setf _openGLWidth (jm_getWidth_0 (slot-value _openGLESImage 'f_openGLBitmap)))
                (setf _openGLHeight (jm_getHeight_0 (slot-value _openGLESImage 'f_openGLBitmap)))
                (setf (slot-value _openGLESImageProperties 'f_scaleX2) (/ (coerce _width 'single-float) (coerce _openGLWidth 'single-float)))
                (setf (slot-value _openGLESImageProperties 'f_scaleX) (slot-value _openGLESImageProperties 'f_scaleX2))
                (setf (slot-value _openGLESImageProperties 'f_scaleY2) (/ (coerce _height 'single-float) (coerce _openGLHeight 'single-float)))
                (setf (slot-value _openGLESImageProperties 'f_scaleY) (slot-value _openGLESImageProperties 'f_scaleY2))
                (setf (slot-value _openGLESImageProperties 'f_scaleX) (* (slot-value _openGLESImageProperties 'f_scaleX) 0.75f0))
                (setf (slot-value _openGLESImageProperties 'f_scaleY) (* (slot-value _openGLESImageProperties 'f_scaleY) 0.75f0))
                (if (not (eq (rem (jm_getHeight_0 _originalImage) 2) 0))
                    (progn
                    (setf (slot-value _openGLESImageProperties 'f_scaleX2) (JR.i32 (+ (slot-value _openGLESImageProperties 'f_scaleX2) (/ 1.0f0 (coerce _openGLWidth 'single-float)))))
                    (setf (slot-value _openGLESImageProperties 'f_scaleY2) (JR.i32 (+ (slot-value _openGLESImageProperties 'f_scaleY2) (/ 1.0f0 (coerce _openGLHeight 'single-float)))))))
                (setf _image (SwtOpenGLESImageBridge.jm_asImage_1 _openGLESImage)))
                (progn
                (setf _image _originalImage)
                (setf _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 (SwtOpenGLESImageBridge.jm_addImage_2 (slot-value this 'f_openGLUtil) _image)))
                (setf _openGLESImageProperties (slot-value _openGLESImage 'f_openGLESImageProperties))
                (setf (slot-value _openGLESImageProperties 'f_scaleX2) (coerce (/ (coerce _width 'single-float) (jm_getWidth_0 _openGLESImage)) 'single-float))
                (setf (slot-value _openGLESImageProperties 'f_scaleX) (slot-value _openGLESImageProperties 'f_scaleX2))
                (setf (slot-value _openGLESImageProperties 'f_scaleY2) (coerce (/ (coerce _height 'single-float) (jm_getHeight_0 _openGLESImage)) 'single-float))
                (setf (slot-value _openGLESImageProperties 'f_scaleY) (slot-value _openGLESImageProperties 'f_scaleY2))
                (if (jm_startsWith_1 (jm_getName_0 _image) (slot-value this 'f_INFORMATION))
                    (progn
                    (setf (slot-value _openGLESImage 'f_openGLESImageTranslate) (OpenGLESDeviceImageTranslate.jnew_0))
                    (setf _openGLESDeviceImageTranslate (slot-value _openGLESImage 'f_openGLESImageTranslate))
                    (setf (slot-value _openGLESDeviceImageTranslate 'f_translateX) (JR.idiv (/ (jm_getLastWidth_0 _displayInfoSingleton) 1.4f0) (slot-value _openGLESImageProperties 'f_scaleX)))
                    (setf (slot-value _openGLESDeviceImageTranslate 'f_translateY) (JR.idiv (JR.idiv (jm_getLastHeight_0 _displayInfoSingleton) 4) (slot-value _openGLESImageProperties 'f_scaleY)))
                    (setf (slot-value _openGLESImageProperties 'f_scaleX) (* (slot-value _openGLESImageProperties 'f_scaleX) 0.25f0))
                    (setf (slot-value _openGLESImageProperties 'f_scaleY) (* (slot-value _openGLESImageProperties 'f_scaleY) 0.25f0)))
                    (progn
                    (setf (slot-value _openGLESImageProperties 'f_scaleX) (* (slot-value _openGLESImageProperties 'f_scaleX) 0.75f0))
                    (setf (slot-value _openGLESImageProperties 'f_scaleY) (* (slot-value _openGLESImageProperties 'f_scaleY) 0.75f0))
                    (if (jm_startsWith_1 (jm_getName_0 _image) (slot-value this 'f_LEADERBOARD))
                        (progn
                        (setf (slot-value _openGLESImage 'f_openGLESImageTranslate) (OpenGLESDeviceImageTranslate.jnew_0))
                        (setf _openGLESDeviceImageTranslate (slot-value _openGLESImage 'f_openGLESImageTranslate))
                        (setf (slot-value _openGLESDeviceImageTranslate 'f_translateX) (JR.idiv (JR.idiv (JR.i32 (- (jm_getLastWidth_0 _displayInfoSingleton))) 40) (slot-value _openGLESImageProperties 'f_scaleX)))))
                    (if (jm_startsWith_1 (jm_getName_0 _image) (slot-value this 'f_LEADERBOARD))
                        (progn
                        nil)
                        (progn
                        (setf (slot-value _openGLESImageProperties 'f_scaleX) 1.0f0)
                        (setf (slot-value _openGLESImageProperties 'f_scaleY) 1.0f0)))))
                (setf _image (SwtOpenGLESImageBridge.jm_asImage_1 _openGLESImage)))))
            (progn
            (if (and (jm_isMutable_0 _originalImage2) _mutable)
                (progn
                (setf _originalMutableImage _originalImage2)
                (if (not (null (jm_getImage_0 _originalMutableImage)))
                    (progn
                    (setf _imageData2 (jm_getImageData_0 (slot-value _originalMutableImage 'f_image)))
                    (setf _imageData (jm_scaledTo_2 _imageData2 _width _height))
                    (setf _image (SwtMutableImage.jnew_1 (SwtDeviceComponent.jm_createImage_1 _imageData))))
                    (progn
                    (setf _image (SwtMutableImage.jnew_2 (jm_getName_0 _originalMutableImage) (PostLoadSwtMutableImageProcessor.jnew_1 _originalMutableImage))))))
                (progn
                (setf _originalImmutableImage _originalImage2)
                (if (not (null (jm_getImage_0 _originalImmutableImage)))
                    (progn
                    (setf _imageData2 (jm_getImageData_0 (slot-value _originalImmutableImage 'f_image)))
                    (setf _imageData (jm_scaledTo_2 _imageData2 _width _height))
                    (setf _image (SwtImmutableImage.jnew_2 (jm_getName_0 _originalImage) (SwtDeviceComponent.jm_createImage_1 _imageData))))
                    (progn
                    (setf _image (SwtImmutableImage.jnew_2 (jm_getName_0 _originalImmutableImage) (PostLoadSwtImmutableImageProcessor.jnew_1 _originalImmutableImage)))))))
            (setf _image (SwtOpenGLESImageBridge.jm_addImage_2 (slot-value this 'f_openGLUtil) _image))))
        (return-from jreturn _image))))

    
(unless (fboundp 'jm_createImageScale_3) (defgeneric jm_createImageScale_3 (this p1 p2 p3)))
(defmethod jm_createImageScale_3 ((this ImageCopyUtil) _originalImage _canvasScale _resize)
  (declare (ignorable this _originalImage _canvasScale _resize))
  (let (_newWidth _newHeight _image _originalImmutableImage _originalImageData _halfWidthDelta _halfHeightDelta _originalPixelArray _newPixelArray _width _height _i _index2 _index _mutableImage2)
  (declare (ignorable _newWidth _newHeight _image _originalImmutableImage _originalImageData _halfWidthDelta _halfHeightDelta _originalPixelArray _newPixelArray _width _height _i _index2 _index _mutableImage2))
    (block jreturn
        (if (not (jm_isFeature_1 (slot-value this 'f_features) (slot-value (slot-value this 'f_gameFeatureFactory) 'f_POST_IMAGE_LOADING_MODIFICATION)))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value this 'f_NO_COPY) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR))
            (return-from jreturn _originalImage)))
        (setf _newWidth (* (jm_getWidth_0 _originalImage) _canvasScale))
        (setf _newHeight (* (jm_getHeight_0 _originalImage) _canvasScale))
        (if _resize
            (progn
            (if (< _newWidth _newHeight)
                (progn
                (setf _newWidth _newHeight)))
            (if (< _newHeight _newWidth)
                (progn
                (setf _newHeight _newWidth)))))
        (setf _image (jm_createImageWH_4 this _originalImage _newWidth _newHeight t))
        (if (jm_isMutable_0 _image)
            (progn
            (setf _originalImageData (jm_getImageData_0 (jm_getImage_0 _originalImage)))
            (setf _mutableImage2 _image)
            (setf _halfWidthDelta (JR.idiv (JR.i32 (- _newWidth (jm_getWidth_0 _originalImage))) 2))
            (setf _halfHeightDelta (JR.idiv (JR.i32 (- _newHeight (jm_getHeight_0 _originalImage))) 2))
            (setf _originalPixelArray (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (jm_getWidth_0 _originalImage) (jm_getHeight_0 _originalImage))))))
            (setf _newPixelArray (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (jm_getWidth_0 _image) (jm_getHeight_0 _image))))))
            (setf _width (jm_getWidth_0 _originalImage))
            (setf _height (jm_getHeight_0 _originalImage))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i _height) do
                    (block jcontinue
                (jm_getPixels_5 _originalImageData 0 _i _width _originalPixelArray (JR.i32 (* _i _width))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (progn
                (setf _index _halfWidthDelta)
                (block jbreak (loop while (< _index _width) do
                    (block jcontinue
                (progn
                    (setf _index2 _halfHeightDelta)
                    (block jbreak (loop while (< _index2 _height) do
                        (block jcontinue
                    (setf (aref _newPixelArray (JR.i32 (+ _index (JR.i32 (* _index2 _width))))) (aref _originalPixelArray (JR.i32 (+ (JR.i32 (- _index _halfWidthDelta)) (JR.i32 (* (JR.i32 (- _index2 _halfHeightDelta)) _width)))))))
                        (setf _index2 (JR.i32 (+ _index2 1)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (jm_setPixels_5 (jm_getImageData_0 (jm_getImage_0 _mutableImage2)) 0 0 (jm_getWidth_0 _image) _newPixelArray 0)
            (return-from jreturn _image))
            (progn
            (setf _originalImmutableImage _image)
            (setf _originalImageData (jm_getImageData_0 (jm_getImage_0 _originalImage)))
            (setf _halfWidthDelta (JR.idiv (JR.i32 (- _newWidth (jm_getWidth_0 _originalImage))) 2))
            (setf _halfHeightDelta (JR.idiv (JR.i32 (- _newHeight (jm_getHeight_0 _originalImage))) 2))
            (setf _originalPixelArray (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (jm_getWidth_0 _originalImage) (jm_getHeight_0 _originalImage))))))
            (setf _newPixelArray (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (jm_getWidth_0 _image) (jm_getHeight_0 _image))))))
            (setf _width (jm_getWidth_0 _originalImage))
            (setf _height (jm_getHeight_0 _originalImage))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i _height) do
                    (block jcontinue
                (jm_getPixels_5 _originalImageData 0 _i _width _originalPixelArray (JR.i32 (* _i _width))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (progn
                (setf _index _halfWidthDelta)
                (block jbreak (loop while (< _index _width) do
                    (block jcontinue
                (progn
                    (setf _index2 _halfHeightDelta)
                    (block jbreak (loop while (< _index2 _height) do
                        (block jcontinue
                    (setf (aref _newPixelArray (JR.i32 (+ _index (JR.i32 (* _index2 _width))))) (aref _originalPixelArray (JR.i32 (+ (JR.i32 (- _index _halfWidthDelta)) (JR.i32 (* (JR.i32 (- _index2 _halfHeightDelta)) _width)))))))
                        (setf _index2 (JR.i32 (+ _index2 1)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (jm_setPixels_5 (jm_getImageData_0 (jm_getImage_0 _originalImmutableImage)) 0 0 (jm_getWidth_0 _image) _newPixelArray 0)
            (return-from jreturn _image))))))


(JR.classPackage "ImageCopyUtil" "org.allbinary.media.image")

