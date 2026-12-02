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

(defclass LinePathRelativeAnimation (LinePathAnimation)
  ())

(defvar LinePathRelativeAnimation.jcell_instanceC :jnone)
(defun LinePathRelativeAnimation.jstatic_instanceC ()
  (when (eq LinePathRelativeAnimation.jcell_instanceC :jnone) (setf LinePathRelativeAnimation.jcell_instanceC (LinePathRelativeAnimation.jnew_0)))
  LinePathRelativeAnimation.jcell_instanceC)
(defun (setf LinePathRelativeAnimation.jstatic_instanceC) (value) (setf LinePathRelativeAnimation.jcell_instanceC value))

(defun LinePathRelativeAnimation.jnew_0 ()
  (let ((this (make-instance 'LinePathRelativeAnimation)))
    (LinePathRelativeAnimation.jinit_0 this)
    this))

(defun LinePathRelativeAnimation.jinit_0 (this)
  (JR.superInit "LinePathAnimation" 0 this)
  this)

    
(defun LinePathRelativeAnimation.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (LinePathRelativeAnimation.jstatic_instanceC)))))

    
(unless (fboundp 'jm_paint_4) (defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(defmethod jm_paint_4 ((this LinePathRelativeAnimation) _graphics _point _nextPoint _tiledLayer)
  (declare (ignorable this _graphics _point _nextPoint _tiledLayer))
  (let ()
    (block jreturn
        (jm_drawLine_4 _graphics (JR.i32 (- (jm_getX_0 _nextPoint) (jm_getXP_0 _tiledLayer))) (JR.i32 (- (jm_getY_0 _nextPoint) (jm_getYP_0 _tiledLayer))) (JR.i32 (- (jm_getX_0 _point) (jm_getXP_0 _tiledLayer))) (JR.i32 (- (jm_getY_0 _point) (jm_getYP_0 _tiledLayer)))))))
(JR.inheritStatics "LinePathRelativeAnimation" "LinePathAnimation")


(JR.classPackage "LinePathRelativeAnimation" "org.allbinary.game.layer")

