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
;;;; package org.allbinary.input.motion.button

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass MultitouchReleaseHelper (ReleaseHelper)
  ())

    
(defun MultitouchReleaseHelper.jnew_1 (_touchButtonRecognizer)
  (declare (ignorable _touchButtonRecognizer))
  (let ((this (make-instance 'MultitouchReleaseHelper)))
    (MultitouchReleaseHelper.jinit_1 this _touchButtonRecognizer)
    this))

(defun MultitouchReleaseHelper.jinit_1 (this _touchButtonRecognizer)
  (declare (ignorable this _touchButtonRecognizer))
  (let ()
    (block jreturn
        (progn (JR.superInit "ReleaseHelper" 1 this _touchButtonRecognizer) nil)))
  this)

    
(unless (fboundp 'jm_release_2) (defgeneric jm_release_2 (this p1 p2)))
(defmethod jm_release_2 ((this MultitouchReleaseHelper) _touchButtonInput _deviceId)
  (declare (ignorable this _touchButtonInput _deviceId))
  (let (_cancelTouchButtonInput _nextTouchButtonInput _gameKeyEvent _index)
  (declare (ignorable _cancelTouchButtonInput _nextTouchButtonInput _gameKeyEvent _index))
    (block jreturn
        (setf _cancelTouchButtonInput (jm_getCancel_1 (CancelTouchButtonInputFactory.jm_getInstance_0) _touchButtonInput))
        (setf _nextTouchButtonInput nil)
        (setf _gameKeyEvent nil)
        (progn
            (setf _index (JR.i32 (- (jm_size_0 (slot-value (slot-value this 'f_touchButtonRecognizer) 'f_currentlyPressedTouchButtonSingleton)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _nextTouchButtonInput (jm_get_1 (slot-value (slot-value this 'f_touchButtonRecognizer) 'f_currentlyPressedTouchButtonSingleton) _index))
            (if (eq _cancelTouchButtonInput _nextTouchButtonInput)
                (progn
                (setf _gameKeyEvent (jm_getGameKeyEvent_0 _nextTouchButtonInput))
                (jm_fireEvent_1 (slot-value (slot-value this 'f_touchButtonRecognizer) 'f_upGameKeyEventHandler) _gameKeyEvent)
                (jm_fireEvent_1 (jm_getInstanceForDevice_1 (slot-value (slot-value this 'f_touchButtonRecognizer) 'f_upGameKeyEventHandler) _deviceId) _gameKeyEvent)
                (jm_removeAt_1 (slot-value (slot-value this 'f_touchButtonRecognizer) 'f_currentlyPressedTouchButtonSingleton) _index))))
                (setf _index (JR.i32 (- _index 1)))))))))
(JR.inheritStatics "MultitouchReleaseHelper" "ReleaseHelper")


(JR.classPackage "MultitouchReleaseHelper" "org.allbinary.input.motion.button")

