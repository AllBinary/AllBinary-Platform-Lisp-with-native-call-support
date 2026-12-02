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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LinePathAnimation (JObject)
  ())

(defvar LinePathAnimation.jcell_instance :jnone)
(defun LinePathAnimation.jstatic_instance ()
  (when (eq LinePathAnimation.jcell_instance :jnone) (setf LinePathAnimation.jcell_instance (LinePathAnimation.jnew_0)))
  LinePathAnimation.jcell_instance)
(defun (setf LinePathAnimation.jstatic_instance) (value) (setf LinePathAnimation.jcell_instance value))

(defun LinePathAnimation.jnew_0 ()
  (let ((this (make-instance 'LinePathAnimation)))
    (LinePathAnimation.jinit_0 this)
    this))

(defun LinePathAnimation.jinit_0 (this)
  this)

    
(defun LinePathAnimation.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (LinePathAnimation.jstatic_instance)))))

    
(unless (fboundp 'jm_paint_4) (defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(defmethod jm_paint_4 ((this LinePathAnimation) _graphics _point _nextPoint _tiledLayer)
  (declare (ignorable this _graphics _point _nextPoint _tiledLayer))
  (let ()
    (block jreturn
        (jm_drawLine_4 _graphics (jm_getX_0 _nextPoint) (jm_getY_0 _nextPoint) (jm_getX_0 _point) (jm_getY_0 _point)))))


(JR.classPackage "LinePathAnimation" "org.allbinary.game.layer")

