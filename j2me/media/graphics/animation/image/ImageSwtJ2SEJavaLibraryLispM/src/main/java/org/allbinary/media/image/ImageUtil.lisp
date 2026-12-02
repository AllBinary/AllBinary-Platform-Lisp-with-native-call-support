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

(defclass ImageUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_IIOIMAGE_POOL_NAME :initform nil)
   (f_CREATE_BUFFERED_IMAGE :initform nil)))

(defvar ImageUtil.jcell_instance :jnone)
(defun ImageUtil.jstatic_instance ()
  (when (eq ImageUtil.jcell_instance :jnone) (setf ImageUtil.jcell_instance (ImageUtil.jnew_0)))
  ImageUtil.jcell_instance)
(defun (setf ImageUtil.jstatic_instance) (value) (setf ImageUtil.jcell_instance value))

    
(defun ImageUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ImageUtil.jstatic_instance)))))

    
(defun ImageUtil.jnew_0 ()
  (let ((this (make-instance 'ImageUtil)))
    (ImageUtil.jinit_0 this)
    this))

(defun ImageUtil.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_IIOIMAGE_POOL_NAME) "IIOIMAGE_POOL_NAME")
    (setf (slot-value this 'f_CREATE_BUFFERED_IMAGE) "createBufferedImage")
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_START) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR)))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR) _e))))))
  this)

    
(unless (fboundp 'jm_create_2) (defgeneric jm_create_2 (this p1 p2)))
(defmethod jm_create_2 ((this ImageUtil) _width _height)
  (declare (ignorable this _width _height))
  (let (_display)
  (declare (ignorable _display))
    (block jreturn
        (setf _display (jm_getDisplay_0 (BareMain.jstatic_shell)))
        (return-from jreturn (EclipseImage.jnew_3 _display _width _height)))))

    
(unless (fboundp 'jm_createBufferedImage_3) (defgeneric jm_createBufferedImage_3 (this p1 p2 p3)))
(defmethod jm_createBufferedImage_3 ((this ImageUtil) _bufferedImageArray _percent _scale)
  (declare (ignorable this _bufferedImageArray _percent _scale))
  (let (_size _scaledBufferedImageArray _bufferedImage _imageData _newWidth _newHeight _index)
  (declare (ignorable _size _scaledBufferedImageArray _bufferedImage _imageData _newWidth _newHeight _index))
    (block jreturn
        (setf _size (length _bufferedImageArray))
        (setf _scaledBufferedImageArray (JR.newArray nil _size))
        (setf _bufferedImage nil)
        (setf _imageData nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _bufferedImage (aref _bufferedImageArray _index))
            (setf _imageData (jm_getImageData_0 _bufferedImage))
            (setf _newWidth (JR.idiv (JR.i32 (* (slot-value _imageData 'f_width) _percent)) 100))
            (setf _newHeight (JR.idiv (JR.i32 (* (slot-value _imageData 'f_height) _percent)) 100))
            (setf (aref _scaledBufferedImageArray _index) (jm_createBufferedImage5_4 this _bufferedImage _newWidth _newHeight _scale)))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _scaledBufferedImageArray))))

    
(unless (fboundp 'jm_createBufferedImage2_3) (defgeneric jm_createBufferedImage2_3 (this p1 p2 p3)))
(defmethod jm_createBufferedImage2_3 ((this ImageUtil) _bufferedImageArray _percent _scale)
  (declare (ignorable this _bufferedImageArray _percent _scale))
  (let (_size _scaledBufferedImageArray _bufferedImage _imageData _newWidth _newHeight _index)
  (declare (ignorable _size _scaledBufferedImageArray _bufferedImage _imageData _newWidth _newHeight _index))
    (block jreturn
        (setf _size (length _bufferedImageArray))
        (setf _scaledBufferedImageArray (JR.newArray nil _size))
        (setf _bufferedImage nil)
        (setf _imageData nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _bufferedImage (aref _bufferedImageArray _index))
            (setf _imageData (jm_getImageData_0 _bufferedImage))
            (setf _newWidth (* (slot-value _imageData 'f_width) _percent))
            (setf _newHeight (* (slot-value _imageData 'f_height) _percent))
            (setf (aref _scaledBufferedImageArray _index) (jm_createBufferedImage5_4 this _bufferedImage _newWidth _newHeight _scale)))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _scaledBufferedImageArray))))

    
(unless (fboundp 'jm_createBufferedImage3_4) (defgeneric jm_createBufferedImage3_4 (this p1 p2 p3 p4)))
(defmethod jm_createBufferedImage3_4 ((this ImageUtil) _bufferedImageArray _width _height _scale)
  (declare (ignorable this _bufferedImageArray _width _height _scale))
  (let (_size _scaledBufferedImageArray _index)
  (declare (ignorable _size _scaledBufferedImageArray _index))
    (block jreturn
        (setf _size (length _bufferedImageArray))
        (setf _scaledBufferedImageArray (JR.newArray nil _size))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf (aref _scaledBufferedImageArray _index) (jm_createBufferedImage5_4 this (aref _bufferedImageArray _index) _width _height _scale)))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _scaledBufferedImageArray))))

    
(unless (fboundp 'jm_createBufferedImage4_3) (defgeneric jm_createBufferedImage4_3 (this p1 p2 p3)))
(defmethod jm_createBufferedImage4_3 ((this ImageUtil) _bufferedImage _newWidth _newHeight)
  (declare (ignorable this _bufferedImage _newWidth _newHeight))
  (let ()
    (block jreturn
        (return-from jreturn (jm_createBufferedImage5_4 this _bufferedImage _newWidth _newHeight t)))))

    
(unless (fboundp 'jm_createBufferedImage5_4) (defgeneric jm_createBufferedImage5_4 (this p1 p2 p3 p4)))
(defmethod jm_createBufferedImage5_4 ((this ImageUtil) _bufferedImage _newWidth _newHeight _scale)
  (declare (ignorable this _bufferedImage _newWidth _newHeight _scale))
  (let ()
    (block jreturn
        (return-from jreturn (jm_createBufferedImage6_5 this _bufferedImage _newWidth _newHeight _scale nil)))))

    
(unless (fboundp 'jm_createBufferedImage6_5) (defgeneric jm_createBufferedImage6_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_createBufferedImage6_5 ((this ImageUtil) _bufferedImage _newWidth _newHeight _scale _allowTranslate)
  (declare (ignorable this _bufferedImage _newWidth _newHeight _scale _allowTranslate))
  (let (_imageData _width _height _d_newWidth _d_newHeight _widthRatio _heightRatio _ratioX _ratioY _dx _dy _newBufferedImage _gc _affineTransform)
  (declare (ignorable _imageData _width _height _d_newWidth _d_newHeight _widthRatio _heightRatio _ratioX _ratioY _dx _dy _newBufferedImage _gc _affineTransform))
    (block jreturn
        (setf _imageData (jm_getImageData_0 _bufferedImage))
        (setf _width (slot-value _imageData 'f_width))
        (setf _height (slot-value _imageData 'f_height))
        (setf _d_newWidth (coerce _newWidth 'single-float))
        (setf _d_newHeight (coerce _newHeight 'single-float))
        (setf _widthRatio (/ _d_newWidth _width))
        (setf _heightRatio (/ _d_newHeight _height))
        (setf _ratioX 1.0f0)
        (setf _ratioY 1.0f0)
        (if _scale
            (progn
            (setf _ratioX _widthRatio)
            (setf _ratioY _heightRatio)))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendfloat_1 (jm_append_1 (jm_appendfloat_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendfloat_1 (jm_append_1 (jm_appendfloat_1 (StringMaker.jnew_0) _width) (slot-value (slot-value this 'f_commonSeps) 'f_FORWARD_SLASH)) _height) (slot-value (slot-value this 'f_commonSeps) 'f_COLON)) _newWidth) (slot-value (slot-value this 'f_commonSeps) 'f_FORWARD_SLASH)) _newHeight) (slot-value (slot-value this 'f_commonSeps) 'f_COLON)) _widthRatio) (slot-value (slot-value this 'f_commonSeps) 'f_FORWARD_SLASH)) _heightRatio)) this (slot-value this 'f_CREATE_BUFFERED_IMAGE))
        (setf _dx 0.0f0)
        (setf _dy 0.0f0)
        (if (and (not _scale) _allowTranslate)
            (progn
            (setf _dx (/ (- (coerce _newWidth 'single-float) _width) 2.0f0))
            (setf _dy (/ (- (coerce _newHeight 'single-float) _height) 2.0f0))
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendfloat_1 (jm_append_1 (jm_appendfloat_1 (jm_append_1 (StringMaker.jnew_0) "Translate dx: ") _dx) " dy: ") _dy)) this (slot-value this 'f_CREATE_BUFFERED_IMAGE))))
        (setf _newBufferedImage (EclipseImage.jnew_3 (jm_getDisplay_0 (BareMain.jstatic_shell)) _newWidth _newHeight))
        (setf _gc (GC.jnew_1 _newBufferedImage))
        (setf _affineTransform (Transform.jnew_1 (jm_getDevice_0 _gc)))
        (jm_scale_2 _affineTransform _ratioX _ratioY)
        (jm_translate_2 _affineTransform _dx _dy)
        (jm_setTransform_1 _gc _affineTransform)
        (jm_setAntialias_1 _gc (SWT.jstatic_ON))
        (jm_setInterpolation_1 _gc (SWT.jstatic_HIGH))
        (jm_drawImage_9 _gc _bufferedImage 0 0 (slot-value (jm_getBounds_0 _bufferedImage) 'f_width) (slot-value (jm_getBounds_0 _bufferedImage) 'f_height) 0 0 _newWidth _newHeight)
        (jm_dispose_0 _gc)
        (return-from jreturn _newBufferedImage))))

    
(unless (fboundp 'jm_drawTransformedImage_6) (defgeneric jm_drawTransformedImage_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_drawTransformedImage_6 ((this ImageUtil) _image _parent _dx _dy _width _height)
  (declare (ignorable this _image _parent _dx _dy _width _height))
  (let (_imageCanvas _gc _affineTransform)
  (declare (ignorable _imageCanvas _gc _affineTransform))
    (block jreturn
        (setf _imageCanvas (EclipseCanvas.jnew_2 _parent (SWT.jstatic_NONE)))
        (jm_addPaintListener_1 _imageCanvas (PaintListener.jnew_0))
        (return-from jreturn _imageCanvas))))

    
(unless (fboundp 'jm_toString_1) (defgeneric jm_toString_1 (this p1)))
(defmethod jm_toString_1 ((this ImageUtil) _bufferedImage)
  (declare (ignorable this _bufferedImage))
  (let (_commonLabels _stringBuffer _imageData)
  (declare (ignorable _commonLabels _stringBuffer _imageData))
    (block jreturn
        (setf _commonLabels (CommonLabels.jm_getInstance_0))
        (setf _stringBuffer (StringMaker.jnew_0))
        (setf _imageData (jm_getImageData_0 _bufferedImage))
        (jm_append_1 _stringBuffer " org.eclipse.swt.graphics.Image: ")
        (jm_append_1 _stringBuffer (slot-value _commonLabels 'f_WIDTH_LABEL))
        (jm_appendint_1 _stringBuffer (slot-value _imageData 'f_width))
        (jm_append_1 _stringBuffer (slot-value _commonLabels 'f_HEIGHT_LABEL))
        (jm_appendint_1 _stringBuffer (slot-value _imageData 'f_height))
        (jm_append_1 _stringBuffer " Type: ")
        (jm_appendint_1 _stringBuffer (slot-value _imageData 'f_type))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))


(JR.classPackage "ImageUtil" "org.allbinary.media.image")

