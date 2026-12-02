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

(defclass ScrollMapGameInputProcessor (GameInputProcessor)
  ((f_scrollMapPlayerGameInput :initform nil)))

    
(defun ScrollMapGameInputProcessor.jnew_1 (_scrollMapPlayerGameInput)
  (declare (ignorable _scrollMapPlayerGameInput))
  (let ((this (make-instance 'ScrollMapGameInputProcessor)))
    (ScrollMapGameInputProcessor.jinit_1 this _scrollMapPlayerGameInput)
    this))

(defun ScrollMapGameInputProcessor.jinit_1 (this _scrollMapPlayerGameInput)
  (declare (ignorable this _scrollMapPlayerGameInput))
  (JR.superInit "GameInputProcessor" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_scrollMapPlayerGameInput) _scrollMapPlayerGameInput)))
  this)
(JR.inheritStatics "ScrollMapGameInputProcessor" "GameInputProcessor")


(JR.classPackage "ScrollMapGameInputProcessor" "org.allbinary.game.input")

