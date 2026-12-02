;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.unit

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass UnitGameInputProcessor (GameInputProcessor)
  ((f_unitLayer :initform nil)))

    
(defun UnitGameInputProcessor.jnew_1 (_unitLayer)
  (declare (ignorable _unitLayer))
  (let ((this (make-instance 'UnitGameInputProcessor)))
    (UnitGameInputProcessor.jinit_1 this _unitLayer)
    this))

(defun UnitGameInputProcessor.jinit_1 (this _unitLayer)
  (declare (ignorable this _unitLayer))
  (JR.superInit "GameInputProcessor" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_unitLayer) _unitLayer)))
  this)
(JR.inheritStatics "UnitGameInputProcessor" "GameInputProcessor")


(JR.classPackage "UnitGameInputProcessor" "org.allbinary.game.layer.unit")

