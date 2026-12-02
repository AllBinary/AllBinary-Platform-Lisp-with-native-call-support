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
;;;; package org.allbinary.game.layer.special

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SpecialGameInputProcessor (GameInputProcessor)
  ((f_collidableDestroyableDamageableLayer :initform nil)))

    
(defun SpecialGameInputProcessor.jnew_1 (_collidableDestroyableDamageableLayer)
  (declare (ignorable _collidableDestroyableDamageableLayer))
  (let ((this (make-instance 'SpecialGameInputProcessor)))
    (SpecialGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
    this))

(defun SpecialGameInputProcessor.jinit_1 (this _collidableDestroyableDamageableLayer)
  (declare (ignorable this _collidableDestroyableDamageableLayer))
  (JR.superInit "GameInputProcessor" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_collidableDestroyableDamageableLayer) _collidableDestroyableDamageableLayer)))
  this)
(JR.inheritStatics "SpecialGameInputProcessor" "GameInputProcessor")


(JR.classPackage "SpecialGameInputProcessor" "org.allbinary.game.layer.special")

