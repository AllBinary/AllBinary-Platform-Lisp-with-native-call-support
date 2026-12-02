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

(defclass ImageRotationUtil (JObject)
  ((f_imageSwtRotationUtil :initform nil)
   (f_features :initform nil)))

(defvar ImageRotationUtil.jcell_instance :jnone)
(defun ImageRotationUtil.jstatic_instance ()
  (when (eq ImageRotationUtil.jcell_instance :jnone) (setf ImageRotationUtil.jcell_instance (ImageRotationUtil.jnew_0)))
  ImageRotationUtil.jcell_instance)
(defun (setf ImageRotationUtil.jstatic_instance) (value) (setf ImageRotationUtil.jcell_instance value))

    
(defun ImageRotationUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ImageRotationUtil.jstatic_instance)))))

    
(defun ImageRotationUtil.jnew_0 ()
  (let ((this (make-instance 'ImageRotationUtil)))
    (ImageRotationUtil.jinit_0 this)
    this))

(defun ImageRotationUtil.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_imageSwtRotationUtil) (ImageSwtRotationUtil.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_rotateImage_3) (defgeneric jm_rotateImage_3 (this p1 p2 p3)))
(defmethod jm_rotateImage_3 ((this ImageRotationUtil) _originalImage _image _totalAngle)
  (declare (ignorable this _originalImage _image _totalAngle))
  (let (_originalImage2 _openGLESImage _originalSwtImage _gc _copySwtImage _swtImage)
  (declare (ignorable _originalImage2 _openGLESImage _originalSwtImage _gc _copySwtImage _swtImage))
    (block jreturn
        (setf _originalImage2 _originalImage)
        (if (jm_isFeature_1 (slot-value this 'f_features) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
            (progn
            (if (>= (jm_getType_0 _image) (OpenGLESImage.jstatic_TYPE))
                (progn
                (setf _openGLESImage (SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 _image))
                (setf (slot-value (slot-value _openGLESImage 'f_openGLESImageProperties) 'f_angle) _totalAngle)
                (return-from jreturn))
                (progn
                (PreLogUtil.jm_put_3 (JR.concat (JR.concat (JR.concat "OpenGL but image is: " (JR.str _image)) " type: ") (JR.str (jm_getType_0 _image))) this "rotateImage")))))
        (setf _originalSwtImage (jm_getImage_0 _originalImage2))
        (setf _gc nil)
        (setf _copySwtImage nil)
        (if (jm_isMutable_0 _image)
            (progn
            (setf _swtImage _image)
            (setf _copySwtImage (jm_getImage_0 _swtImage))
            (setf _gc (jm_getGc_0 _swtImage))
            (jm_rotateImage_4 (slot-value this 'f_imageSwtRotationUtil) _originalSwtImage _copySwtImage _gc _totalAngle))
            (progn
            (PreLogUtil.jm_put_3 (JR.concat "No rotation for: " (jm_toString_0 _image)) this "rotateImage"))))))

    
(unless (fboundp 'jm_createRotatedImage_2) (defgeneric jm_createRotatedImage_2 (this p1 p2)))
(defmethod jm_createRotatedImage_2 ((this ImageRotationUtil) _originalImage _rotationInDegrees)
  (declare (ignorable this _originalImage _rotationInDegrees))
  (let ()
    (block jreturn
        (return-from jreturn _originalImage))))


(JR.classPackage "ImageRotationUtil" "org.allbinary.media.image")

