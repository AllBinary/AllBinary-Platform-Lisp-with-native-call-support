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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ScrollMapRightGameInputProcessor (ScrollMapGameInputProcessor)
  ())

    
(defun ScrollMapRightGameInputProcessor.jnew_1 (_scrollMapPlayerGameInput)
  (declare (ignorable _scrollMapPlayerGameInput))
  (let ((this (make-instance 'ScrollMapRightGameInputProcessor)))
    (ScrollMapRightGameInputProcessor.jinit_1 this _scrollMapPlayerGameInput)
    this))

(defun ScrollMapRightGameInputProcessor.jinit_1 (this _scrollMapPlayerGameInput)
  (declare (ignorable this _scrollMapPlayerGameInput))
  (let ()
    (block jreturn
        (progn (JR.superInit "ScrollMapGameInputProcessor" 1 this _scrollMapPlayerGameInput) nil)))
  this)

    
(unless (fboundp 'jm_processEvent_2) (defgeneric jm_processEvent_2 (this p1 p2)))
(defmethod jm_processEvent_2 ((this ScrollMapRightGameInputProcessor) _allbinaryLayerManager _gameKeyEvent)
  (declare (ignorable this _allbinaryLayerManager _gameKeyEvent))
  (let ()
    (block jreturn
        (jm_right_0 (slot-value this 'f_scrollMapPlayerGameInput)))))
(JR.inheritStatics "ScrollMapRightGameInputProcessor" "ScrollMapGameInputProcessor")


(JR.classPackage "ScrollMapRightGameInputProcessor" "org.allbinary.game.input")

