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
;;;; package org.allbinary.game.displayable.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GameCanvasNonBotPaintable (Paintable)
  ((f_gameCanvas :initform nil)))

    
(defun GameCanvasNonBotPaintable.jnew_1 (_gameCanvas)
  (declare (ignorable _gameCanvas))
  (let ((this (make-instance 'GameCanvasNonBotPaintable)))
    (GameCanvasNonBotPaintable.jinit_1 this _gameCanvas)
    this))

(defun GameCanvasNonBotPaintable.jinit_1 (this _gameCanvas)
  (declare (ignorable this _gameCanvas))
  (JR.superInit "Paintable" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_gameCanvas) _gameCanvas)))
  this)

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this GameCanvasNonBotPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_nonBotPaint_1 (slot-value this 'f_gameCanvas) _graphics))))
(JR.inheritStatics "GameCanvasNonBotPaintable" "Paintable")


(JR.classPackage "GameCanvasNonBotPaintable" "org.allbinary.game.displayable.canvas")

