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
;;;; package org.allbinary.game.layer.hud.basic

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;super.paint(graphics, positionString, currentPostString, offset2, offset);
(defclass PositionWidget (BasicHud)
  ((f_position :initform 0)
   (f_positionString :initform nil)))

    
(defun PositionWidget.jnew_4 (_position _location _direction _basicColor)
  (declare (ignorable _position _location _direction _basicColor))
  (let ((this (make-instance 'PositionWidget)))
    (PositionWidget.jinit_4 this _position _location _direction _basicColor)
    this))

(defun PositionWidget.jinit_4 (this _position _location _direction _basicColor)
  (declare (ignorable this _position _location _direction _basicColor))
  (let ()
    (block jreturn
        (progn (JR.superInit "BasicHud" 4 this _location _direction 2 _basicColor)
    
    (setf (slot-value this 'f_positionString) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) nil)
        (setf (slot-value this 'f_updateMaxHeight) 10)
        (setf (slot-value this 'f_updateMaxWidth) 40)))
  this)

    
(unless (fboundp 'jm_get_0) (defgeneric jm_get_0 (this)))
(defmethod jm_get_0 ((this PositionWidget))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_position)))))

    
(unless (fboundp 'jm_set_1) (defgeneric jm_set_1 (this p1)))
(defmethod jm_set_1 ((this PositionWidget) _position)
  (declare (ignorable this _position))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_position) _position)
        (setf (slot-value this 'f_positionString) (PositionWidget.jm_toString_1 (jm_get_0 this))))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this PositionWidget) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_paintString_2 this _graphics (slot-value this 'f_positionString)))))

    
(defun PositionWidget.jm_toString_1 (_position)
  (declare (ignorable _position))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (JR.str _position))
        (if (= _position 1)
            (progn
            (jm_append_1 _stringBuffer "st"))
            (if (= _position 2)
            (progn
            (jm_append_1 _stringBuffer "nd"))
            (if (= _position 3)
            (progn
            (jm_append_1 _stringBuffer "rd"))
            (progn
            (jm_append_1 _stringBuffer "th")))))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))
(JR.inheritStatics "PositionWidget" "BasicHud")


(JR.classPackage "PositionWidget" "org.allbinary.game.layer.hud.basic")

