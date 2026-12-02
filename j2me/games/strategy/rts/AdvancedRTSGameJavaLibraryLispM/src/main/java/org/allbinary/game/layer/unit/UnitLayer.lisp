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
;;;; package org.allbinary.game.layer.unit

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass UnitLayer (AdvancedRTSGameLayer)
  ((f_basicColorFactory :initform nil)
   (f_groupCommonFactory :initform nil)
   (f_layerPartialCellPositionsUtil :initform nil)
   (f_layerDistanceUtil :initform nil)
   (f_angleFactory :initform nil)
   (f_cellPositionFactory :initform nil)
   (f_maxResourceLoad :initform 0)
   (f_vehicleProperties :initform nil)
   (f_accelerationBasicDecimal :initform nil)
   (f_decelerationBasicDecimal :initform nil)
   (f_trackingEvent :initform nil)
   (f_damageFloaters :initform nil)
   (f_damageFloatersPaintableInterface :initform nil)
   (f_healthBar :initform nil)
   (f_moveSoundInterface :initform nil)
   (f_initResourceAnimation :initform nil)
   (f_resourceAnimation :initform nil)
   (f_initPathAnimation :initform nil)
   (f_pathAnimation :initform nil)
   (f_captionAnimationHelper :initform nil)
   (f_decalAnimation :initform nil)
   (f_waypointLayerInterfaceFactoryInterface :initform nil)
   (f_resourceLoad :initform 0)
   (f_weaponRange :initform 0)
   (f_rtsLogHelper :initform nil)
   (f_rotationAnimationInterfaceP :initform nil)
   (f_movementAngle :initform nil)
   (f_steeringInsideGeographicMapCellPosition :initform nil)
   (f_sensorGeographicMapCellPositionList :initform nil)
   (f_CAPITAL_EVENT :initform nil)))

(defvar UnitLayer.jcell_partialPositionList :jnone)
(defun UnitLayer.jstatic_partialPositionList ()
  (when (eq UnitLayer.jcell_partialPositionList :jnone) (setf UnitLayer.jcell_partialPositionList (BasicArrayListS.jnew_1 4)))
  UnitLayer.jcell_partialPositionList)
(defun (setf UnitLayer.jstatic_partialPositionList) (value) (setf UnitLayer.jcell_partialPositionList value))

(defvar UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER :jnone)
(defun UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER ()
  (when (eq UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER :jnone) (setf UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER 6))
  UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER)
(defun (setf UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER) (value) (setf UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER value))

(defvar UnitLayer.jcell_MOVE :jnone)
(defun UnitLayer.jstatic_MOVE ()
  (when (eq UnitLayer.jcell_MOVE :jnone) (setf UnitLayer.jcell_MOVE "Moving"))
  UnitLayer.jcell_MOVE)
(defun (setf UnitLayer.jstatic_MOVE) (value) (setf UnitLayer.jcell_MOVE value))

    
(defun UnitLayer.jnew_25 (_remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _vehicleProperties _healthInterface _maxResourceLoad _moveSoundInterface _waypointLayerInterfaceFactoryInterface _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _decalAnimationInterfaceFactoryInterface _resourceAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _direction _x _y _z _viewPosition)
  (declare (ignorable _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _vehicleProperties _healthInterface _maxResourceLoad _moveSoundInterface _waypointLayerInterfaceFactoryInterface _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _decalAnimationInterfaceFactoryInterface _resourceAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _direction _x _y _z _viewPosition))
  (let ((this (make-instance 'UnitLayer)))
    (UnitLayer.jinit_25 this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _vehicleProperties _healthInterface _maxResourceLoad _moveSoundInterface _waypointLayerInterfaceFactoryInterface _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _decalAnimationInterfaceFactoryInterface _resourceAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _direction _x _y _z _viewPosition)
    this))

(defun UnitLayer.jinit_25 (this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _vehicleProperties _healthInterface _maxResourceLoad _moveSoundInterface _waypointLayerInterfaceFactoryInterface _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _decalAnimationInterfaceFactoryInterface _resourceAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _direction _x _y _z _viewPosition)
  (declare (ignorable this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _vehicleProperties _healthInterface _maxResourceLoad _moveSoundInterface _waypointLayerInterfaceFactoryInterface _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _decalAnimationInterfaceFactoryInterface _resourceAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _direction _x _y _z _viewPosition))
  (let ()
    (block jreturn
        (progn (JR.superInit "AdvancedRTSGameLayer" 18 this _remoteInfo _parentLayer _advancedRTSProperties _groupInterface _rootName _name _healthInterface (WaypointRTSFormInput.jnew_2 _groupInterface t) _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_groupCommonFactory) (GroupCommonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_layerPartialCellPositionsUtil) (LayerPartialCellPositionsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_layerDistanceUtil) (LayerDistanceUtil.jm_getInstance_0))
    (setf (slot-value this 'f_angleFactory) (AngleFactory.jm_getInstance_0))
    (setf (slot-value this 'f_cellPositionFactory) (CellPositionFactory.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_accelerationBasicDecimal) (BasicDecimal.jnew_1 1600))
    (setf (slot-value this 'f_decelerationBasicDecimal) (BasicDecimal.jnew_1 (JR.i32 (- 1000))))
    
    
    
    
    
    
    (setf (slot-value this 'f_resourceAnimation) (jm_getInstance_1 (NullIndexedAnimationFactory.jm_getFactoryInstance_0) 0))
    
    (setf (slot-value this 'f_pathAnimation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
    (setf (slot-value this 'f_captionAnimationHelper) (CaptionAnimationHelper.jnew_5 (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (LayerCaptionResources.jm_getInstance_0) 'f_RESOURCE)) 0) (JR.i32 (- 23)) (JR.i32 (- 25)) 6 0))
    
    
    (setf (slot-value this 'f_resourceLoad) 0)
    
    (setf (slot-value this 'f_rtsLogHelper) (RTSLayerLogHelper.jm_getInstance_0))
    
    (setf (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_NOT_ANGLE))
    (setf (slot-value this 'f_steeringInsideGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_sensorGeographicMapCellPositionList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_CAPITAL_EVENT) (CapitalEvent.jnew_1 this)) nil)
        (jm_setCollidableInferface_1 this (CollidableUnitBehavior.jnew_1 t))
        (setf (slot-value this 'f_waypointLayerInterfaceFactoryInterface) _waypointLayerInterfaceFactoryInterface)
        (setf (slot-value this 'f_maxResourceLoad) (jm_shortValue_0 _maxResourceLoad))
        (setf (slot-value this 'f_moveSoundInterface) _moveSoundInterface)
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_DAMAGE_FLOATERS))
            (progn
            (setf (slot-value this 'f_damageFloaters) (PtsDamageFloaters.jnew_1 this))
            (setf (slot-value this 'f_damageFloatersPaintableInterface) (slot-value this 'f_damageFloaters)))
            (progn
            (setf (slot-value this 'f_damageFloatersPaintableInterface) (NullPaintable.jm_getInstance_0))
            (setf (slot-value this 'f_damageFloaters) (DamageFloaters.jnew_0))))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_HEALTH_BARS))
            (progn
            (setf (slot-value this 'f_healthBar) (HealthBar.jnew_4 this (jm_getHealthInterface_0 this) (HealthBarTwodAnimation.jnew_2 this (slot-value (BasicHudFactory.jm_getInstance_0) 'f_BOTTOMLEFT)) (JR.i32 (- 1)))))
            (progn
            (setf (slot-value this 'f_healthBar) (NullPaintable.jm_getInstance_0))))
        (setf (slot-value this 'f_decalAnimation) (jm_getInstance_1 _decalAnimationInterfaceFactoryInterface 0))
        (setf (slot-value this 'f_initResourceAnimation) (jm_getInstance_1 _resourceAnimationInterfaceFactoryInterface 0))
        (jm_setFrameByDirection_1 (slot-value this 'f_initResourceAnimation) _direction)
        (jm_setFrameByDirection_1 (slot-value this 'f_decalAnimation) _direction)
        (setf (slot-value this 'f_rotationAnimationInterfaceP) (slot-value this 'f_indexedButShouldBeRotationAnimationInterface))
        (jm_setFrameByDirection_1 (slot-value this 'f_rotationAnimationInterfaceP) _direction)
        (jm_setMaxLevel_1 this 12)
        (setf (slot-value this 'f_vehicleProperties) _vehicleProperties)
        (setf (slot-value this 'f_trackingEvent) (TrackingEvent.jnew_1 this))
        (setf (slot-value this 'f_initPathAnimation) (PathAnimation.jnew_2 this (LinePathRelativeAnimation.jm_getInstance_0)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this UnitLayer) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let ()
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager)
        (jm_setAllBinaryGameLayerManager_1 (slot-value this 'f_initPathAnimation) _allBinaryGameLayerManager))))

    
(unless (fboundp 'jm_updateWaypointBehavior_1) (defgeneric jm_updateWaypointBehavior_1 (this p1)))
(defmethod jm_updateWaypointBehavior_1 ((this UnitLayer) _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (let (_hashtable _features _waypoint)
  (declare (ignorable _hashtable _features _waypoint))
    (block jreturn
        (setf _hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 _hashtable (slot-value (slot-value this 'f_groupCommonFactory) 'f_ID) (jm_getGroupInterface_0 this))
        (jm_put_2 _hashtable (Layer.jstatic_ID) this)
        (jm_put_2 _hashtable (AllBinaryGameLayerManager.jstatic_ID) (slot-value this 'f_allBinaryGameLayerManagerP))
        (jm_setWaypointBehavior_1 this (UnitWaypointBehavior2.jnew_2 this (jm_getNextInstance_4 (slot-value this 'f_waypointLayerInterfaceFactoryInterface) _hashtable (slot-value this 'f_x) (slot-value this 'f_y) (slot-value this 'f_z))))
        (setf _features (Features.jm_getInstance_0))
        (setf _waypoint (if (J2MEUtil.jm_isHTML_0) (MultipassNoCacheWaypoint.jnew_2 this (AttackSound.jm_getInstance_0)) (NoCacheWaypoint.jnew_2 this (AttackSound.jm_getInstance_0))))
        (jm_setWaypoint_1 (jm_getWaypointBehavior_0 this) _waypoint)
        (call-next-method this _geographicMapInterface)
        (jm_initRangeHack_0 this))))

    
(unless (fboundp 'jm_construct_1) (defgeneric jm_construct_1 (this p1)))
(defmethod jm_construct_1 ((this UnitLayer) _rtsPlayerLayerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface))
  (let ()
    (block jreturn
        (call-next-method this _rtsPlayerLayerInterface)
        (jm_addListenerInterface_1 (TrackingEventHandler.jm_getInstance_0) this)
        (jm_addListenerInterface_1 (WaypointEventHandlerFactory.jm_getInstance_1 (aref (jm_getGroupInterface_0 this) 0)) (jm_getUnitWaypointBehavior_0 this))
        (jm_addListenerInterface_1 (BuildingEventHandler.jm_getInstance_0) this)
        (jm_setCurrentPathGeographicMapCellPosition_1 (jm_getUnitWaypointBehavior_0 this) (jm_getCurrentGeographicMapCellPosition_0 this))
        (jm_updateSensorGeographicMapCellPositionList_0 this)
        (jm_setLastPathGeographicMapCellPosition_1 (jm_getUnitWaypointBehavior_0 this) (jm_getCurrentPathGeographicMapCellPosition_0 (jm_getUnitWaypointBehavior_0 this))))))

    
(unless (fboundp 'jm_updateSensorGeographicMapCellPositionList_0) (defgeneric jm_updateSensorGeographicMapCellPositionList_0 (this)))
(defmethod jm_updateSensorGeographicMapCellPositionList_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_currentGeographicMapCellPosition _sensorRange _geographicMapCompositeInterface _geographicMapInterface _tiledLayer _totalCells _geographicMapCellPositionFactory _column _row _lastColumn _lastRow _firstColumn _firstRow _geographicMapCellPosition _index2 _index)
  (declare (ignorable _currentGeographicMapCellPosition _sensorRange _geographicMapCompositeInterface _geographicMapInterface _tiledLayer _totalCells _geographicMapCellPositionFactory _column _row _lastColumn _lastRow _firstColumn _firstRow _geographicMapCellPosition _index2 _index))
    (block jreturn
        (if (jm_shouldProcess_0 (VisibleCellPositionsSingleton.jm_getInstance_0))
            (progn
            (setf _currentGeographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 this))
            (jm_clear_0 (slot-value this 'f_sensorGeographicMapCellPositionList))
            (jm_add_1 (slot-value this 'f_sensorGeographicMapCellPositionList) _currentGeographicMapCellPosition)
            (setf _sensorRange (JR.i32 (* (slot-value this 'f_weaponRange) (UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER))))
            (setf _geographicMapCompositeInterface (slot-value this 'f_allBinaryGameLayerManagerP))
            (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
            (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
            (setf _totalCells (JR.idiv (JR.idiv _sensorRange (jm_getCellHeight_0 _tiledLayer)) 2))
            (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
            (setf _column (jm_getColumn_0 _currentGeographicMapCellPosition))
            (setf _row (jm_getRow_0 _currentGeographicMapCellPosition))
            (setf _lastColumn (JR.i32 (+ _column _totalCells)))
            (setf _lastRow (JR.i32 (+ _row _totalCells)))
            (if (> _lastColumn (jm_getColumns_0 _tiledLayer))
                (progn
                (setf _lastColumn (jm_getColumns_0 _tiledLayer))))
            (if (> _lastRow (jm_getRows_0 _tiledLayer))
                (progn
                (setf _lastRow (jm_getRows_0 _tiledLayer))))
            (setf _firstColumn (JR.i32 (- _column _totalCells)))
            (setf _firstRow (JR.i32 (- _row _totalCells)))
            (if (< _firstColumn 0)
                (progn
                (setf _firstColumn 0)))
            (if (< _firstRow 0)
                (progn
                (setf _firstRow 0)))
            (progn
                (setf _index (JR.i32 (- _lastColumn 1)))
                (block jbreak (loop while (>= _index _firstColumn) do
                    (block jcontinue
                (progn
                    (setf _index2 (JR.i32 (- _lastRow 1)))
                    (block jbreak (loop while (>= _index2 _firstRow) do
                        (block jcontinue
                    (setf _geographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory _index _index2))
                    (if (not (jm_contains_1 (slot-value this 'f_sensorGeographicMapCellPositionList) _geographicMapCellPosition))
                        (progn
                        (jm_add_1 (slot-value this 'f_sensorGeographicMapCellPositionList) _geographicMapCellPosition))))
                        (setf _index2 (JR.i32 (- _index2 1)))))))
                    (setf _index (JR.i32 (- _index 1)))))))))))

    
(unless (fboundp 'jm_getSensorGeographicMapCellPositionList_0) (defgeneric jm_getSensorGeographicMapCellPositionList_0 (this)))
(defmethod jm_getSensorGeographicMapCellPositionList_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_sensorGeographicMapCellPositionList)))))

    
(unless (fboundp 'jm_select_0) (defgeneric jm_select_0 (this)))
(defmethod jm_select_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_pathAnimation) (slot-value this 'f_initPathAnimation))
        (call-next-method this))))

    
(unless (fboundp 'jm_deselect_0) (defgeneric jm_deselect_0 (this)))
(defmethod jm_deselect_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_pathAnimation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
        (call-next-method this))))

    
(unless (fboundp 'jm_setSelected_1) (defgeneric jm_setSelected_1 (this p1)))
(defmethod jm_setSelected_1 ((this UnitLayer) _selected)
  (declare (ignorable this _selected))
  (let ()
    (block jreturn
        (call-next-method this _selected)
        (if _selected
            (progn
            (if (slot-value this 'f_debug)
                (progn
                (setf (slot-value this 'f_rtsLogHelper) (RTSLayerSelectedLogHelper.jm_getInstance_0))))
            (setf (slot-value this 'f_rtsLayer2LogHelper) (RTSLayer2SelectedLogHelper.jm_getInstance_0)))
            (progn
            (if (slot-value this 'f_debug)
                (progn
                (setf (slot-value this 'f_rtsLogHelper) (RTSLayerLogHelper.jm_getInstance_0))))
            (setf (slot-value this 'f_rtsLayer2LogHelper) (RTSLayer2LogHelper.jm_getInstance_0)))))))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_1) (defgeneric jm_setClosestGeographicMapCellHistory_1 (this p1)))
(defmethod jm_setClosestGeographicMapCellHistory_1 ((this UnitLayer) _pathsList)
  (declare (ignorable this _pathsList))
  (let (_closestIndex _shortestDistance _currentDistance _geographicMapCellPositionBasicArrayList _geographicMapCellPosition _index)
  (declare (ignorable _closestIndex _shortestDistance _currentDistance _geographicMapCellPositionBasicArrayList _geographicMapCellPosition _index))
    (block jreturn
        (jm_setClosestGeographicMapCellHistory_2 (slot-value this 'f_rtsLogHelper) this _pathsList)
        (setf _closestIndex (JR.i32 (- 1)))
        (setf _shortestDistance (Integer.jstatic_MAX_VALUE))
        (setf _currentDistance (Integer.jstatic_MAX_VALUE))
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _pathsList) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _geographicMapCellPositionBasicArrayList (jm_get_1 _pathsList _index))
            (setf _geographicMapCellPosition (jm_get_1 _geographicMapCellPositionBasicArrayList (JR.i32 (- (jm_size_0 _geographicMapCellPositionBasicArrayList) 1))))
            (setf _currentDistance (jm_getDistanceAt_2 (slot-value this 'f_layerDistanceUtil) this (jm_getMidPoint_0 _geographicMapCellPosition)))
            (if (< _currentDistance _shortestDistance)
                (progn
                (setf _shortestDistance _currentDistance)
                (setf _closestIndex _index))))
                (setf _index (JR.i32 (- _index 1))))))
        (if (>= _closestIndex 0)
            (progn
            (setf _geographicMapCellPositionBasicArrayList (jm_get_1 _pathsList _closestIndex))
            (setf _geographicMapCellPosition (jm_get_1 _geographicMapCellPositionBasicArrayList 0))
            (jm_teleportTo_1 this _geographicMapCellPosition))))))

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this UnitLayer) _geographicMapCellHistory _geographicMapCellPositionBasicArrayList)
  (declare (ignorable this _geographicMapCellHistory _geographicMapCellPositionBasicArrayList))
  (let ()
    (block jreturn
        (jm_trackAll_1 _geographicMapCellHistory _geographicMapCellPositionBasicArrayList))))

    
(unless (fboundp 'jm_onMovement_1) (defgeneric jm_onMovement_1 (this p1)))
(defmethod jm_onMovement_1 ((this UnitLayer) _trackingEvent)
  (declare (ignorable this _trackingEvent))
  (let (_layerInterface)
  (declare (ignorable _layerInterface))
    (block jreturn
        (handler-case (progn
            (setf _layerInterface (jm_getLayerInterface_0 _trackingEvent))
            (if (not (eq (aref (jm_getGroupInterface_0 _layerInterface) 0) (aref (jm_getGroupInterface_0 this) 0)))
                (progn
                (jm_add_1 (jm_getPossibleTargetList_0 (jm_getUnitWaypointBehavior_0 this)) _layerInterface)
                (jm_onMovementFound_1 _layerInterface (jm_getTrackingEvent_0 this)))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this "onMovement" _e)))))))

    
(unless (fboundp 'jm_onMovementFound_1) (defgeneric jm_onMovementFound_1 (this p1)))
(defmethod jm_onMovementFound_1 ((this UnitLayer) _trackingEvent)
  (declare (ignorable this _trackingEvent))
  (let (_layerInterface)
  (declare (ignorable _layerInterface))
    (block jreturn
        (setf _layerInterface (jm_getLayerInterface_0 _trackingEvent))
        (if (not (eq (aref (jm_getGroupInterface_0 _layerInterface) 0) (aref (jm_getGroupInterface_0 this) 0)))
            (progn
            (jm_add_1 (jm_getPossibleTargetList_0 (jm_getUnitWaypointBehavior_0 this)) _layerInterface))))))

    
(unless (fboundp 'jm_initRangeHack_0) (defgeneric jm_initRangeHack_0 (this)))
(defmethod jm_initRangeHack_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_basicWeaponPart _weaponProperties _sensorRange)
  (declare (ignorable _basicWeaponPart _weaponProperties _sensorRange))
    (block jreturn
        (setf _basicWeaponPart (aref (jm_getPartInterfaceArray_0 this) 0))
        (setf _weaponProperties (jm_getWeaponProperties_0 _basicWeaponPart))
        (setf (slot-value this 'f_weaponRange) (jm_getRange_0 _weaponProperties))
        (setf (slot-value this 'f_initRangeAnimation) (AdjustedCircleAnimation.jm_createW_4 (slot-value this 'f_weaponRange) (slot-value this 'f_weaponRange) (jm_getWidth_0 this) (slot-value (slot-value this 'f_basicColorFactory) 'f_GREEN)))
        (setf _sensorRange (JR.i32 (* (slot-value this 'f_weaponRange) (UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER))))
        (setf (slot-value this 'f_initSensorRangeAnimation) (AdjustedCircleAnimation.jm_createW_4 _sensorRange _sensorRange (jm_getWidth_0 this) (slot-value (slot-value this 'f_basicColorFactory) 'f_RED)))
        (jm_initRange_1 (jm_getUnitWaypointBehavior_0 this) (slot-value this 'f_weaponRange))
        (setf (slot-value (slot-value this 'f_fireTimeHelper) 'f_delay) (jm_getReloadTime_0 _weaponProperties)))))

    
(unless (fboundp 'jm_processBuiltTick_1) (defgeneric jm_processBuiltTick_1 (this p1)))
(defmethod jm_processBuiltTick_1 ((this UnitLayer) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let (_currentFrame _size)
  (declare (ignorable _currentFrame _size))
    (block jreturn
        (if (not (jm_isAlive_0 (jm_getHealthInterface_0 this)))
            (progn
            (if (jm_isReadyForExplosion_0 this)
                (progn
                (setf _currentFrame (jm_getFrame_0 (slot-value this 'f_destroyAnimationInterface)))
                (setf _size (JR.i32 (- (jm_getSize_0 (slot-value this 'f_destroyAnimationInterface)) 1)))
                (if (= _currentFrame _size)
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
                (jm_setReadyForExplosion_1 this t))))
            (progn
            (call-next-method this _allBinaryLayerManager)))
        (jm_tick_0 (slot-value this 'f_captionAnimationHelper))
        (jm_processTick_1 (jm_getUnitWaypointBehavior_0 this) _allBinaryLayerManager))))

    
(unless (fboundp 'jm_teleportTo_1) (defgeneric jm_teleportTo_1 (this p1)))
(defmethod jm_teleportTo_1 ((this UnitLayer) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_point)
  (declare (ignorable _point))
    (block jreturn
        (setf _point (jm_getMidPoint_0 _geographicMapCellPosition))
        (jm_setPosition_3 this (JR.i32 (- (jm_getX_0 _point) (jm_getHalfWidth_0 this))) (JR.i32 (- (jm_getY_0 _point) (jm_getHalfHeight_0 this))) (slot-value this 'f_z)))))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(defmethod jm_getCurrentGeographicMapCellPosition_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_geographicMapCompositeInterface _geographicMapInterface _geographicMapCellPosition _raceTrackGeographicMap)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface _geographicMapCellPosition _raceTrackGeographicMap))
    (block jreturn
        (setf _geographicMapCompositeInterface (slot-value this 'f_allBinaryGameLayerManagerP))
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf _geographicMapCellPosition (jm_getCellPositionAtXY_2 _geographicMapInterface (JR.i32 (+ (slot-value this 'f_x) (jm_getHalfWidth_0 this))) (JR.i32 (+ (slot-value this 'f_y) (jm_getHalfHeight_0 this)))))
        (setf _raceTrackGeographicMap _geographicMapInterface)
        (if (not (jm_isValid_1 _raceTrackGeographicMap _geographicMapCellPosition))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Position is not really on the map: " (JR.str _geographicMapCellPosition))))))
        (return-from jreturn _geographicMapCellPosition))))

    
(unless (fboundp 'jm_fire_2) (defgeneric jm_fire_2 (this p1 p2)))
(defmethod jm_fire_2 ((this UnitLayer) _layerManager _gameKeyEvent)
  (declare (ignorable this _layerManager _gameKeyEvent))
  (let ()
    (block jreturn
        (if (jm_isTimeTNT_0 (slot-value this 'f_fireTimeHelper))
            (progn
            (jm_fireAll_1 this _layerManager))
            (progn
            (jm_reload_0 this))))))

    
(unless (fboundp 'jm_left_0) (defgeneric jm_left_0 (this)))
(defmethod jm_left_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_previousRotation_0 (slot-value this 'f_initResourceAnimation))
        (jm_previousRotation_0 (slot-value this 'f_decalAnimation))
        (jm_previousRotation_0 (slot-value this 'f_rotationAnimationInterfaceP)))))

    
(unless (fboundp 'jm_right_0) (defgeneric jm_right_0 (this)))
(defmethod jm_right_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_nextRotation_0 (slot-value this 'f_initResourceAnimation))
        (jm_nextRotation_0 (slot-value this 'f_decalAnimation))
        (jm_nextRotation_0 (slot-value this 'f_rotationAnimationInterfaceP)))))

    
(unless (fboundp 'jm_down_0) (defgeneric jm_down_0 (this)))
(defmethod jm_down_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_velocityProperties)
  (declare (ignorable _velocityProperties))
    (block jreturn
        (setf _velocityProperties (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)))
        (if (not (jm_isOverXYMaxForwardVelocity_0 _velocityProperties))
            (progn
            (jm_accelerate_1 this (slot-value this 'f_decelerationBasicDecimal)))))))

    
(unless (fboundp 'jm_up_0) (defgeneric jm_up_0 (this)))
(defmethod jm_up_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_velocityProperties)
  (declare (ignorable _velocityProperties))
    (block jreturn
        (setf _velocityProperties (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)))
        (if (not (jm_isOverXYMaxForwardVelocity_0 _velocityProperties))
            (progn
            (jm_accelerate_1 this (slot-value this 'f_accelerationBasicDecimal)))))))

    
(unless (fboundp 'jm_initInputProcessors_0) (defgeneric jm_initInputProcessors_0 (this)))
(defmethod jm_initInputProcessors_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_RIGHT)) (SpecialRightGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_LEFT)) (SpecialLeftGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM0)) (SpecialFireGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_KEY_POUND)) (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM0)))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_DOWN)) (SpecialDownGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_UP)) (SpecialUpGameInputProcessor.jnew_1 this))
        (call-next-method this))))

    
(unless (fboundp 'jm_processInput_1) (defgeneric jm_processInput_1 (this p1)))
(defmethod jm_processInput_1 ((this UnitLayer) _layerManager)
  (declare (ignorable this _layerManager))
  (let (_list _size _anyType _key _index)
  (declare (ignorable _list _size _anyType _key _index))
    (block jreturn
        (setf _list (jm_getGameKeyEventList_0 this))
        (setf _size (jm_size_0 _list))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _anyType (jm_get_1 _list _index))
            (setf _key (GameKeyEventUtil.jm_getKey_1 _anyType))
            (jm_processEvent_2 (aref (slot-value this 'f_inputProcessorArray) _key) _layerManager (GameKeyEvent.jstatic_NONE)))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_clear_0 _list)
        (jm_groundFriction_0 this)
        (jm_move_0 this))))

    
(unless (fboundp 'jm_accelerate_1) (defgeneric jm_accelerate_1 (this p1)))
(defmethod jm_accelerate_1 ((this UnitLayer) _accelerate)
  (declare (ignorable this _accelerate))
  (let ()
    (block jreturn
        (jm_addVelocityi_3 (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)) (jm_getUnscaled_0 _accelerate) (jm_getAngle_0 (jm_getAngleInfoP_0 (slot-value this 'f_rotationAnimationInterfaceP))) 90))))

    
(unless (fboundp 'jm_fireAll_1) (defgeneric jm_fireAll_1 (this p1)))
(defmethod jm_fireAll_1 ((this UnitLayer) _layerManager)
  (declare (ignorable this _layerManager))
  (let (_angleInfo _angle _salvoInterface)
  (declare (ignorable _angleInfo _angle _salvoInterface))
    (block jreturn
        (setf _angleInfo (jm_getAngleInfoP_0 (slot-value this 'f_rotationAnimationInterfaceP)))
        (setf _angle (JR.i32 (+ (jm_getAngle_0 _angleInfo) (slot-value this 'f_slightAngle))))
        (jm_put_2 (slot-value this 'f_hashtable) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 1) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) (jm_getValue_0 (jm_getAt_1 (AngleFactory.jm_getInstance_0) _angle))))
        (setf _salvoInterface (aref (jm_getPartInterfaceArray_0 this) 0))
        (jm_process_3 _salvoInterface _layerManager (JR.i16 _angle) (JR.i16 90)))))

    
(unless (fboundp 'jm_downgrade_0) (defgeneric jm_downgrade_0 (this)))
(defmethod jm_downgrade_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (> (jm_getLevel_0 this) 1)
            (progn
            (call-next-method this))))))

    
(unless (fboundp 'jm_upgrade_0) (defgeneric jm_upgrade_0 (this)))
(defmethod jm_upgrade_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (call-next-method this)
        (jm_initRangeHack_0 this))))

    
(unless (fboundp 'jm_groundFriction_0) (defgeneric jm_groundFriction_0 (this)))
(defmethod jm_groundFriction_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_vehicleFrictionProperties)
  (declare (ignorable _vehicleFrictionProperties))
    (block jreturn
        (setf _vehicleFrictionProperties (jm_getVehicleFrictionProperties_0 (jm_getVehicleProperties_0 this)))
        (jm_friction_2 (jm_getVehicleFrictionProperties_0 (jm_getVehicleProperties_0 this)) (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)) (jm_getTireFrictionNominator_0 _vehicleFrictionProperties)))))

    
(unless (fboundp 'jm_trackTo_1) (defgeneric jm_trackTo_1 (this p1)))
(defmethod jm_trackTo_1 ((this UnitLayer) _reason)
  (declare (ignorable this _reason))
  (let (_waypointBehaviorBase _nextUnvisitedPathGeographicMapCellPosition _point _dx _dy)
  (declare (ignorable _waypointBehaviorBase _nextUnvisitedPathGeographicMapCellPosition _point _dx _dy))
    (block jreturn
        (setf _waypointBehaviorBase (slot-value this 'f_waypointBehaviorBase))
        (setf _nextUnvisitedPathGeographicMapCellPosition (jm_getNextUnvisitedPathGeographicMapCellPosition_0 _waypointBehaviorBase))
        (setf _point (jm_getMidPoint_0 _nextUnvisitedPathGeographicMapCellPosition))
        (setf _dx (JR.i32 (- (JR.i32 (+ (jm_getXP_0 this) (jm_getHalfWidth_0 this))) (jm_getX_0 _point))))
        (setf _dy (JR.i32 (- (JR.i32 (+ (jm_getYP_0 this) (jm_getHalfHeight_0 this))) (jm_getY_0 _point))))
        (jm_trackTo_5 (slot-value this 'f_rtsLogHelper) this _nextUnvisitedPathGeographicMapCellPosition _dx _dy _reason)
        (jm_trackToDXY_2 this _dx _dy))))

    
(unless (fboundp 'jm_trackToDXY_2) (defgeneric jm_trackToDXY_2 (this p1 p2)))
(defmethod jm_trackToDXY_2 ((this UnitLayer) _dx _dy)
  (declare (ignorable this _dx _dy))
  (let (_angleOfTarget)
  (declare (ignorable _angleOfTarget))
    (block jreturn
        (setf _angleOfTarget 0)
        (jm_trackToDXYTargetAngle_3 this _dx _dy _angleOfTarget))))

    
(unless (fboundp 'jm_turnTo_3) (defgeneric jm_turnTo_3 (this p1 p2 p3)))
(defmethod jm_turnTo_3 ((this UnitLayer) _dx _dy _targetAngle)
  (declare (ignorable this _dx _dy _targetAngle))
  (let (_waypointBehaviorBase _nextUnvisitedPathGeographicMapCellPosition _evading _angleInfo _angle _gameKeyEventFactory _deltaAngle2)
  (declare (ignorable _waypointBehaviorBase _nextUnvisitedPathGeographicMapCellPosition _evading _angleInfo _angle _gameKeyEventFactory _deltaAngle2))
    (block jreturn
        (setf _waypointBehaviorBase (slot-value this 'f_waypointBehaviorBase))
        (setf _nextUnvisitedPathGeographicMapCellPosition (jm_getNextUnvisitedPathGeographicMapCellPosition_0 _waypointBehaviorBase))
        (setf _evading nil)
        (if (eq (jm_getSensorAction_0 (jm_getUnitWaypointBehavior_0 this)) (slot-value (SensorActionFactory.jm_getInstance_0) 'f_EVADE))
            (progn
            (jm_evade_1 (slot-value this 'f_rtsLogHelper) this)
            (setf _evading t)
            (setf _targetAngle (JR.i32 (+ _targetAngle 180)))))
        (setf _angleInfo (jm_getAngleInfoP_0 (slot-value this 'f_rotationAnimationInterfaceP)))
        (setf _angle (jm_adjustAngleToFrameAngle_1 (FrameUtil.jm_getInstance_0) (JR.i32 (- (jm_getAngle_0 _angleInfo) 270))))
        (jm_turnTo_8 (slot-value this 'f_rtsLogHelper) this _dx _dy _angleInfo _angle (slot-value this 'f_movementAngle) _evading _targetAngle)
        (setf _gameKeyEventFactory (GameKeyEventFactory.jm_getInstance_0))
        (if (and (= _dx 0) (= _dy 0))
            (progn
            (jm_doneMoving_1 (slot-value this 'f_rtsLogHelper) this)
            (return-from jreturn t))
            (if (= (jm_getValue_0 (slot-value this 'f_movementAngle)) _angle)
            (progn
            (if (and (> _dx 0) (eq (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_LEFT)))
                (progn
                (jm_movingLeft_1 (slot-value this 'f_rtsLogHelper) this)
                (return-from jreturn nil)))
            (if (and (< _dx 0) (eq (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_RIGHT)))
                (progn
                (jm_movingRight_1 (slot-value this 'f_rtsLogHelper) this)
                (return-from jreturn nil)))
            (if (and (> _dy 0) (eq (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_UP)))
                (progn
                (jm_movingUp_1 (slot-value this 'f_rtsLogHelper) this)
                (return-from jreturn nil)))
            (if (and (< _dy 0) (eq (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_DOWN)))
                (progn
                (jm_movingDown_1 (slot-value this 'f_rtsLogHelper) this)
                (return-from jreturn nil)))
            (jm_currentMoveEnded_1 (slot-value this 'f_rtsLogHelper) this)
            (if (or (eq (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_LEFT)) (eq (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_RIGHT)))
                (progn
                (jm_handleDeltalY_2 this _dx _dy))
                (if (or (eq (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_UP)) (eq (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_DOWN)))
                (progn
                (jm_handleDeltalX_2 this _dx _dy))))
            (return-from jreturn t))
            (progn
            (if (not (eq _nextUnvisitedPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                (progn
                (if (not (eq (slot-value this 'f_steeringInsideGeographicMapCellPosition) _nextUnvisitedPathGeographicMapCellPosition))
                    (progn
                    (if (and (> (abs _dx) (abs _dy)) (/= _dy 0))
                        (progn
                        (jm_handleDeltalY_2 this _dx _dy))
                        (if (/= _dx 0)
                        (progn
                        (jm_handleDeltalX_2 this _dx _dy))
                        (progn
                        (jm_handleDeltalY_2 this _dx _dy))))))
                (setf _deltaAngle2 (JR.i32 (- (jm_getValue_0 (slot-value this 'f_movementAngle)) _angle)))
                (if (> _deltaAngle2 0)
                    (progn
                    (jm_rotateRight_1 (slot-value this 'f_rtsLogHelper) this)
                    (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_RIGHT))))
                    (progn
                    (jm_rotateLeft_1 (slot-value this 'f_rtsLogHelper) this)
                    (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_LEFT)))))
                (return-from jreturn t))
                (progn
                (jm_noRotation_1 (slot-value this 'f_rtsLogHelper) this)))
            (return-from jreturn nil)))))))

    
(unless (fboundp 'jm_handleDeltalX_2) (defgeneric jm_handleDeltalX_2 (this p1 p2)))
(defmethod jm_handleDeltalX_2 ((this UnitLayer) _dx _dy)
  (declare (ignorable this _dx _dy))
  (let (_waypointBehaviorBase _nextUnvisitedPathGeographicMapCellPosition)
  (declare (ignorable _waypointBehaviorBase _nextUnvisitedPathGeographicMapCellPosition))
    (block jreturn
        (setf _waypointBehaviorBase (slot-value this 'f_waypointBehaviorBase))
        (setf _nextUnvisitedPathGeographicMapCellPosition (jm_getNextUnvisitedPathGeographicMapCellPosition_0 _waypointBehaviorBase))
        (if (> _dx 0)
            (progn
            (setf (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_LEFT))
            (setf (slot-value this 'f_steeringInsideGeographicMapCellPosition) _nextUnvisitedPathGeographicMapCellPosition))
            (progn
            (setf (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_RIGHT))
            (setf (slot-value this 'f_steeringInsideGeographicMapCellPosition) _nextUnvisitedPathGeographicMapCellPosition)))
        (jm_handle_2 (slot-value this 'f_rtsLogHelper) this (slot-value this 'f_movementAngle)))))

    
(unless (fboundp 'jm_handleDeltalY_2) (defgeneric jm_handleDeltalY_2 (this p1 p2)))
(defmethod jm_handleDeltalY_2 ((this UnitLayer) _dx _dy)
  (declare (ignorable this _dx _dy))
  (let (_waypointBehaviorBase _nextUnvisitedPathGeographicMapCellPosition)
  (declare (ignorable _waypointBehaviorBase _nextUnvisitedPathGeographicMapCellPosition))
    (block jreturn
        (setf _waypointBehaviorBase (slot-value this 'f_waypointBehaviorBase))
        (setf _nextUnvisitedPathGeographicMapCellPosition (jm_getNextUnvisitedPathGeographicMapCellPosition_0 _waypointBehaviorBase))
        (if (> _dy 0)
            (progn
            (setf (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_UP))
            (setf (slot-value this 'f_steeringInsideGeographicMapCellPosition) _nextUnvisitedPathGeographicMapCellPosition))
            (progn
            (setf (slot-value this 'f_movementAngle) (slot-value (slot-value this 'f_angleFactory) 'f_DOWN))
            (setf (slot-value this 'f_steeringInsideGeographicMapCellPosition) _nextUnvisitedPathGeographicMapCellPosition)))
        (jm_handle_2 (slot-value this 'f_rtsLogHelper) this (slot-value this 'f_movementAngle)))))

    
(unless (fboundp 'jm_trackToDXYTargetAngle_3) (defgeneric jm_trackToDXYTargetAngle_3 (this p1 p2 p3)))
(defmethod jm_trackToDXYTargetAngle_3 ((this UnitLayer) _dx _dy _targetAngle)
  (declare (ignorable this _dx _dy _targetAngle))
  (let (_list _steeringVisitor _anyType _index)
  (declare (ignorable _list _steeringVisitor _anyType _index))
    (block jreturn
        (setf _list (jm_getSteeringVisitorList_0 (jm_getUnitWaypointBehavior_0 this)))
        (if (> (jm_size_0 _list) 0)
            (progn
            (progn
                (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _steeringVisitor (jm_get_1 _list _index))
                (setf _anyType (jm_visit_1 _steeringVisitor this))
                (if (null _anyType)
                    (progn
                    (jm_removeAt_1 _list _index))))
                    (setf _index (JR.i32 (- _index 1))))))
            (jm_fireOrMove_0 this))
            (if (not (jm_turnTo_3 this _dx _dy _targetAngle))
            (progn
            (jm_fireOrMove_0 this)))))))

    
(unless (fboundp 'jm_fireOrMove_0) (defgeneric jm_fireOrMove_0 (this)))
(defmethod jm_fireOrMove_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_gameKeyEventFactory)
  (declare (ignorable _gameKeyEventFactory))
    (block jreturn
        (setf _gameKeyEventFactory (GameKeyEventFactory.jm_getInstance_0))
        (if (jm_needToMove_0 (jm_getUnitWaypointBehavior_0 this))
            (progn
            (jm_steeringUp_1 (slot-value this 'f_rtsLayer2LogHelper) this)
            (if (and (slot-value this 'f_showMoreCaptionStates) (not (jm_isShowing_0 (slot-value this 'f_captionAnimationHelper))))
                (progn
                (jm_update_2 (slot-value this 'f_captionAnimationHelper) (UnitLayer.jstatic_MOVE) (slot-value (slot-value this 'f_basicColorFactory) 'f_GREEN))))
            (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_UP))))
            (progn
            (jm_update_2 (slot-value this 'f_captionAnimationHelper) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_FIRE) (slot-value (slot-value this 'f_basicColorFactory) 'f_RED))
            (jm_steeringFireOrStop_1 (slot-value this 'f_rtsLayer2LogHelper) this)
            (jm_allStop_0 this)
            (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 _gameKeyEventFactory this (Canvas.jstatic_KEY_NUM0)))
            (jm_fireEvent_1 (TrackingEventHandler.jm_getInstance_0) (jm_getTrackingEvent_0 this)))))))

    
(unless (fboundp 'jm_move_0) (defgeneric jm_move_0 (this)))
(defmethod jm_move_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_velocityProperties _velocityXScaled _velocityYScaled _geographicMapCompositeInterface _geographicMapInterface _cellPosition _allbinaryLayer _tiledLayer _tiledLayerUtil _x _y)
  (declare (ignorable _velocityProperties _velocityXScaled _velocityYScaled _geographicMapCompositeInterface _geographicMapInterface _cellPosition _allbinaryLayer _tiledLayer _tiledLayerUtil _x _y))
    (block jreturn
        (handler-case (progn
            (setf _velocityProperties (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)))
            (setf _velocityXScaled (jm_getScaled_0 (jm_getVelocityXBasicDecimalP_0 _velocityProperties)))
            (setf _velocityYScaled (jm_getScaled_0 (jm_getVelocityYBasicDecimalP_0 _velocityProperties)))
            (jm_move_0 (jm_getUnitWaypointBehavior_0 this))
            (if (or (/= _velocityXScaled 0) (/= _velocityYScaled 0))
                (progn
                (jm_setMoving_1 (jm_getUnitWaypointBehavior_0 this) t)
                (setf _geographicMapCompositeInterface (slot-value this 'f_allBinaryGameLayerManagerP))
                (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
                (jm_getAllDXY_5 (slot-value this 'f_layerPartialCellPositionsUtil) _geographicMapInterface this (JR.i32 _velocityXScaled) (JR.i32 _velocityYScaled) (UnitLayer.jm_getPartialpositionlist_0))
                (setf _cellPosition (jm_getCellPositionWithDrop_1 (DropCellPositionHistory.jm_getInstance_0) (UnitLayer.jm_getPartialpositionlist_0)))
                (if (eq _cellPosition (slot-value (slot-value this 'f_cellPositionFactory) 'f_NONE))
                    (progn
                    (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
                    (setf _tiledLayerUtil (TiledLayerUtil.jm_getInstance_0))
                    (setf _x (JR.i32 (+ (slot-value this 'f_x) (JR.i32 _velocityXScaled))))
                    (setf _y (JR.i32 (+ (slot-value this 'f_y) (JR.i32 _velocityYScaled))))
                    (setf _x (jm_keepOnMapX_3 _tiledLayerUtil _tiledLayer _x (jm_getWidth_0 this)))
                    (setf _y (jm_keepOnMapY_3 _tiledLayerUtil _tiledLayer _y (jm_getHeight_0 this)))
                    (jm_setPosition_3 this _x _y (slot-value this 'f_z)))
                    (progn
                    (setf _allbinaryLayer (jm_getLayerInterface_1 (DropCellPositionHistory.jm_getInstance_0) _cellPosition))
                    (jm_setMovingFromStopped_1 (jm_getUnitWaypointBehavior_0 this) nil)
                    (jm_addBuildingChase_2 (jm_getUnitWaypointBehavior_0 this) _allbinaryLayer _cellPosition)))))
            (if (jm_isMoving_0 (jm_getUnitWaypointBehavior_0 this))
                (progn
                (jm_fireEvent_1 (TrackingEventHandler.jm_getInstance_0) (jm_getTrackingEvent_0 this)))
                (progn
                (jm_setMovingFromStopped_1 (jm_getUnitWaypointBehavior_0 this) nil)))
            (if (and (jm_isMovingFromStopped_0 (jm_getUnitWaypointBehavior_0 this)) (jm_isVisible_0 this))
                (progn
                (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (slot-value this 'f_moveSoundInterface)))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this "move" _e)))))))

    
(unless (fboundp 'jm_allStop_0) (defgeneric jm_allStop_0 (this)))
(defmethod jm_allStop_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_velocityProperties)
  (declare (ignorable _velocityProperties))
    (block jreturn
        (setf _velocityProperties (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)))
        (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 _velocityProperties) 0)
        (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 _velocityProperties) 0))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this UnitLayer) _graphics)
  (declare (ignorable this _graphics))
  (let (_viewPosition _viewX _viewY)
  (declare (ignorable _viewPosition _viewX _viewY))
    (block jreturn
        (if (jm_isVisible_0 this)
            (progn
            (call-next-method this _graphics)
            (setf _viewPosition (jm_getViewPosition_0 this))
            (setf _viewX (jm_getX_0 _viewPosition))
            (setf _viewY (jm_getY_0 _viewPosition))
            (jm_paintXY_3 (slot-value this 'f_decalAnimation) _graphics _viewX _viewY)
            (jm_paintXY_3 (slot-value this 'f_rangeAnimation) _graphics _viewX _viewY)
            (jm_paintXY_3 (slot-value this 'f_sensorRangeAnimation) _graphics _viewX _viewY)
            (jm_paint_1 (slot-value this 'f_damageFloatersPaintableInterface) _graphics)
            (jm_paint_1 (slot-value this 'f_healthBar) _graphics)
            (jm_paintXY_3 (slot-value this 'f_captionAnimationHelper) _graphics _viewX _viewY)
            (jm_paintXY_3 (slot-value this 'f_pathAnimation) _graphics _viewX _viewY)
            (jm_paintXY_3 (slot-value this 'f_resourceAnimation) _graphics _viewX _viewY))))))

    
(unless (fboundp 'jm_onBuildingEvent_1) (defgeneric jm_onBuildingEvent_1 (this p1)))
(defmethod jm_onBuildingEvent_1 ((this UnitLayer) _event)
  (declare (ignorable this _event))
  (let (_buildingLayer)
  (declare (ignorable _buildingLayer))
    (block jreturn
        (setf _buildingLayer (jm_getRtsLayer_0 _event))
        (jm_moveAwayFromBuilding_1 (jm_getUnitWaypointBehavior_0 this) _buildingLayer))))

    
(unless (fboundp 'jm_getVehicleProperties_0) (defgeneric jm_getVehicleProperties_0 (this)))
(defmethod jm_getVehicleProperties_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_vehicleProperties)))))

    
(unless (fboundp 'jm_damage_2) (defgeneric jm_damage_2 (this p1 p2)))
(defmethod jm_damage_2 ((this UnitLayer) _damage _damageType)
  (declare (ignorable this _damage _damageType))
  (let ()
    (block jreturn
        (call-next-method this _damage _damageType)
        (jm_add_1 (slot-value this 'f_damageFloaters) _damage)
        (if (> _damage 0)
            (progn
            (jm_damage_1 (jm_getHealthInterface_0 this) _damage))))))

    
(unless (fboundp 'jm_getDamage_1) (defgeneric jm_getDamage_1 (this p1)))
(defmethod jm_getDamage_1 ((this UnitLayer) _damageType)
  (declare (ignorable this _damageType))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_setDestroyed_1) (defgeneric jm_setDestroyed_1 (this p1)))
(defmethod jm_setDestroyed_1 ((this UnitLayer) _destroyed)
  (declare (ignorable this _destroyed))
  (let (_damage)
  (declare (ignorable _damage))
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_START) this "setDestroyed")
        (call-next-method this _destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeListener_1 (WaypointEventHandlerFactory.jm_getInstance_1 (aref (jm_getGroupInterface_0 this) 0)) (jm_getUnitWaypointBehavior_0 this))
            (jm_removeListener_1 (TrackingEventHandler.jm_getInstance_0) this)
            (jm_removeListener_1 (BuildingEventHandler.jm_getInstance_0) this)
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

    
(unless (fboundp 'jm_getLoad_0) (defgeneric jm_getLoad_0 (this)))
(defmethod jm_getLoad_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_resourceLoad)))))

    
(unless (fboundp 'jm_clearResourceAnimation_0) (defgeneric jm_clearResourceAnimation_0 (this)))
(defmethod jm_clearResourceAnimation_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_resourceAnimation) (jm_getInstance_1 (NullIndexedAnimationFactory.jm_getFactoryInstance_0) 0)))))

    
(unless (fboundp 'jm_setLoad_1) (defgeneric jm_setLoad_1 (this p1)))
(defmethod jm_setLoad_1 ((this UnitLayer) _resource)
  (declare (ignorable this _resource))
  (let ()
    (block jreturn
        (if (> _resource 0)
            (progn
            (setf (slot-value this 'f_resourceAnimation) (slot-value this 'f_initResourceAnimation)))
            (progn
            (jm_clearResourceAnimation_0 this)))
        (setf (slot-value this 'f_resourceLoad) _resource))))

    
(unless (fboundp 'jm_addLoad_1) (defgeneric jm_addLoad_1 (this p1)))
(defmethod jm_addLoad_1 ((this UnitLayer) _resource)
  (declare (ignorable this _resource))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_resourceLoad) (JR.i32 (+ (slot-value this 'f_resourceLoad) _resource))))))

    
(unless (fboundp 'jm_handleCost_1) (defgeneric jm_handleCost_1 (this p1)))
(defmethod jm_handleCost_1 ((this UnitLayer) _ownerLayer)
  (declare (ignorable this _ownerLayer))
  (let ()
    (block jreturn
        (if (> (jm_getLoad_0 this) 0)
            (progn
            (jm_setValue_1 (slot-value this 'f_CAPITAL_EVENT) (jm_getLoad_0 this))
            (jm_fireEvent_1 (CapitalEventHandlerFactory.jm_getInstance_1 (aref (jm_getGroupInterface_0 _ownerLayer) 0)) (slot-value this 'f_CAPITAL_EVENT))
            (jm_setLoad_1 this 0))))))

    
(unless (fboundp 'jm_createHudPaintable_0) (defgeneric jm_createHudPaintable_0 (this)))
(defmethod jm_createHudPaintable_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_rtsLayerHudPaintable)
  (declare (ignorable _rtsLayerHudPaintable))
    (block jreturn
        (setf _rtsLayerHudPaintable (RTSLayerHudPaintable.jm_getInstance_0))
        (jm_setBasicColorP_1 _rtsLayerHudPaintable (jm_getForegroundBasicColor_0 (slot-value this 'f_allBinaryGameLayerManagerP)))
        (jm_setRtsLayer_1 _rtsLayerHudPaintable this)
        (return-from jreturn _rtsLayerHudPaintable))))

    
(unless (fboundp 'jm_getHudPaintable_0) (defgeneric jm_getHudPaintable_0 (this)))
(defmethod jm_getHudPaintable_0 ((this UnitLayer))
  (declare (ignorable this))
  (let (_rtsLayerHudPaintable)
  (declare (ignorable _rtsLayerHudPaintable))
    (block jreturn
        (setf _rtsLayerHudPaintable (RTSLayerHudPaintable.jm_getInstance_0))
        (return-from jreturn _rtsLayerHudPaintable))))

    
(unless (fboundp 'jm_getType_0) (defgeneric jm_getType_0 (this)))
(defmethod jm_getType_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 1))))

    
(defun UnitLayer.jm_getStaticType_0 ()
  (let ()
    (block jreturn
        (return-from jreturn 1))))

    
(unless (fboundp 'jm_getUnitWaypointBehavior_0) (defgeneric jm_getUnitWaypointBehavior_0 (this)))
(defmethod jm_getUnitWaypointBehavior_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getWaypointBehavior_0 this)))))

    
(unless (fboundp 'jm_getTrackingEvent_0) (defgeneric jm_getTrackingEvent_0 (this)))
(defmethod jm_getTrackingEvent_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_trackingEvent)))))

    
(unless (fboundp 'jm_getCaptionAnimationHelper_0) (defgeneric jm_getCaptionAnimationHelper_0 (this)))
(defmethod jm_getCaptionAnimationHelper_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_captionAnimationHelper)))))

    
(unless (fboundp 'jm_isSelfUpgradeable_0) (defgeneric jm_isSelfUpgradeable_0 (this)))
(defmethod jm_isSelfUpgradeable_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getMaxResourceLoad_0) (defgeneric jm_getMaxResourceLoad_0 (this)))
(defmethod jm_getMaxResourceLoad_0 ((this UnitLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_maxResourceLoad)))))

    
(defun UnitLayer.jm_getPartialpositionlist_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (UnitLayer.jstatic_partialPositionList)))))
(JR.inheritStatics "UnitLayer" "AdvancedRTSGameLayer")
(JR.inheritStatics "UnitLayer" "BuildingEventListenerInterface")
(JR.inheritStatics "UnitLayer" "TrackingEventListenerInterface")


(JR.classPackage "UnitLayer" "org.allbinary.game.layer.unit")

