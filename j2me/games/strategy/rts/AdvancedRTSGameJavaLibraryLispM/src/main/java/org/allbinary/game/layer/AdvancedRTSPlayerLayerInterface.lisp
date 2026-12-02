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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AdvancedRTSPlayerLayerInterface (JObject)
  ())

(defun AdvancedRTSPlayerLayerInterface.jnew_0 ()
  (let ((this (make-instance 'AdvancedRTSPlayerLayerInterface)))
    (AdvancedRTSPlayerLayerInterface.jinit_0 this)
    this))

(defun AdvancedRTSPlayerLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getAdvancedPlayerOwnedRTSLayers_0) (defgeneric jm_getAdvancedPlayerOwnedRTSLayers_0 (this)))
(defmethod jm_getAdvancedPlayerOwnedRTSLayers_0 ((this AdvancedRTSPlayerLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getAdvancedPlayerOwnedRTSLayers")))

    
(unless (fboundp 'jm_isLocalPlayer_0) (defgeneric jm_isLocalPlayer_0 (this)))
(defmethod jm_isLocalPlayer_0 ((this AdvancedRTSPlayerLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "isLocalPlayer")))

    
(unless (fboundp 'jm_getGameType_0) (defgeneric jm_getGameType_0 (this)))
(defmethod jm_getGameType_0 ((this AdvancedRTSPlayerLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getGameType")))

    
(unless (fboundp 'jm_getDecalBasicColor_0) (defgeneric jm_getDecalBasicColor_0 (this)))
(defmethod jm_getDecalBasicColor_0 ((this AdvancedRTSPlayerLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getDecalBasicColor")))
(JR.inheritStatics "AdvancedRTSPlayerLayerInterface" "RTSPlayerLayerInterface")


(JR.classPackage "AdvancedRTSPlayerLayerInterface" "org.allbinary.game.layer")

