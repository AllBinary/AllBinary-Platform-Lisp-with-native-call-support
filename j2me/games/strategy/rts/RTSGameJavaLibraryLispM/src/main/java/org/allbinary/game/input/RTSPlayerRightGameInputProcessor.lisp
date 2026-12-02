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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RTSPlayerRightGameInputProcessor (RTSPlayerGameInputProcessor)
  ())

    
(defun RTSPlayerRightGameInputProcessor.jnew_1 (_rtsPlayerGameInput)
  (declare (ignorable _rtsPlayerGameInput))
  (let ((this (make-instance 'RTSPlayerRightGameInputProcessor)))
    (RTSPlayerRightGameInputProcessor.jinit_1 this _rtsPlayerGameInput)
    this))

(defun RTSPlayerRightGameInputProcessor.jinit_1 (this _rtsPlayerGameInput)
  (declare (ignorable this _rtsPlayerGameInput))
  (let ()
    (block jreturn
        (progn (JR.superInit "RTSPlayerGameInputProcessor" 1 this _rtsPlayerGameInput) nil)))
  this)

    
(unless (fboundp 'jm_processEvent_2) (defgeneric jm_processEvent_2 (this p1 p2)))
(defmethod jm_processEvent_2 ((this RTSPlayerRightGameInputProcessor) _allbinaryLayerManager _gameKeyEvent)
  (declare (ignorable this _allbinaryLayerManager _gameKeyEvent))
  (let ()
    (block jreturn
        (jm_right_0 (slot-value this 'f_rtsPlayerGameInput)))))
(JR.inheritStatics "RTSPlayerRightGameInputProcessor" "RTSPlayerGameInputProcessor")


(JR.classPackage "RTSPlayerRightGameInputProcessor" "org.allbinary.game.input")

