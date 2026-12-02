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

(defclass ImageJ2MEScaleUtil (JObject)
  ())

(defvar ImageJ2MEScaleUtil.jcell_instance :jnone)
(defun ImageJ2MEScaleUtil.jstatic_instance ()
  (when (eq ImageJ2MEScaleUtil.jcell_instance :jnone) (setf ImageJ2MEScaleUtil.jcell_instance (ImageJ2MEScaleUtil.jnew_0)))
  ImageJ2MEScaleUtil.jcell_instance)
(defun (setf ImageJ2MEScaleUtil.jstatic_instance) (value) (setf ImageJ2MEScaleUtil.jcell_instance value))

    
(defun ImageJ2MEScaleUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (ImageJ2MEScaleUtil.jstatic_instance)))))

    
(defun ImageJ2MEScaleUtil.jnew_0 ()
  (let ((this (make-instance 'ImageJ2MEScaleUtil)))
    (ImageJ2MEScaleUtil.jinit_0 this)
    this))

(defun ImageJ2MEScaleUtil.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_scaleArray_3) (defgeneric jm_scaleArray_3 (this p1 p2 p3)))
(defmethod jm_scaleArray_3 ((this ImageJ2MEScaleUtil) _images _width _height)
  (declare (ignorable this _images _width _height))
  (let (_scaledImages _index)
  (declare (ignorable _scaledImages _index))
    (block jreturn
        (setf _scaledImages (JR.newArray nil (length _images)))
        (progn
            (setf _index (length _images))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf (aref _scaledImages _index) (jm_scale_3 this (aref _images _index) _width _height))))))
        (return-from jreturn _scaledImages))))

    
(unless (fboundp 'jm_scale_3) (defgeneric jm_scale_3 (this p1 p2 p3)))
(defmethod jm_scale_3 ((this ImageJ2MEScaleUtil) _image _width _height)
  (declare (ignorable this _image _width _height))
  (let (_scaledImage)
  (declare (ignorable _scaledImage))
    (block jreturn
        (setf _scaledImage (jm_createImageWH_4 (ImageCopyUtil.jm_getInstance_0) _image _width _height t))
        (return-from jreturn _scaledImage))))


(JR.classPackage "ImageJ2MEScaleUtil" "org.allbinary.media.image")

