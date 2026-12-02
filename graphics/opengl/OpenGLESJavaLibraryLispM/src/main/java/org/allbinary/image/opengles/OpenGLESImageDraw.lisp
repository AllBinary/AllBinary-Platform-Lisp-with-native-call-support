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
;;;; package org.allbinary.image.opengles

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLESImageDraw (JObject)
  ())

(defvar OpenGLESImageDraw.jcell_instance :jnone)
(defun OpenGLESImageDraw.jstatic_instance ()
  (when (eq OpenGLESImageDraw.jcell_instance :jnone) (setf OpenGLESImageDraw.jcell_instance (OpenGLESImageDraw.jnew_0)))
  OpenGLESImageDraw.jcell_instance)
(defun (setf OpenGLESImageDraw.jstatic_instance) (value) (setf OpenGLESImageDraw.jcell_instance value))

(defun OpenGLESImageDraw.jnew_0 ()
  (let ((this (make-instance 'OpenGLESImageDraw)))
    (OpenGLESImageDraw.jinit_0 this)
    this))

(defun OpenGLESImageDraw.jinit_0 (this)
  this)

    
(defun OpenGLESImageDraw.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLESImageDraw.jstatic_instance)))))

    
(unless (fboundp 'jm_drawRegion_9) (defgeneric jm_drawRegion_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(defmethod jm_drawRegion_9 ((this OpenGLESImageDraw) _gl _viewHeight _x_src _y_src _width _height _x _y _z)
  (declare (ignorable this _gl _viewHeight _x_src _y_src _width _height _x _y _z))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_draw_4) (defgeneric jm_draw_4 (this p1 p2 p3 p4)))
(defmethod jm_draw_4 ((this OpenGLESImageDraw) _gl _x _y _z)
  (declare (ignorable this _gl _x _y _z))
  (let ()
    (block jreturn nil)))


(JR.classPackage "OpenGLESImageDraw" "org.allbinary.image.opengles")

