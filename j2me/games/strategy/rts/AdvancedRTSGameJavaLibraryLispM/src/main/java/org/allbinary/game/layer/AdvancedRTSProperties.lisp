;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AdvancedRTSProperties (JObject)
  ((f_shakeListener :initform nil)
   (f_vibration :initform nil)
   (f_duration :initform 0)
   (f_waypointBehaviorBase :initform nil)))

    
(defun AdvancedRTSProperties.jm_createPropertiesSimulated_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (AdvancedRTSProperties.jnew_4 (NoShakeAnimationListener.jstatic_NO_SHAKE_ANIMATION_LISTENER) (AllBinaryNoVibration.jstatic_NO_VIBRATION) 0 (WaypointBehaviorBase.jnew_0))))))

    
(defun AdvancedRTSProperties.jm_createProperties_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (AdvancedRTSProperties.jnew_4 (ShakeAnimationListenerFactory.jm_getInstance_0) (AllBinaryVibration.jm_getInstance_0) (JR.i32 (* (jm_intValue_0 (jm_getValue_0 (slot-value (GameConfigurationCentral.jm_getInstance_0) 'f_VIBRATION))) 100)) (WaypointBehaviorBase.jnew_0))))))

    
(defun AdvancedRTSProperties.jnew_4 (_shakeListener _vibration _duration _waypointBehaviorBase)
  (declare (ignorable _shakeListener _vibration _duration _waypointBehaviorBase))
  (let ((this (make-instance 'AdvancedRTSProperties)))
    (AdvancedRTSProperties.jinit_4 this _shakeListener _vibration _duration _waypointBehaviorBase)
    this))

(defun AdvancedRTSProperties.jinit_4 (this _shakeListener _vibration _duration _waypointBehaviorBase)
  (declare (ignorable this _shakeListener _vibration _duration _waypointBehaviorBase))
    
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_shakeListener) _shakeListener)
        (setf (slot-value this 'f_vibration) _vibration)
        (setf (slot-value this 'f_duration) _duration)
        (setf (slot-value this 'f_waypointBehaviorBase) _waypointBehaviorBase)))
  this)


(JR.classPackage "AdvancedRTSProperties" "org.allbinary.game.layer")

