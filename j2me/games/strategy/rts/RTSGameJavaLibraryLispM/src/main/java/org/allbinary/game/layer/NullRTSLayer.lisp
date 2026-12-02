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

(defclass NullRTSLayer (NullPathFindingLayer)
  ())

(defvar NullRTSLayer.jcell_NULL_RTS_LAYER :jnone)
(defun NullRTSLayer.jstatic_NULL_RTS_LAYER ()
  (when (eq NullRTSLayer.jcell_NULL_RTS_LAYER :jnone) (setf NullRTSLayer.jcell_NULL_RTS_LAYER (NullRTSLayer.jnew_0)))
  NullRTSLayer.jcell_NULL_RTS_LAYER)
(defun (setf NullRTSLayer.jstatic_NULL_RTS_LAYER) (value) (setf NullRTSLayer.jcell_NULL_RTS_LAYER value))

(defun NullRTSLayer.jnew_0 ()
  (let ((this (make-instance 'NullRTSLayer)))
    (NullRTSLayer.jinit_0 this)
    this))

(defun NullRTSLayer.jinit_0 (this)
  (JR.superInit "NullPathFindingLayer" 0 this)
  this)

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this NullRTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_processInput_1) (defgeneric jm_processInput_1 (this p1)))
(defmethod jm_processInput_1 ((this NullRTSLayer) _layerManager)
  (declare (ignorable this _layerManager))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_initInputProcessors_0) (defgeneric jm_initInputProcessors_0 (this)))
(defmethod jm_initInputProcessors_0 ((this NullRTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGameNotificationHud_0) (defgeneric jm_getGameNotificationHud_0 (this)))
(defmethod jm_getGameNotificationHud_0 ((this NullRTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentScrollSelectionForm_0) (defgeneric jm_getCurrentScrollSelectionForm_0 (this)))
(defmethod jm_getCurrentScrollSelectionForm_0 ((this NullRTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setCurrentScrollSelectionForm_1) (defgeneric jm_setCurrentScrollSelectionForm_1 (this p1)))
(defmethod jm_setCurrentScrollSelectionForm_1 ((this NullRTSLayer) _currentScrollSelectionForm)
  (declare (ignorable this _currentScrollSelectionForm))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getBuildingScrollSelectionForm_0) (defgeneric jm_getBuildingScrollSelectionForm_0 (this)))
(defmethod jm_getBuildingScrollSelectionForm_0 ((this NullRTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPlayerGameInput_0) (defgeneric jm_getPlayerGameInput_0 (this)))
(defmethod jm_getPlayerGameInput_0 ((this NullRTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this NullRTSLayer) _eventObject)
  (declare (ignorable this _eventObject))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_onDestroyed_1) (defgeneric jm_onDestroyed_1 (this p1)))
(defmethod jm_onDestroyed_1 ((this NullRTSLayer) _destroyedEvent)
  (declare (ignorable this _destroyedEvent))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_processTick_1) (defgeneric jm_processTick_1 (this p1)))
(defmethod jm_processTick_1 ((this NullRTSLayer) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCapital_0) (defgeneric jm_getCapital_0 (this)))
(defmethod jm_getCapital_0 ((this NullRTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRTSFormInput_0) (defgeneric jm_getRTSFormInput_0 (this)))
(defmethod jm_getRTSFormInput_0 ((this NullRTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (NullRTSFormInputFactory.jm_getInstance_0)))))

    
(unless (fboundp 'jm_add_1) (defgeneric jm_add_1 (this p1)))
(defmethod jm_add_1 ((this NullRTSLayer) _sound)
  (declare (ignorable this _sound))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPlayerOwnedRTSLayers_0) (defgeneric jm_getPlayerOwnedRTSLayers_0 (this)))
(defmethod jm_getPlayerOwnedRTSLayers_0 ((this NullRTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_implmentsArtificialIntelligenceCompositeInterface_0) (defgeneric jm_implmentsArtificialIntelligenceCompositeInterface_0 (this)))
(defmethod jm_implmentsArtificialIntelligenceCompositeInterface_0 ((this NullRTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "NullRTSLayer" "NullPathFindingLayer")
(JR.inheritStatics "NullRTSLayer" "RTSPlayerLayerInterface")


(JR.classPackage "NullRTSLayer" "org.allbinary.game.layer")

