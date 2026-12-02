;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.image

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Shares image operations between the SWT and OpenGL implementations. 
(defclass SwtOpenGLESImageBridge (JObject)
  ())

    
(defun SwtOpenGLESImageBridge.jnew_0 ()
  (let ((this (make-instance 'SwtOpenGLESImageBridge)))
    (SwtOpenGLESImageBridge.jinit_0 this)
    this))

(defun SwtOpenGLESImageBridge.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(defun SwtOpenGLESImageBridge.jm_addImage_2 (_util _image)
  (declare (ignorable _util _image))
  (let ()
    (block jreturn
        (return-from jreturn (jm_addImage_1 _util _image)))))

    
(defun SwtOpenGLESImageBridge.jm_isCustomScaling_2 (_util _image)
  (declare (ignorable _util _image))
  (let ()
    (block jreturn
        (return-from jreturn (jm_isCustomScaling_1 _util _image)))))

    
(defun SwtOpenGLESImageBridge.jm_getOpenGLESImage_1 (_image)
  (declare (ignorable _image))
  (let ()
    (block jreturn
        (return-from jreturn _image))))

    
(defun SwtOpenGLESImageBridge.jm_getBitmapImage_1 (_image)
  (declare (ignorable _image))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getImage_0 (slot-value _image 'f_openGLBitmap))))))

    
(defun SwtOpenGLESImageBridge.jm_asImage_1 (_image)
  (declare (ignorable _image))
  (let ()
    (block jreturn
        (return-from jreturn _image))))


(JR.classPackage "SwtOpenGLESImageBridge" "org.allbinary.media.image")

