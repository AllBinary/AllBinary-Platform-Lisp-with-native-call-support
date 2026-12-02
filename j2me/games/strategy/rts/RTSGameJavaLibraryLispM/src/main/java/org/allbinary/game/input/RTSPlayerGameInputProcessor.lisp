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

(defclass RTSPlayerGameInputProcessor (GameInputProcessor)
  ((f_rtsPlayerGameInput :initform nil)))

    
(defun RTSPlayerGameInputProcessor.jnew_1 (_rtsPlayerGameInput)
  (declare (ignorable _rtsPlayerGameInput))
  (let ((this (make-instance 'RTSPlayerGameInputProcessor)))
    (RTSPlayerGameInputProcessor.jinit_1 this _rtsPlayerGameInput)
    this))

(defun RTSPlayerGameInputProcessor.jinit_1 (this _rtsPlayerGameInput)
  (declare (ignorable this _rtsPlayerGameInput))
  (JR.superInit "GameInputProcessor" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_rtsPlayerGameInput) _rtsPlayerGameInput)))
  this)
(JR.inheritStatics "RTSPlayerGameInputProcessor" "GameInputProcessor")


(JR.classPackage "RTSPlayerGameInputProcessor" "org.allbinary.game.input")

