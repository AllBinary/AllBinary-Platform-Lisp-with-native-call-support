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

(defclass LapWidget (BasicHud)
  ((f_LAP_STR :initform nil)
   (f_OF_STR :initform nil)
   (f_string :initform nil)))

    
(defun LapWidget.jnew_3 (_location _direction _basicColor)
  (declare (ignorable _location _direction _basicColor))
  (let ((this (make-instance 'LapWidget)))
    (LapWidget.jinit_3 this _location _direction _basicColor)
    this))

(defun LapWidget.jinit_3 (this _location _direction _basicColor)
  (declare (ignorable this _location _direction _basicColor))
  (let ()
    (block jreturn
        (progn (JR.superInit "BasicHud" 4 this _location _direction 2 _basicColor)
    (setf (slot-value this 'f_LAP_STR) "Lap ")
    (setf (slot-value this 'f_OF_STR) " of ")
    (setf (slot-value this 'f_string) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) nil)
        (setf (slot-value this 'f_updateMaxHeight) 15)
        (setf (slot-value this 'f_updateMaxWidth) 40)))
  this)

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this LapWidget) _lapInfo)
  (declare (ignorable this _lapInfo))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_delete_2 _stringBuffer 0 (jm_length_0 _stringBuffer))
        (jm_append_1 _stringBuffer (slot-value this 'f_LAP_STR))
        (jm_appendint_1 _stringBuffer (jm_getCurrentLap_0 _lapInfo))
        (jm_append_1 _stringBuffer (slot-value this 'f_OF_STR))
        (jm_appendint_1 _stringBuffer (jm_getTotalLaps_0 _lapInfo))
        (setf (slot-value this 'f_string) (jm_toString_0 _stringBuffer)))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this LapWidget) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_paintString_2 this _graphics (slot-value this 'f_string)))))
(JR.inheritStatics "LapWidget" "BasicHud")


(JR.classPackage "LapWidget" "org.allbinary.game.layer.hud.basic")

