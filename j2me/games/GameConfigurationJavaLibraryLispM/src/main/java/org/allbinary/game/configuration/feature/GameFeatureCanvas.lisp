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
;;;; package org.allbinary.game.configuration.feature

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GameFeatureCanvas (Canvas)
  ())

    
(defun GameFeatureCanvas.jnew_0 ()
  (let ((this (make-instance 'GameFeatureCanvas)))
    (GameFeatureCanvas.jinit_0 this)
    this))

(defun GameFeatureCanvas.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "Canvas" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this GameFeatureCanvas) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GameFeatureCanvas" "Canvas")


(JR.classPackage "GameFeatureCanvas" "org.allbinary.game.configuration.feature")

