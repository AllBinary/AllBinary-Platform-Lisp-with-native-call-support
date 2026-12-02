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

(defclass GameInputProcessorInterface (JObject)
  ())

(defun GameInputProcessorInterface.jnew_0 ()
  (let ((this (make-instance 'GameInputProcessorInterface)))
    (GameInputProcessorInterface.jinit_0 this)
    this))

(defun GameInputProcessorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onInput_1) (defgeneric jm_onInput_1 (this p1)))
(defmethod jm_onInput_1 ((this GameInputProcessorInterface) _list)
  (declare (ignorable this _list))
  (error (JR.newException "AbstractMethodError" "onInput")))


(JR.classPackage "GameInputProcessorInterface" "org.allbinary.game.input")

