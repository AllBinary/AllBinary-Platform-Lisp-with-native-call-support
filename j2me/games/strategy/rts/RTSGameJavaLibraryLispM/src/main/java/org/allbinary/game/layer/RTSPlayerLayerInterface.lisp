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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RTSPlayerLayerInterface (JObject)
  ())

(defun RTSPlayerLayerInterface.jnew_0 ()
  (let ((this (make-instance 'RTSPlayerLayerInterface)))
    (RTSPlayerLayerInterface.jinit_0 this)
    this))

(defun RTSPlayerLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getCapital_0) (defgeneric jm_getCapital_0 (this)))
(defmethod jm_getCapital_0 ((this RTSPlayerLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getCapital")))

    
(unless (fboundp 'jm_getRTSFormInput_0) (defgeneric jm_getRTSFormInput_0 (this)))
(defmethod jm_getRTSFormInput_0 ((this RTSPlayerLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getRTSFormInput")))

    
(unless (fboundp 'jm_add_1) (defgeneric jm_add_1 (this p1)))
(defmethod jm_add_1 ((this RTSPlayerLayerInterface) _sound)
  (declare (ignorable this _sound))
  (error (JR.newException "AbstractMethodError" "add")))

    
(unless (fboundp 'jm_getPlayerOwnedRTSLayers_0) (defgeneric jm_getPlayerOwnedRTSLayers_0 (this)))
(defmethod jm_getPlayerOwnedRTSLayers_0 ((this RTSPlayerLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getPlayerOwnedRTSLayers")))

    
(unless (fboundp 'jm_implmentsArtificialIntelligenceCompositeInterface_0) (defgeneric jm_implmentsArtificialIntelligenceCompositeInterface_0 (this)))
(defmethod jm_implmentsArtificialIntelligenceCompositeInterface_0 ((this RTSPlayerLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "implmentsArtificialIntelligenceCompositeInterface")))
(JR.inheritStatics "RTSPlayerLayerInterface" "GameNotificationHudCompositeInterface")
(JR.inheritStatics "RTSPlayerLayerInterface" "BuildMenuCompositeInterface")
(JR.inheritStatics "RTSPlayerLayerInterface" "PlayerGameInputCompositeInterface")
(JR.inheritStatics "RTSPlayerLayerInterface" "DestroyedEventListenerInterface")
(JR.inheritStatics "RTSPlayerLayerInterface" "TickableInterface")
(JR.inheritStatics "RTSPlayerLayerInterface" "PathFindingLayerInterface")


(JR.classPackage "RTSPlayerLayerInterface" "org.allbinary.game.layer")

