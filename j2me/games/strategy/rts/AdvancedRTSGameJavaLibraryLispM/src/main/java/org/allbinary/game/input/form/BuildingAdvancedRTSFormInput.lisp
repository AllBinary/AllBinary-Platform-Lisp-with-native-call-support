;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BuildingAdvancedRTSFormInput (BuildingRTSFormInput)
  ((f_atLeastOneHouseGameNotificationEvent :initform nil)
   (f_BUILD_BUILDING_RTS_LAYER_EVENT :initform nil)))

    
(defun BuildingAdvancedRTSFormInput.jnew_2 (_groupInterface _isUnitProducer)
  (declare (ignorable _groupInterface _isUnitProducer))
  (let ((this (make-instance 'BuildingAdvancedRTSFormInput)))
    (BuildingAdvancedRTSFormInput.jinit_2 this _groupInterface _isUnitProducer)
    this))

(defun BuildingAdvancedRTSFormInput.jinit_2 (this _groupInterface _isUnitProducer)
  (declare (ignorable this _groupInterface _isUnitProducer))
  (let (_basicColorFactory)
  (declare (ignorable _basicColorFactory))
    (block jreturn
        (progn (JR.superInit "BuildingRTSFormInput" 2 this _groupInterface _isUnitProducer)
    
    (setf (slot-value this 'f_BUILD_BUILDING_RTS_LAYER_EVENT) (RTSLayerEvent.jnew_1 (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))) nil)
        (setf _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (slot-value this 'f_atLeastOneHouseGameNotificationEvent) (GameNotificationEvent.jnew_5 this "Build At Least One House First" (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 2) (slot-value _basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this BuildingAdvancedRTSFormInput) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let (_geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager)
        (setf _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (slot-value this 'f_atLeastOneHouseGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface)))))

    
(unless (fboundp 'jm_isPositionBlocked_0) (defgeneric jm_isPositionBlocked_0 (this)))
(defmethod jm_isPositionBlocked_0 ((this BuildingAdvancedRTSFormInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (or (jm_isCellPositionWithDrop_1 (DropCellPositionHistory.jm_getInstance_0) (jm_getSelectedGeographicCellPosition_0 this)) (jm_isCellPositionWithDrop_1 (WaypointCellPositionHistory.jm_getInstance_0) (jm_getSelectedGeographicCellPosition_0 this)))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_isBuildAttemptValid_2) (defgeneric jm_isBuildAttemptValid_2 (this p1 p2)))
(defmethod jm_isBuildAttemptValid_2 ((this BuildingAdvancedRTSFormInput) _rtsPlayerLayerInterface _layerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface _layerInterface))
  (let (_advancedRTSPlayerLayerInterface _advancedPlayerOwnedRTSLayers _totalHouses)
  (declare (ignorable _advancedRTSPlayerLayerInterface _advancedPlayerOwnedRTSLayers _totalHouses))
    (block jreturn
        (setf _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
        (setf _advancedPlayerOwnedRTSLayers (jm_getAdvancedPlayerOwnedRTSLayers_0 _advancedRTSPlayerLayerInterface))
        (setf _totalHouses (jm_size_0 (jm_getHouseList_0 _advancedPlayerOwnedRTSLayers)))
        (if (and (< _totalHouses 1) (< (jm_indexOf_1 (jm_getName_0 _layerInterface) " House") 0))
            (progn
            (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_atLeastOneHouseGameNotificationEvent))))
            (return-from jreturn nil)))
        (return-from jreturn (call-next-method this _rtsPlayerLayerInterface _layerInterface)))))

    
(unless (fboundp 'jm_add_3) (defgeneric jm_add_3 (this p1 p2 p3)))
(defmethod jm_add_3 ((this BuildingAdvancedRTSFormInput) _rtsPlayerLayerInterface _layerManager _layerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface _layerManager _layerInterface))
  (let ()
    (block jreturn
        (jm_setRtsLayer_1 (slot-value this 'f_BUILD_BUILDING_RTS_LAYER_EVENT) _layerInterface)
        (jm_fireEvent_1 (BuildingEventHandler.jm_getInstance_0) (slot-value this 'f_BUILD_BUILDING_RTS_LAYER_EVENT))
        (if (jm_isLocalPlayer_0 _rtsPlayerLayerInterface)
            (progn
            (jm_fireEvent_1 (LocalPlayerBuildingEventHandler.jm_getInstance_0) (slot-value this 'f_BUILD_BUILDING_RTS_LAYER_EVENT))))
        (call-next-method this _rtsPlayerLayerInterface _layerManager _layerInterface))))
(JR.inheritStatics "BuildingAdvancedRTSFormInput" "BuildingRTSFormInput")


(JR.classPackage "BuildingAdvancedRTSFormInput" "org.allbinary.game.input.form")

