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

(defclass OpenGLESGL11ExtImageFactory (OpenGLImageFactory)
  ())

(defun OpenGLESGL11ExtImageFactory.jnew_0 ()
  (let ((this (make-instance 'OpenGLESGL11ExtImageFactory)))
    (OpenGLESGL11ExtImageFactory.jinit_0 this)
    this))

(defun OpenGLESGL11ExtImageFactory.jinit_0 (this)
  (JR.superInit "OpenGLImageFactory" 0 this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (defgeneric jm_getInstance_3 (this p1 p2 p3)))
(defmethod jm_getInstance_3 ((this OpenGLESGL11ExtImageFactory) _image _bitmapFactory _textureFactory)
  (declare (ignorable this _image _bitmapFactory _textureFactory))
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLESGL11ExtImage.jnew_3 _image _bitmapFactory _textureFactory)))))
(JR.inheritStatics "OpenGLESGL11ExtImageFactory" "OpenGLImageFactory")


(JR.classPackage "OpenGLESGL11ExtImageFactory" "org.allbinary.image.opengles")

