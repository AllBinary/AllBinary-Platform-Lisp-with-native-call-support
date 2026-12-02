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

(defclass AdvancedRTSGameLayer (RTSLayer)
  ((f_shakeListener :initform nil)
   (f_vibration :initform nil)
   (f_duration :initform 0)
   (f_parentLayer :initform nil)
   (f_waypointBehaviorBase :initform nil)))

    
(defun AdvancedRTSGameLayer.jm_createSimulated_0 ()
  (let (_nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface)
  (declare (ignorable _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface))
    (block jreturn
        (setf _nullAnimationInterfaceFactoryInterface (NullAnimationFactory.jm_getFactoryInstance_0))
        (setf _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0))
        (return-from jreturn (AdvancedRTSGameLayer.jnew_18 (RemoteInfo.jstatic_REMOTE_INFO) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER) (AdvancedRTSProperties.jm_createPropertiesSimulated_0) (slot-value (GroupFactory.jm_getInstance_0) 'f_NULL_GROUP_ARRAY) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Health.jstatic_NULL_HEALTH) (NullRTSFormInputFactory.jm_getInstance_0) _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0) (RectangleFactory.jstatic_SINGLETON) 0 0 (TileLayerPositionIntoViewPosition.jnew_0))))))

    
(defun AdvancedRTSGameLayer.jnew_18 (_remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
  (declare (ignorable _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition))
  (let ((this (make-instance 'AdvancedRTSGameLayer)))
    (AdvancedRTSGameLayer.jinit_18 this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
    this))

(defun AdvancedRTSGameLayer.jinit_18 (this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
  (declare (ignorable this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition))
  (let ()
    (block jreturn
        (progn (JR.superInit "RTSLayer" 16 this _remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
    
    
    
    (setf (slot-value this 'f_parentLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (setf (slot-value this 'f_waypointBehaviorBase) (NullTickable.jm_getInstance_0)) nil)
        (jm_setVisible_1 this nil)
        (jm_setWaypointBehavior_1 this (WaypointBehaviorBase.jnew_0))
        (setf (slot-value this 'f_shakeListener) (slot-value _advancedRTSProperties 'f_shakeListener))
        (setf (slot-value this 'f_vibration) (slot-value _advancedRTSProperties 'f_vibration))
        (setf (slot-value this 'f_duration) (slot-value _advancedRTSProperties 'f_duration))
        (jm_setParentLayer_1 this _parentLayer)))
  this)

    
(unless (fboundp 'jm_updateWaypointBehavior_1) (defgeneric jm_updateWaypointBehavior_1 (this p1)))
(defmethod jm_updateWaypointBehavior_1 ((this AdvancedRTSGameLayer) _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (let ()
    (block jreturn
        (call-next-method this _geographicMapInterface)
        (jm_setAllBinaryGameLayerManager_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 this)) (slot-value this 'f_allBinaryGameLayerManagerP)))))

    
(unless (fboundp 'jm_initVisibility_1) (defgeneric jm_initVisibility_1 (this p1)))
(defmethod jm_initVisibility_1 ((this AdvancedRTSGameLayer) _rtsPlayerLayerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface))
  (let (_advancedRTSPlayerLayerInterface)
  (declare (ignorable _advancedRTSPlayerLayerInterface))
    (block jreturn
        (setf _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
        (if (or (jm_isLocalPlayer_0 _advancedRTSPlayerLayerInterface) (eq (jm_getGameType_0 _advancedRTSPlayerLayerInterface) (slot-value (GameTypeFactory.jm_getInstance_0) 'f_BOT)))
            (progn
            (jm_setVisible_1 this t))
            (progn
            (jm_setVisible_1 this nil))))))

    
(unless (fboundp 'jm_construct_1) (defgeneric jm_construct_1 (this p1)))
(defmethod jm_construct_1 ((this AdvancedRTSGameLayer) _rtsPlayerLayerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface))
  (let ()
    (block jreturn
        (call-next-method this _rtsPlayerLayerInterface)
        (jm_initVisibility_1 this _rtsPlayerLayerInterface)
        (jm_addListenerInterface_1 (BuildingEventHandler.jm_getInstance_0) (jm_getWaypoint_0 (jm_getWaypointBehavior_0 this))))))

    
(unless (fboundp 'jm_setDestroyed_1) (defgeneric jm_setDestroyed_1 (this p1)))
(defmethod jm_setDestroyed_1 ((this AdvancedRTSGameLayer) _destroyed)
  (declare (ignorable this _destroyed))
  (let ()
    (block jreturn
        (call-next-method this _destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeListener_1 (BuildingEventHandler.jm_getInstance_0) (jm_getWaypoint_0 (jm_getWaypointBehavior_0 this)))
            (jm_removeListener_1 (BuildingEventHandler.jm_getInstance_0) this)
            (jm_addListener_1 (DestroyedEventHandler.jm_getInstance_0) this)
            (jm_destroyAndClear_1 (RTSLayerUtil.jm_getInstance_0) (jm_getOwnedWaypointList_0 (jm_getWaypointBehavior_0 this))))))))

    
(unless (fboundp 'jm_getParentLayer_0) (defgeneric jm_getParentLayer_0 (this)))
(defmethod jm_getParentLayer_0 ((this AdvancedRTSGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_parentLayer)))))

    
(unless (fboundp 'jm_setParentLayer_1) (defgeneric jm_setParentLayer_1 (this p1)))
(defmethod jm_setParentLayer_1 ((this AdvancedRTSGameLayer) _parentLayer)
  (declare (ignorable this _parentLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_parentLayer) _parentLayer))))

    
(unless (fboundp 'jm_getWaypointBehavior_0) (defgeneric jm_getWaypointBehavior_0 (this)))
(defmethod jm_getWaypointBehavior_0 ((this AdvancedRTSGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypointBehaviorBase)))))

    
(unless (fboundp 'jm_setWaypointBehavior_1) (defgeneric jm_setWaypointBehavior_1 (this p1)))
(defmethod jm_setWaypointBehavior_1 ((this AdvancedRTSGameLayer) _unitWaypointHelper)
  (declare (ignorable this _unitWaypointHelper))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_waypointBehaviorBase) _unitWaypointHelper))))

    
(unless (fboundp 'jm_getWaypointLogHelper_0) (defgeneric jm_getWaypointLogHelper_0 (this)))
(defmethod jm_getWaypointLogHelper_0 ((this AdvancedRTSGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypointLogHelperP)))))

    
(unless (fboundp 'jm_getWaypoint2LogHelper_0) (defgeneric jm_getWaypoint2LogHelper_0 (this)))
(defmethod jm_getWaypoint2LogHelper_0 ((this AdvancedRTSGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypoint2LogHelperP)))))

    
(unless (fboundp 'jm_getWaypointRunnableLogHelper_0) (defgeneric jm_getWaypointRunnableLogHelper_0 (this)))
(defmethod jm_getWaypointRunnableLogHelper_0 ((this AdvancedRTSGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypointRunnableLogHelperP)))))

    
(unless (fboundp 'jm_shouldAddWaypointFromBuilding_0) (defgeneric jm_shouldAddWaypointFromBuilding_0 (this)))
(defmethod jm_shouldAddWaypointFromBuilding_0 ((this AdvancedRTSGameLayer))
  (declare (ignorable this))
  (let (_parentAdvancedRTSGameLayer)
  (declare (ignorable _parentAdvancedRTSGameLayer))
    (block jreturn
        (if (not (eq (slot-value this 'f_parentLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)))
            (progn
            (setf _parentAdvancedRTSGameLayer (slot-value this 'f_parentLayer))
            (if (/= (jm_getType_0 _parentAdvancedRTSGameLayer) 1)
                (progn
                (return-from jreturn t)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this AdvancedRTSGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (not (eq (jm_getType_0 this) 1))
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_buildingChase_2) (defgeneric jm_buildingChase_2 (this p1 p2)))
(defmethod jm_buildingChase_2 ((this AdvancedRTSGameLayer) _allbinaryLayer _cellPosition)
  (declare (ignorable this _allbinaryLayer _cellPosition))
  (let (_geographicMapCellPosition _buildingDirection _angleInfo _angle _gameKeyEventFactory)
  (declare (ignorable _geographicMapCellPosition _buildingDirection _angleInfo _angle _gameKeyEventFactory))
    (block jreturn
        (setf _geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 this))
        (setf _buildingDirection (jm_getDirectionFromCellPositionToAdjacentCellPosition_2 (GeographicMapDirectionUtil.jm_getInstance_0) _geographicMapCellPosition _cellPosition))
        (setf _angleInfo (jm_getAngleInfoP_0 (jm_getRotationAnimationInterface_0 this)))
        (setf _angle (jm_adjustAngleToFrameAngle_1 (FrameUtil.jm_getInstance_0) (JR.i32 (+ (jm_getAngle_0 _angleInfo) 90))))
        (setf _gameKeyEventFactory (GameKeyEventFactory.jm_getInstance_0))
        (if (eq _buildingDirection (slot-value (DirectionFactory.jm_getInstance_0) 'f_UP))
            (progn
            (jm_buildingAbove_1 (slot-value this 'f_rtsLayer2LogHelper) this)
            (if (and (> _angle 180) (< _angle 360))
                (progn
                (jm_buildingChaseLeft_2 (slot-value this 'f_rtsLayer2LogHelper) this _angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_LEFT)))
                (if (<= _angle 190)
                    (progn
                    (return-from jreturn t))))
                (progn
                (jm_buildingChaseRight_2 (slot-value this 'f_rtsLayer2LogHelper) this _angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_RIGHT)))
                (if (>= _angle 170)
                    (progn
                    (return-from jreturn t))))))
            (if (eq _buildingDirection (slot-value (DirectionFactory.jm_getInstance_0) 'f_DOWN))
            (progn
            (jm_buildingDown_1 (slot-value this 'f_rtsLayer2LogHelper) this)
            (if (and (> _angle 180) (< _angle 360))
                (progn
                (jm_buildingChaseLeft_2 (slot-value this 'f_rtsLayer2LogHelper) this _angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_RIGHT)))
                (if (> _angle 315)
                    (progn
                    (return-from jreturn t))))
                (progn
                (jm_buildingChaseRight_2 (slot-value this 'f_rtsLayer2LogHelper) this _angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_LEFT)))
                (if (< _angle 45)
                    (progn
                    (return-from jreturn t))))))
            (if (eq _buildingDirection (slot-value (DirectionFactory.jm_getInstance_0) 'f_LEFT))
            (progn
            (jm_buildingLeft_0 (slot-value this 'f_rtsLayer2LogHelper))
            (if (and (> _angle 90) (< _angle 270))
                (progn
                (jm_buildingChaseDown_2 (slot-value this 'f_rtsLayer2LogHelper) this _angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_LEFT)))
                (if (< _angle 135)
                    (progn
                    (return-from jreturn t))))
                (progn
                (jm_buildingChaseUp_2 (slot-value this 'f_rtsLayer2LogHelper) this _angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_RIGHT)))
                (if (> _angle 45)
                    (progn
                    (return-from jreturn t))))))
            (if (eq _buildingDirection (slot-value (DirectionFactory.jm_getInstance_0) 'f_RIGHT))
            (progn
            (jm_buildingRight_0 (slot-value this 'f_rtsLayer2LogHelper))
            (if (and (> _angle 90) (< _angle 270))
                (progn
                (jm_buildingChaseDown_2 (slot-value this 'f_rtsLayer2LogHelper) this _angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_RIGHT)))
                (if (> _angle 225)
                    (progn
                    (return-from jreturn t))))
                (progn
                (jm_buildingChaseUp_2 (slot-value this 'f_rtsLayer2LogHelper) this _angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_LEFT)))
                (if (and (< _angle 315) (> _angle 180))
                    (progn
                    (return-from jreturn t))))))
            (progn
            (return-from jreturn t))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this AdvancedRTSGameLayer))
  (declare (ignorable this))
  (let (_geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (setf _geographicMapCompositeInterface (slot-value this 'f_allBinaryGameLayerManagerP))
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (jm_update_1 (slot-value this 'f_geographicMapCellPositionAreaBase) _geographicMapInterface)
        (return-from jreturn (jm_getSurroundingGeographicMapCellPositionList_0 (slot-value this 'f_geographicMapCellPositionAreaBase))))))

    
(unless (fboundp 'jm_setSelected_1) (defgeneric jm_setSelected_1 (this p1)))
(defmethod jm_setSelected_1 ((this AdvancedRTSGameLayer) _selected)
  (declare (ignorable this _selected))
  (let ()
    (block jreturn
        (call-next-method this _selected)
        (if (slot-value this 'f_debug)
            (progn
            (if _selected
                (progn
                (setf (slot-value this 'f_waypointLogHelperP) (WaypointSelectedLogHelper.jm_getInstance_0))
                (setf (slot-value this 'f_waypoint2LogHelperP) (Waypoint2SelectedLogHelper.jm_getInstance_0))
                (setf (slot-value this 'f_waypointRunnableLogHelperP) (WaypointRunnableSelectedLogHelper.jm_getInstance_0)))
                (progn
                (setf (slot-value this 'f_waypointLogHelperP) (WaypointLogHelper.jm_getInstance_0))
                (setf (slot-value this 'f_waypoint2LogHelperP) (Waypoint2LogHelper.jm_getInstance_0))
                (setf (slot-value this 'f_waypointRunnableLogHelperP) (WaypointRunnableLogHelper.jm_getInstance_0)))))))))

    
(unless (fboundp 'jm_onDestroyed_1) (defgeneric jm_onDestroyed_1 (this p1)))
(defmethod jm_onDestroyed_1 ((this AdvancedRTSGameLayer) _destroyedEvent)
  (declare (ignorable this _destroyedEvent))
  (let (_layerInterface _waypoint)
  (declare (ignorable _layerInterface _waypoint))
    (block jreturn
        (handler-case (progn
            (setf _layerInterface (jm_getLayerInterface_0 _destroyedEvent))
            (if (eq _layerInterface this)
                (progn
                (jm_removeListener_1 (DestroyedEventHandler.jm_getInstance_0) this)
                (setf _waypoint (jm_getWaypoint_0 (jm_getWaypointBehavior_0 this)))
                (jm_reset_0 _waypoint))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this "onDestroyed" _e)))))))
(JR.inheritStatics "AdvancedRTSGameLayer" "RTSLayer")
(JR.inheritStatics "AdvancedRTSGameLayer" "DestroyedEventListenerInterface")


(JR.classPackage "AdvancedRTSGameLayer" "org.allbinary.game.layer")

