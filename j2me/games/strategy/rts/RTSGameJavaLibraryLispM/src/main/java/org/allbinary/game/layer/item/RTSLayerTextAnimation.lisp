;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer.item

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RTSLayerTextAnimation (Animation)
  ((f_image :initform nil)
   (f_text :initform nil)
   (f_myFontProcessor :initform nil)
   (f_fontHeight :initform 0)))

    
(defun RTSLayerTextAnimation.jnew_2 (_text _image)
  (declare (ignorable _text _image))
  (let ((this (make-instance 'RTSLayerTextAnimation)))
    (RTSLayerTextAnimation.jinit_2 this _text _image)
    this))

(defun RTSLayerTextAnimation.jinit_2 (this _text _image)
  (declare (ignorable this _text _image))
  (JR.superInit "Animation" 0 this)
    
    
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_fontHeight) 0)
  (let ()
    (block jreturn
        (setf (slot-value this 'f_text) _text)
        (setf (slot-value this 'f_image) _image)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this RTSLayerTextAnimation) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
        (setf _font (jm_getFont_0 _graphics))
        (setf (slot-value this 'f_fontHeight) (jm_getHeight_0 _font))
        (setf (slot-value this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paintXY_3) (defgeneric jm_paintXY_3 (this p1 p2 p3)))
(defmethod jm_paintXY_3 ((this RTSLayerTextAnimation) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_adjustedCostY)
  (declare (ignorable _adjustedCostY))
    (block jreturn
        (jm_process_1 (slot-value this 'f_myFontProcessor) _graphics)
        (call-next-method this _graphics _x _y)
        (setf _adjustedCostY (JR.i32 (- (jm_getHeight_0 (slot-value this 'f_image)) (slot-value this 'f_fontHeight))))
        (jm_drawString_4 _graphics (slot-value this 'f_text) _x (JR.i32 (+ _y _adjustedCostY)) 0))))
(JR.inheritStatics "RTSLayerTextAnimation" "Animation")
(JR.inheritStatics "RTSLayerTextAnimation" "UpdateMyFontInterface")


(JR.classPackage "RTSLayerTextAnimation" "org.allbinary.game.layer.item")

