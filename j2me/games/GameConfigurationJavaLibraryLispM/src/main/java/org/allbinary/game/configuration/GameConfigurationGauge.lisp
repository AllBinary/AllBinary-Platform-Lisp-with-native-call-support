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
;;;; package org.allbinary.game.configuration

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GameConfigurationGauge (Gauge)
  ())

    
(defun GameConfigurationGauge.jnew_1 (_gameConfiguration)
  (declare (ignorable _gameConfiguration))
  (let ((this (make-instance 'GameConfigurationGauge)))
    (GameConfigurationGauge.jinit_1 this _gameConfiguration)
    this))

(defun GameConfigurationGauge.jinit_1 (this _gameConfiguration)
  (declare (ignorable this _gameConfiguration))
  (let ()
    (block jreturn
        (progn (JR.superInit "Gauge" 4 this (jm_getName_0 _gameConfiguration) (jm_booleanValue_0 (jm_isModifiable_0 _gameConfiguration)) (JR.i32 (- (jm_intValue_0 (jm_getMaxValue_0 _gameConfiguration)) (jm_intValue_0 (jm_getMinValue_0 _gameConfiguration)))) (JR.i32 (- (jm_intValue_0 (jm_getValue_0 _gameConfiguration)) (jm_intValue_0 (jm_getMinValue_0 _gameConfiguration))))) nil)))
  this)
(JR.inheritStatics "GameConfigurationGauge" "Gauge")


(JR.classPackage "GameConfigurationGauge" "org.allbinary.game.configuration")

