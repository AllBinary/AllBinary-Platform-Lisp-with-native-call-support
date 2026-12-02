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
;;;; package org.allbinary.animation.image.sprite

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AdjustedSpriteIndexedAnimation (SpriteIndexedAnimation)
  ((f_dx :initform 0)
   (f_dy :initform 0)))

    
(defun AdjustedSpriteIndexedAnimation.jnew_6 (_sprite _image _basicColorArray _dx _dy _animationBehavior)
  (declare (ignorable _sprite _image _basicColorArray _dx _dy _animationBehavior))
  (let ((this (make-instance 'AdjustedSpriteIndexedAnimation)))
    (AdjustedSpriteIndexedAnimation.jinit_6 this _sprite _image _basicColorArray _dx _dy _animationBehavior)
    this))

(defun AdjustedSpriteIndexedAnimation.jinit_6 (this _sprite _image _basicColorArray _dx _dy _animationBehavior)
  (declare (ignorable this _sprite _image _basicColorArray _dx _dy _animationBehavior))
  (let ()
    (block jreturn
        (progn (JR.superInit "SpriteIndexedAnimation" 4 this _sprite _image _basicColorArray _animationBehavior)
    
     nil)
        (setf (slot-value this 'f_dx) _dx)
        (setf (slot-value this 'f_dy) _dy)))
  this)

    
(unless (fboundp 'jm_paintFrame_4) (defgeneric jm_paintFrame_4 (this p1 p2 p3 p4)))
(defmethod jm_paintFrame_4 ((this AdjustedSpriteIndexedAnimation) _graphics _frame _x _y)
  (declare (ignorable this _graphics _frame _x _y))
  (let ()
    (block jreturn
        (jm_setFrame_1 this _frame)
        (jm_setPosition_2 (slot-value this 'f_sprite) (JR.i32 (+ _x (slot-value this 'f_dx))) (JR.i32 (+ _y (slot-value this 'f_dy))))
        (jm_paint_1 this _graphics))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this AdjustedSpriteIndexedAnimation) _g _x _y)
  (declare (ignorable this _g _x _y))
  (let ()
    (block jreturn
        (jm_setPosition_2 (slot-value this 'f_sprite) (JR.i32 (+ _x (slot-value this 'f_dx))) (JR.i32 (+ _y (slot-value this 'f_dy))))
        (jm_paint_1 this _g))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this AdjustedSpriteIndexedAnimation) _g)
  (declare (ignorable this _g))
  (let ()
    (block jreturn
        (jm_setPosition_2 (slot-value this 'f_sprite) (slot-value this 'f_dx) (slot-value this 'f_dy))
        (call-next-method this _g))))
(JR.inheritStatics "AdjustedSpriteIndexedAnimation" "SpriteIndexedAnimation")


(JR.classPackage "AdjustedSpriteIndexedAnimation" "org.allbinary.animation.image.sprite")

