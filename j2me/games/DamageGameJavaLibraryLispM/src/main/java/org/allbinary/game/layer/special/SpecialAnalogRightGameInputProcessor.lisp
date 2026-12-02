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

(defclass SpecialAnalogRightGameInputProcessor (SpecialGameInputProcessor)
  ())

    
(defun SpecialAnalogRightGameInputProcessor.jnew_1 (_collidableDestroyableDamageableLayer)
  (declare (ignorable _collidableDestroyableDamageableLayer))
  (let ((this (make-instance 'SpecialAnalogRightGameInputProcessor)))
    (SpecialAnalogRightGameInputProcessor.jinit_1 this _collidableDestroyableDamageableLayer)
    this))

(defun SpecialAnalogRightGameInputProcessor.jinit_1 (this _collidableDestroyableDamageableLayer)
  (declare (ignorable this _collidableDestroyableDamageableLayer))
  (let ()
    (block jreturn
        (progn (JR.superInit "SpecialGameInputProcessor" 1 this _collidableDestroyableDamageableLayer) nil)))
  this)

    
(unless (fboundp 'jm_processAnalog_3) (defgeneric jm_processAnalog_3 (this p1 p2 p3)))
(defmethod jm_processAnalog_3 ((this SpecialAnalogRightGameInputProcessor) _allbinaryLayerManager _gameKeyEvent _xAnalogValue)
  (declare (ignorable this _allbinaryLayerManager _gameKeyEvent _xAnalogValue))
  (let ()
    (block jreturn
        (jm_rightAnalog_1 (slot-value this 'f_collidableDestroyableDamageableLayer) _xAnalogValue))))
(JR.inheritStatics "SpecialAnalogRightGameInputProcessor" "SpecialGameInputProcessor")


(JR.classPackage "SpecialAnalogRightGameInputProcessor" "org.allbinary.game.layer.special")

