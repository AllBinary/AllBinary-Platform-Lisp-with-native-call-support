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
;;;; package min3d.core

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass Renderer (JObject)
  ())

(defun Renderer.jnew_0 ()
  (let ((this (make-instance 'Renderer)))
    (Renderer.jinit_0 this)
    this))

(defun Renderer.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onSurfaceCreated_2) (defgeneric jm_onSurfaceCreated_2 (this p1 p2)))
(defmethod jm_onSurfaceCreated_2 ((this Renderer) _gl _config)
  (declare (ignorable this _gl _config))
  (error (JR.newException "AbstractMethodError" "onSurfaceCreated")))

    
(unless (fboundp 'jm_onSurfaceChanged_3) (defgeneric jm_onSurfaceChanged_3 (this p1 p2 p3)))
(defmethod jm_onSurfaceChanged_3 ((this Renderer) _gl _width _height)
  (declare (ignorable this _gl _width _height))
  (error (JR.newException "AbstractMethodError" "onSurfaceChanged")))

    
(unless (fboundp 'jm_onDrawFrame_1) (defgeneric jm_onDrawFrame_1 (this p1)))
(defmethod jm_onDrawFrame_1 ((this Renderer) _gl)
  (declare (ignorable this _gl))
  (error (JR.newException "AbstractMethodError" "onDrawFrame")))


(JR.classPackage "Renderer" "min3d.core")

