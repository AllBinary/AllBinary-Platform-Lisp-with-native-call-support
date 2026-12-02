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
;;;; package org.allbinary.game.paint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;SwtToJ2ME
(defclass FullScreenPaintable (Paintable)
  ((f_displayInfo :initform nil)
   (f_myFontProcessor :initform nil)
   (f_FULLSCREEN_TEXT :initform nil)
   (f_anchor :initform 0)
   (f_Y :initform 0)
   (f_beginWidth :initform 0)))

    
(defun FullScreenPaintable.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (FullScreenPaintable.jnew_0)))))

    
(defun FullScreenPaintable.jnew_0 ()
  (let ((this (make-instance 'FullScreenPaintable)))
    (FullScreenPaintable.jinit_0 this)
    this))

(defun FullScreenPaintable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_displayInfo) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_FULLSCREEN_TEXT) "F11 - Toggle Fullscreen")
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT))
    
    
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (defgeneric jm_updateMeasurement_1 (this p1)))
(defmethod jm_updateMeasurement_1 ((this FullScreenPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let (_font)
  (declare (ignorable _font))
    (block jreturn
        (setf _font (jm_getFont_0 _graphics))
        (setf (slot-value this 'f_Y) (JR.i32 (* 4 (jm_getHeight_0 _font))))
        (setf (slot-value this 'f_beginWidth) (ash (jm_stringWidth_1 _font (slot-value this 'f_FULLSCREEN_TEXT)) (- (logand 1 31))))
        (setf (slot-value this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this FullScreenPaintable) _graphics)
  (declare (ignorable this _graphics))
  (let (_halfWidth _height)
  (declare (ignorable _halfWidth _height))
    (block jreturn
        (jm_process_1 (slot-value this 'f_myFontProcessor) _graphics)
        (setf _halfWidth (jm_getLastHalfWidth_0 (slot-value this 'f_displayInfo)))
        (setf _height (jm_getLastHeight_0 (slot-value this 'f_displayInfo)))
        (jm_drawString_4 _graphics (slot-value this 'f_FULLSCREEN_TEXT) (JR.i32 (- _halfWidth (slot-value this 'f_beginWidth))) (JR.i32 (- _height (slot-value this 'f_Y))) (slot-value this 'f_anchor)))))
(JR.inheritStatics "FullScreenPaintable" "Paintable")
(JR.inheritStatics "FullScreenPaintable" "UpdateMyFontInterface")


(JR.classPackage "FullScreenPaintable" "org.allbinary.game.paint")

