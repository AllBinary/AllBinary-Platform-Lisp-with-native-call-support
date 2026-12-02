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

(defclass OpenGLESGL11VBOImageFactory (OpenGLImageFactory)
  ())

(defun OpenGLESGL11VBOImageFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLESGL11VBOImageFactory)))
    (OpenGLESGL11VBOImageFactory.jinit_0 this)
    this))

(defun OpenGLESGL11VBOImageFactory.jinit_0 (this)
  (JR.superInit "OpenGLImageFactory" 0 this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (defgeneric jm_getInstance_3 (this p1 p2 p3)))
(defmethod jm_getInstance_3 ((this OpenGLESGL11VBOImageFactory) _image _bitmapFactory _textureFactory)
  (declare (ignorable this _image _bitmapFactory _textureFactory))
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLESGL10Image.jnew_3 _image _bitmapFactory _textureFactory)))))
(JR.inheritStatics "OpenGLESGL11VBOImageFactory" "OpenGLImageFactory")


(JR.classPackage "OpenGLESGL11VBOImageFactory" "org.allbinary.image.opengles")

