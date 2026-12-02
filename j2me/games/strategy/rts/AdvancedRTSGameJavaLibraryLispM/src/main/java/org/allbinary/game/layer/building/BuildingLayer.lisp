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
;;;; package org.allbinary.game.layer.building

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BuildingLayer (AdvancedRTSGameLayer)
  ((f_buildingLevelCost :initform 0)
   (f_productivity :initform 0)
   (f_efficiency :initform 0)
   (f_efficiencyPerLevel :initform 0)
   (f_trackingEvent :initform nil)
   (f_damageFloaters :initform nil)
   (f_damageFloatersPaintableInterface :initform nil)
   (f_healthBar :initform nil)
   (f_pathsHashtable :initform nil)
   (f_local :initform nil)
   (f_timeDelayHelper :initform nil)))

    
(defun BuildingLayer.jm_createSimulated_0 ()
  (let (_nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface)
  (declare (ignorable _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface))
    (block jreturn
        (setf _nullAnimationInterfaceFactoryInterface (NullAnimationFactory.jm_getFactoryInstance_0))
        (setf _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0))
        (return-from jreturn (BuildingLayer.jnew_17 (RemoteInfo.jstatic_REMOTE_INFO) (SimulatedBuildingPropertiesFactory.jm_getInstance_0) (AdvancedRTSProperties.jm_createPropertiesSimulated_0) (slot-value (GroupFactory.jm_getInstance_0) 'f_NULL_GROUP_ARRAY) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Health.jstatic_NULL_HEALTH) (NullRTSFormInputFactory.jm_getInstance_0) _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0) (RectangleFactory.jstatic_SINGLETON) 0 0)))))

    
(defun BuildingLayer.jnew_17 (_remoteInfo _buildingPropertiesFactory _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (declare (ignorable _remoteInfo _buildingPropertiesFactory _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y))
  (let ((this (make-instance 'BuildingLayer)))
    (BuildingLayer.jinit_17 this _remoteInfo _buildingPropertiesFactory _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
    this))

(defun BuildingLayer.jinit_17 (this _remoteInfo _buildingPropertiesFactory _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (declare (ignorable this _remoteInfo _buildingPropertiesFactory _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y))
  (let ()
    (block jreturn
        (progn (JR.superInit "AdvancedRTSGameLayer" 18 this _remoteInfo (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER) _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y (TileLayerPositionIntoViewPosition.jnew_0))
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 3000)) nil)
        (jm_setCollidableInferface_1 this (CollidableRTSBehavior.jnew_1 t))
        (jm_setWaypoint_1 (jm_getWaypointBehavior_0 this) (Waypoint.jnew_2 this (SelectSound.jm_getInstance_0)))
        (setf (slot-value this 'f_damageFloaters) (jm_getDamageFloaters_1 _buildingPropertiesFactory this))
        (setf (slot-value this 'f_damageFloatersPaintableInterface) (slot-value _buildingPropertiesFactory 'f_damageFloatersPaintableInterface))
        (setf (slot-value this 'f_healthBar) (jm_getHealthBar_1 _buildingPropertiesFactory this))
        (setf (slot-value this 'f_pathsHashtable) (jm_getHashtable_0 _buildingPropertiesFactory))
        (jm_setMaxLevel_1 this 30)
        (jm_setProductivity_1 this 1)
        (jm_setEfficiency_1 this (jm_calculateEfficiency_0 this))
        (setf (slot-value this 'f_efficiencyPerLevel) (jm_getEfficiencyPerLevel_1 _buildingPropertiesFactory this))
        (setf (slot-value this 'f_efficiency) (slot-value this 'f_efficiencyPerLevel))
        (jm_generateMoveOutOfBuildAreaPaths_0 this)
        (setf (slot-value this 'f_trackingEvent) (jm_getTrackingEvent_1 _buildingPropertiesFactory this))))
  this)

    
(unless (fboundp 'jm_initVisibility_1) (defgeneric jm_initVisibility_1 (this p1)))
(defmethod jm_initVisibility_1 ((this BuildingLayer) _rtsPlayerLayerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface))
  (let (_advancedRTSPlayerLayerInterface)
  (declare (ignorable _advancedRTSPlayerLayerInterface))
    (block jreturn
        (setf _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
        (if (jm_isLocalPlayer_0 _advancedRTSPlayerLayerInterface)
            (progn
            (setf (slot-value this 'f_local) t)
            (jm_addVisibility_0 this))
            (progn
            (setf (slot-value this 'f_local) nil)))
        (call-next-method this _rtsPlayerLayerInterface))))

    
(unless (fboundp 'jm_construct_1) (defgeneric jm_construct_1 (this p1)))
(defmethod jm_construct_1 ((this BuildingLayer) _rtsPlayerLayerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface))
  (let ()
    (block jreturn
        (call-next-method this _rtsPlayerLayerInterface)
        (jm_addListenerInterface_1 (TrackingEventHandler.jm_getInstance_0) this))))

    
(unless (fboundp 'jm_onMovement_1) (defgeneric jm_onMovement_1 (this p1)))
(defmethod jm_onMovement_1 ((this BuildingLayer) _trackingEvent)
  (declare (ignorable this _trackingEvent))
  (let (_layerInterface)
  (declare (ignorable _layerInterface))
    (block jreturn
        (handler-case (progn
            (setf _layerInterface (jm_getLayerInterface_0 _trackingEvent))
            (if (not (eq (aref (jm_getGroupInterface_0 _layerInterface) 0) (aref (jm_getGroupInterface_0 this) 0)))
                (progn
                (jm_onMovementFound_1 _layerInterface (slot-value this 'f_trackingEvent)))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this "onMovement" _e)))))))

    
(unless (fboundp 'jm_processBuiltTick_1) (defgeneric jm_processBuiltTick_1 (this p1)))
(defmethod jm_processBuiltTick_1 ((this BuildingLayer) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let (_currentFrame _size)
  (declare (ignorable _currentFrame _size))
    (block jreturn
        (if (jm_isDamaged_0 (jm_getHealthInterface_0 this))
            (progn
            (jm_setAnimationInterface_1 this (slot-value this 'f_destroyAnimationInterface))))
        (if (not (jm_isAlive_0 (jm_getHealthInterface_0 this)))
            (progn
            (if (jm_isReadyForExplosion_0 this)
                (progn
                (setf _currentFrame (jm_getFrame_0 (slot-value this 'f_destroyAnimationInterface)))
                (setf _size (JR.i32 (- (jm_getSize_0 (slot-value this 'f_destroyAnimationInterface)) 1)))
                (if (and (= _currentFrame _size) (not (jm_isTimeTNT_0 (slot-value this 'f_timeDelayHelper))))
                    (progn
                    (if (not (jm_isAlive_0 (jm_getHealthInterface_0 this)))
                        (progn
                        (jm_setDestroyed_1 this t))))
                    (progn
                    (jm_nextFrame_0 (slot-value this 'f_destroyAnimationInterface)))))
                (progn
                (jm_setAnimationInterface_1 this (slot-value this 'f_destroyAnimationInterface))
                (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (ExplosionBasicSound.jm_getInstance_0))
                (jm_onSmallShakeEvent_0 (slot-value this 'f_shakeListener))
                (jm_vibrate_3 (slot-value this 'f_vibration) (slot-value this 'f_duration) 0 0)
                (jm_setStartTimeTNT_0 (slot-value this 'f_timeDelayHelper))
                (jm_setReadyForExplosion_1 this t))))
            (progn
            (call-next-method this _allBinaryLayerManager)))
        (jm_nextFrame_0 (slot-value this 'f_indexedButShouldBeRotationAnimationInterface)))))

    
(unless (fboundp 'jm_calculateEfficiency_0) (defgeneric jm_calculateEfficiency_0 (this)))
(defmethod jm_calculateEfficiency_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_efficiencyPerLevel)))))

    
(unless (fboundp 'jm_getCost_0) (defgeneric jm_getCost_0 (this)))
(defmethod jm_getCost_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let (_total)
  (declare (ignorable _total))
    (block jreturn
        (setf _total (jm_getCostExponential_1 (RTSLayerUtil.jm_getInstance_0) (JR.i32 (* (jm_getLevel_0 this) (jm_getBuildingLevelCost_0 this)))))
        (return-from jreturn (JR.i32 _total)))))

    
(unless (fboundp 'jm_getDowngradeCost_0) (defgeneric jm_getDowngradeCost_0 (this)))
(defmethod jm_getDowngradeCost_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let (_downgradeCost)
  (declare (ignorable _downgradeCost))
    (block jreturn
        (setf _downgradeCost (jm_getCostExponential_1 (RTSLayerUtil.jm_getInstance_0) (JR.i32 (* (JR.i32 (- (jm_getLevel_0 this) 1)) (jm_getBuildingLevelCost_0 this)))))
        (jm_putF_3 (slot-value this 'f_logUtil) (JR.concat "Cost: " (JR.str _downgradeCost)) this "getDowngradeCost")
        (return-from jreturn (JR.idiv (JR.i32 (* (JR.i32 _downgradeCost) 9)) 10)))))

    
(unless (fboundp 'jm_getUpgradeCost_0) (defgeneric jm_getUpgradeCost_0 (this)))
(defmethod jm_getUpgradeCost_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let (_upgradeCost)
  (declare (ignorable _upgradeCost))
    (block jreturn
        (setf _upgradeCost (jm_getCostExponential_1 (RTSLayerUtil.jm_getInstance_0) (JR.i32 (* (JR.i32 (+ (jm_getLevel_0 this) 1)) (jm_getBuildingLevelCost_0 this)))))
        (return-from jreturn (JR.i32 _upgradeCost)))))

    
(unless (fboundp 'jm_downgrade_0) (defgeneric jm_downgrade_0 (this)))
(defmethod jm_downgrade_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (call-next-method this)
        (jm_setProductivity_1 this (JR.i32 (- (jm_getProductivity_0 this) 1)))
        (jm_setEfficiency_1 this (JR.i32 (- (jm_getEfficiency_0 this) (jm_calculateEfficiency_0 this))))
        (jm_setMaxHealth_1 (jm_getHealthInterface_0 this) (JR.i32 (- (jm_getMaxHealth_0 (jm_getHealthInterface_0 this)) (JR.i32 (* (JR.i32 (+ (jm_getLevel_0 this) 1)) 100))))))))

    
(unless (fboundp 'jm_upgrade_0) (defgeneric jm_upgrade_0 (this)))
(defmethod jm_upgrade_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (call-next-method this)
        (jm_setProductivity_1 this (JR.i32 (+ (jm_getProductivity_0 this) 1)))
        (jm_setEfficiency_1 this (JR.i32 (+ (jm_getEfficiency_0 this) (jm_calculateEfficiency_0 this))))
        (jm_setMaxHealth_1 (jm_getHealthInterface_0 this) (JR.i32 (+ (jm_getMaxHealth_0 (jm_getHealthInterface_0 this)) (JR.i32 (* (jm_getLevel_0 this) 100))))))))

    
(unless (fboundp 'jm_getBuildingLevelCost_0) (defgeneric jm_getBuildingLevelCost_0 (this)))
(defmethod jm_getBuildingLevelCost_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_buildingLevelCost)))))

    
(unless (fboundp 'jm_setBuildingLevelCost_1) (defgeneric jm_setBuildingLevelCost_1 (this p1)))
(defmethod jm_setBuildingLevelCost_1 ((this BuildingLayer) _buildingLevelCost)
  (declare (ignorable this _buildingLevelCost))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_buildingLevelCost) _buildingLevelCost))))

    
(unless (fboundp 'jm_getProductivity_0) (defgeneric jm_getProductivity_0 (this)))
(defmethod jm_getProductivity_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_productivity)))))

    
(unless (fboundp 'jm_setProductivity_1) (defgeneric jm_setProductivity_1 (this p1)))
(defmethod jm_setProductivity_1 ((this BuildingLayer) _productivity)
  (declare (ignorable this _productivity))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_productivity) _productivity))))

    
(unless (fboundp 'jm_getEfficiency_0) (defgeneric jm_getEfficiency_0 (this)))
(defmethod jm_getEfficiency_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_efficiency)))))

    
(unless (fboundp 'jm_setEfficiency_1) (defgeneric jm_setEfficiency_1 (this p1)))
(defmethod jm_setEfficiency_1 ((this BuildingLayer) _efficiency)
  (declare (ignorable this _efficiency))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_efficiency) _efficiency))))

    
(unless (fboundp 'jm_generateMoveOutOfBuildAreaPaths_0) (defgeneric jm_generateMoveOutOfBuildAreaPaths_0 (this)))
(defmethod jm_generateMoveOutOfBuildAreaPaths_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let (_occupyList _surroundList _NO_DIRECTION _geographicMapDirectionUtil _pathsList _occupyGeographicMapCellPosition _surroundGeographicMapCellPosition _list _index _index2)
  (declare (ignorable _occupyList _surroundList _NO_DIRECTION _geographicMapDirectionUtil _pathsList _occupyGeographicMapCellPosition _surroundGeographicMapCellPosition _list _index _index2))
    (block jreturn
        (setf _occupyList (jm_getOccupyingGeographicMapCellPositionList_0 (slot-value this 'f_geographicMapCellPositionAreaBase)))
        (setf _surroundList (jm_getSurroundingGeographicMapCellPositionList_0 (slot-value this 'f_geographicMapCellPositionAreaBase)))
        (setf _NO_DIRECTION (slot-value (DirectionFactory.jm_getInstance_0) 'f_NO_DIRECTION))
        (setf _geographicMapDirectionUtil (GeographicMapDirectionUtil.jm_getInstance_0))
        (setf _pathsList nil)
        (setf _occupyGeographicMapCellPosition nil)
        (setf _surroundGeographicMapCellPosition nil)
        (setf _list nil)
        (progn
            (setf _index2 (JR.i32 (- (jm_size_0 _occupyList) 1)))
            (block jbreak (loop while (>= _index2 0) do
                (block jcontinue
            (setf _pathsList (BasicArrayListD.jnew_0))
            (setf _occupyGeographicMapCellPosition (jm_get_1 _occupyList _index2))
            (progn
                (setf _index (JR.i32 (- (jm_size_0 _surroundList) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _surroundGeographicMapCellPosition (jm_get_1 _surroundList _index))
                (if (not (eq (jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2 _geographicMapDirectionUtil _surroundGeographicMapCellPosition _occupyGeographicMapCellPosition) _NO_DIRECTION))
                    (progn
                    (setf _list (BasicArrayListS.jnew_1 1))
                    (jm_add_1 _list _surroundGeographicMapCellPosition)
                    (jm_add_1 _pathsList _list))))
                    (setf _index (JR.i32 (- _index 1))))))
            (jm_put_2 (slot-value this 'f_pathsHashtable) _occupyGeographicMapCellPosition _pathsList))
                (setf _index2 (JR.i32 (- _index2 1)))))))))

    
(unless (fboundp 'jm_getMoveOutOfBuildAreaPath_1) (defgeneric jm_getMoveOutOfBuildAreaPath_1 (this p1)))
(defmethod jm_getMoveOutOfBuildAreaPath_1 ((this BuildingLayer) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_pathsList)
  (declare (ignorable _pathsList))
    (block jreturn
        (setf _pathsList (jm_get_1 (slot-value this 'f_pathsHashtable) _geographicMapCellPosition))
        (return-from jreturn _pathsList))))

    
(unless (fboundp 'jm_getEndGeographicMapCellPositionList_0) (defgeneric jm_getEndGeographicMapCellPositionList_0 (this)))
(defmethod jm_getEndGeographicMapCellPositionList_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getSurroundingGeographicMapCellPositionList_0 (slot-value this 'f_geographicMapCellPositionAreaBase))))))

    
(unless (fboundp 'jm_shouldHandleStartSameAsEnd_0) (defgeneric jm_shouldHandleStartSameAsEnd_0 (this)))
(defmethod jm_shouldHandleStartSameAsEnd_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this BuildingLayer) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (if (jm_isVisible_0 this)
            (progn
            (call-next-method this _graphics)
            (jm_paint_1 (slot-value this 'f_damageFloatersPaintableInterface) _graphics)
            (jm_paint_1 (slot-value this 'f_healthBar) _graphics))))))

    
(unless (fboundp 'jm_damage_2) (defgeneric jm_damage_2 (this p1 p2)))
(defmethod jm_damage_2 ((this BuildingLayer) _damage _damageType)
  (declare (ignorable this _damage _damageType))
  (let ()
    (block jreturn
        (call-next-method this _damage _damageType)
        (jm_add_1 (slot-value this 'f_damageFloaters) _damage)
        (if (> _damage 0)
            (progn
            (jm_damage_1 (jm_getHealthInterface_0 this) _damage))))))

    
(unless (fboundp 'jm_getDamage_1) (defgeneric jm_getDamage_1 (this p1)))
(defmethod jm_getDamage_1 ((this BuildingLayer) _damageType)
  (declare (ignorable this _damageType))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_addVisibility_0) (defgeneric jm_addVisibility_0 (this)))
(defmethod jm_addVisibility_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let (_geographicMapCellPositionArea _occupyList _surroundList)
  (declare (ignorable _geographicMapCellPositionArea _occupyList _surroundList))
    (block jreturn
        (setf _geographicMapCellPositionArea (slot-value this 'f_geographicMapCellPositionAreaBase))
        (setf _occupyList (jm_getOccupyingGeographicMapCellPositionList_0 _geographicMapCellPositionArea))
        (jm_addStationaryCellPositions_1 (VisibleCellPositionsSingleton.jm_getInstance_0) _occupyList)
        (setf _surroundList (jm_getSurroundingGeographicMapCellPositionList_0 _geographicMapCellPositionArea))
        (jm_addStationaryCellPositions_1 (VisibleCellPositionsSingleton.jm_getInstance_0) _surroundList))))

    
(unless (fboundp 'jm_removeVisibility_0) (defgeneric jm_removeVisibility_0 (this)))
(defmethod jm_removeVisibility_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let (_occupyList _surroundList)
  (declare (ignorable _occupyList _surroundList))
    (block jreturn
        (setf _occupyList (jm_getOccupyingGeographicMapCellPositionList_0 (slot-value this 'f_geographicMapCellPositionAreaBase)))
        (jm_removeStationaryCellPositions_1 (VisibleCellPositionsSingleton.jm_getInstance_0) _occupyList)
        (setf _surroundList (jm_getSurroundingGeographicMapCellPositionList_0 (slot-value this 'f_geographicMapCellPositionAreaBase)))
        (jm_removeStationaryCellPositions_1 (VisibleCellPositionsSingleton.jm_getInstance_0) _surroundList))))

    
(unless (fboundp 'jm_setDestroyed_1) (defgeneric jm_setDestroyed_1 (this p1)))
(defmethod jm_setDestroyed_1 ((this BuildingLayer) _destroyed)
  (declare (ignorable this _destroyed))
  (let (_damage)
  (declare (ignorable _damage))
    (block jreturn
        (call-next-method this _destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeAll_1 (DropCellPositionHistory.jm_getInstance_0) this)
            (jm_removeListener_1 (TrackingEventHandler.jm_getInstance_0) this)
            (if (slot-value this 'f_local)
                (progn
                (jm_removeVisibility_0 this)))
            (if (not (jm_isAlive_0 (jm_getHealthInterface_0 this)))
                (progn
                (setf _damage (jm_getMaxHealth_0 (jm_getHealthInterface_0 this)))
                (if (> _damage 10)
                    (progn
                    (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (ExplosionBasicSound.jm_getInstance_0))
                    (if (< _damage 100)
                        (progn
                        (jm_onSmallShakeEvent_0 (slot-value this 'f_shakeListener))
                        (jm_vibrate_3 (slot-value this 'f_vibration) (slot-value this 'f_duration) 0 0))
                        (if (< _damage 1000)
                        (progn
                        (jm_onMediumShakeEvent_0 (slot-value this 'f_shakeListener))
                        (jm_vibrate_3 (slot-value this 'f_vibration) (JR.i32 (* (slot-value this 'f_duration) 2)) 0 0))
                        (if (< _damage 3000)
                        (progn
                        (jm_onLargeShakeEvent_0 (slot-value this 'f_shakeListener))
                        (jm_vibrate_3 (slot-value this 'f_vibration) (JR.i32 (* (slot-value this 'f_duration) 4)) 0 0))))))))))))))

    
(unless (fboundp 'jm_createHudPaintable_0) (defgeneric jm_createHudPaintable_0 (this)))
(defmethod jm_createHudPaintable_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let (_buildingInfoHudPaintable)
  (declare (ignorable _buildingInfoHudPaintable))
    (block jreturn
        (setf _buildingInfoHudPaintable (BuildingInfoHudPaintable.jm_getInstance_0))
        (jm_setBasicColorP_1 _buildingInfoHudPaintable (jm_getForegroundBasicColor_0 (slot-value this 'f_allBinaryGameLayerManagerP)))
        (jm_setRtsLayer_1 _buildingInfoHudPaintable this)
        (return-from jreturn _buildingInfoHudPaintable))))

    
(unless (fboundp 'jm_getHudPaintable_0) (defgeneric jm_getHudPaintable_0 (this)))
(defmethod jm_getHudPaintable_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let (_buildingInfoHudPaintable)
  (declare (ignorable _buildingInfoHudPaintable))
    (block jreturn
        (setf _buildingInfoHudPaintable (BuildingInfoHudPaintable.jm_getInstance_0))
        (return-from jreturn _buildingInfoHudPaintable))))

    
(unless (fboundp 'jm_getType_0) (defgeneric jm_getType_0 (this)))
(defmethod jm_getType_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (BuildingLayer.jm_getStaticType_0)))))

    
(defun BuildingLayer.jm_getStaticType_0 ()
  (let ()
    (block jreturn
        (return-from jreturn 2))))

    
(unless (fboundp 'jm_getRotationAnimationInterface_0) (defgeneric jm_getRotationAnimationInterface_0 (this)))
(defmethod jm_getRotationAnimationInterface_0 ((this BuildingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))

    
(unless (fboundp 'jm_setFrame_1) (defgeneric jm_setFrame_1 (this p1)))
(defmethod jm_setFrame_1 ((this BuildingLayer) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (call-next-method this _index))))
(JR.inheritStatics "BuildingLayer" "AdvancedRTSGameLayer")
(JR.inheritStatics "BuildingLayer" "RotationAnimationInterfaceCompositeInterface")
(JR.inheritStatics "BuildingLayer" "TrackingEventListenerInterface")


(JR.classPackage "BuildingLayer" "org.allbinary.game.layer.building")

