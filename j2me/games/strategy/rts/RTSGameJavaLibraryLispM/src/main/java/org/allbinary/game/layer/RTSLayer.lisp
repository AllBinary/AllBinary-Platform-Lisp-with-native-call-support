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

(defclass RTSLayer (MultiPlayerGameLayer)
  ((f_debug :initform nil)
   (f_showMoreCaptionStates :initform nil)
   (f_inputProcessorArray :initform nil)
   (f_rtsLayer2LogHelper :initform nil)
   (f_waypointLogHelperP :initform nil)
   (f_waypoint2LogHelperP :initform nil)
   (f_waypointRunnableLogHelperP :initform nil)
   (f_rtsFormInput :initform nil)
   (f_verticleBuildAnimationInterface :initform nil)
   (f_rangeAnimation :initform nil)
   (f_initRangeAnimation :initform nil)
   (f_sensorRangeAnimation :initform nil)
   (f_initSensorRangeAnimation :initform nil)
   (f_baseAnimationInterface :initform nil)
   (f_buildFrameTimeHelper :initform nil)
   (f_buildAnimationInterface :initform nil)
   (f_animationInterface :initform nil)
   (f_initAnimationInterface :initform nil)
   (f_indexedButShouldBeRotationAnimationInterface :initform nil)
   (f_emptyAnimationInterface :initform nil)
   (f_destroyAnimationInterface :initform nil)
   (f_fireTimeHelper :initform nil)
   (f_rootName :initform nil)
   (f_hashtable :initform nil)
   (f_BUILD_VALUE :initform 0)
   (f_geographicMapCellPositionAreaBase :initform nil)
   (f_healthInterface :initform nil)
   (f_level :initform 0)
   (f_maxLevel :initform 0)
   (f_hackVerticleBuild :initform 0)
   (f_slightAngle :initform 0)
   (f_percentCompleteP :initform 0)
   (f_destroyed :initform nil)
   (f_selected :initform nil)
   (f_rtsLayerUtil :initform nil)
   (f_layerDistanceUtil :initform nil)))

(defvar RTSLayer.jcell_id :jnone)
(defun RTSLayer.jstatic_id ()
  (when (eq RTSLayer.jcell_id :jnone) (setf RTSLayer.jcell_id 0))
  RTSLayer.jcell_id)
(defun (setf RTSLayer.jstatic_id) (value) (setf RTSLayer.jcell_id value))

(defvar RTSLayer.jcell_MAIN_INDEX :jnone)
(defun RTSLayer.jstatic_MAIN_INDEX ()
  (when (eq RTSLayer.jcell_MAIN_INDEX :jnone) (setf RTSLayer.jcell_MAIN_INDEX 0))
  RTSLayer.jcell_MAIN_INDEX)
(defun (setf RTSLayer.jstatic_MAIN_INDEX) (value) (setf RTSLayer.jcell_MAIN_INDEX value))

(defvar RTSLayer.jcell_SECONDARY_INDEX :jnone)
(defun RTSLayer.jstatic_SECONDARY_INDEX ()
  (when (eq RTSLayer.jcell_SECONDARY_INDEX :jnone) (setf RTSLayer.jcell_SECONDARY_INDEX 1))
  RTSLayer.jcell_SECONDARY_INDEX)
(defun (setf RTSLayer.jstatic_SECONDARY_INDEX) (value) (setf RTSLayer.jcell_SECONDARY_INDEX value))

    
(defun RTSLayer.jm_createSimulatedInstance_1 (_remoteInfo)
  (declare (ignorable _remoteInfo))
  (let (_nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface)
  (declare (ignorable _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface))
    (block jreturn
        (setf _nullAnimationInterfaceFactoryInterface (NullAnimationFactory.jm_getFactoryInstance_0))
        (setf _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0))
        (return-from jreturn (RTSLayer.jnew_16 (RemoteInfo.jstatic_REMOTE_INFO) (slot-value (GroupFactory.jm_getInstance_0) 'f_NULL_GROUP_ARRAY) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Health.jstatic_NULL_HEALTH) (NullRTSFormInputFactory.jm_getInstance_0) _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullAnimationInterfaceFactoryInterface _nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0) (RectangleFactory.jstatic_SINGLETON) 0 0 (TileLayerPositionIntoViewPosition.jnew_0))))))

    
(defun RTSLayer.jnew_16 (_remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
  (declare (ignorable _remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition))
  (let ((this (make-instance 'RTSLayer)))
    (RTSLayer.jinit_16 this _remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
    this))

(defun RTSLayer.jinit_16 (this _remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition)
  (declare (ignorable this _remoteInfo _groupInterface _rootName _name _healthInterface _rtsFormInput _animationInterfaceFactoryInterface _emptyAnimationInterfaceFactoryInterface _baseAnimationInterfaceFactoryInterface _buildAnimationInterfaceFactoryInterface _verticleBuildAnimationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y _viewPosition))
  (let (_animation)
  (declare (ignorable _animation))
    (block jreturn
        (progn (JR.superInit "MultiPlayerGameLayer" 5 this _remoteInfo _groupInterface _name _rectangle _viewPosition)
    (setf (slot-value this 'f_debug) t)
    (setf (slot-value this 'f_showMoreCaptionStates) (slot-value this 'f_debug))
    (setf (slot-value this 'f_inputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    (setf (slot-value this 'f_rtsLayer2LogHelper) (RTSLayer2LogHelper.jm_getInstance_0))
    (setf (slot-value this 'f_waypointLogHelperP) (WaypointLogHelper.jm_getInstance_0))
    (setf (slot-value this 'f_waypoint2LogHelperP) (Waypoint2LogHelper.jm_getInstance_0))
    (setf (slot-value this 'f_waypointRunnableLogHelperP) (WaypointRunnableLogHelper.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_buildFrameTimeHelper) (TimeDelayHelper.jnew_1 50))
    
    
    
    
    
    
    (setf (slot-value this 'f_fireTimeHelper) (TimeDelayHelper.jnew_1 700))
    
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_BUILD_VALUE) 63)
    
    (setf (slot-value this 'f_healthInterface) (Health.jstatic_NULL_HEALTH))
    (setf (slot-value this 'f_level) 1)
    (setf (slot-value this 'f_maxLevel) 1)
    (setf (slot-value this 'f_hackVerticleBuild) (slot-value this 'f_BUILD_VALUE))
    (setf (slot-value this 'f_slightAngle) 0)
    
    (setf (slot-value this 'f_destroyed) nil)
    (setf (slot-value this 'f_selected) nil)
    (setf (slot-value this 'f_rtsLayerUtil) (RTSLayerUtil.jm_getInstance_0))
    (setf (slot-value this 'f_layerDistanceUtil) (LayerDistanceUtil.jm_getInstance_0)) nil)
        (jm_initInputProcessors_0 this)
        (setf (slot-value this 'f_rootName) _rootName)
        (setf (slot-value this 'f_healthInterface) _healthInterface)
        (setf (slot-value this 'f_rtsFormInput) _rtsFormInput)
        (jm_setPosition_3 this _x _y (slot-value this 'f_z))
        (setf (slot-value this 'f_verticleBuildAnimationInterface) (jm_getInstance_1 _verticleBuildAnimationInterfaceFactoryInterface 0))
        (setf (slot-value this 'f_buildAnimationInterface) (jm_getInstance_1 _buildAnimationInterfaceFactoryInterface 0))
        (setf (slot-value this 'f_baseAnimationInterface) (jm_getInstance_1 _baseAnimationInterfaceFactoryInterface 0))
        (setf (slot-value this 'f_emptyAnimationInterface) (jm_getInstance_1 _emptyAnimationInterfaceFactoryInterface 0))
        (setf (slot-value this 'f_indexedButShouldBeRotationAnimationInterface) (jm_getInstance_1 _animationInterfaceFactoryInterface 0))
        (setf (slot-value this 'f_initAnimationInterface) (slot-value this 'f_indexedButShouldBeRotationAnimationInterface))
        (setf (slot-value this 'f_destroyAnimationInterface) (jm_getInstanceAnimation_1 _proceduralAnimationInterfaceFactoryInterface (slot-value this 'f_indexedButShouldBeRotationAnimationInterface)))
        (setf _animation (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
        (setf (slot-value this 'f_rangeAnimation) _animation)
        (setf (slot-value this 'f_initRangeAnimation) _animation)
        (setf (slot-value this 'f_sensorRangeAnimation) _animation)
        (setf (slot-value this 'f_initSensorRangeAnimation) _animation)
        (setf (slot-value this 'f_animationInterface) (slot-value this 'f_initAnimationInterface))
        (setf (slot-value this 'f_geographicMapCellPositionAreaBase) (GeographicMapCellPositionArea.jnew_1 this))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this RTSLayer) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let (_geographicMapCompositeInterface _geographicMapInterface _tiledLayer _viewPosition2)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface _tiledLayer _viewPosition2))
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager)
        (setf _geographicMapCompositeInterface (slot-value this 'f_allBinaryGameLayerManagerP))
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf _viewPosition2 (jm_getViewPosition_0 this))
        (jm_setTiledLayer_1 _viewPosition2 _tiledLayer)
        (jm_updateWaypointBehavior_1 this _geographicMapInterface))))

    
(unless (fboundp 'jm_updateWaypointBehavior_1) (defgeneric jm_updateWaypointBehavior_1 (this p1)))
(defmethod jm_updateWaypointBehavior_1 ((this RTSLayer) _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (let ()
    (block jreturn
        (jm_update_1 (slot-value this 'f_geographicMapCellPositionAreaBase) _geographicMapInterface))))

    
(unless (fboundp 'jm_construct_1) (defgeneric jm_construct_1 (this p1)))
(defmethod jm_construct_1 ((this RTSLayer) _rtsPlayerLayerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface))
  (let ()
    (block jreturn
        (jm_addListener_1 (ViewPositionEventHandler.jm_getInstance_0) this)
        (setf (slot-value this 'f_animationInterface) (slot-value this 'f_buildAnimationInterface))
        (setf (slot-value this 'f_hackVerticleBuild) 0))))

    
(unless (fboundp 'jm_select_0) (defgeneric jm_select_0 (this)))
(defmethod jm_select_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_rangeAnimation) (slot-value this 'f_initRangeAnimation))
        (setf (slot-value this 'f_sensorRangeAnimation) (slot-value this 'f_initSensorRangeAnimation))
        (jm_setSelected_1 this t))))

    
(unless (fboundp 'jm_deselect_0) (defgeneric jm_deselect_0 (this)))
(defmethod jm_deselect_0 ((this RTSLayer))
  (declare (ignorable this))
  (let (_animation)
  (declare (ignorable _animation))
    (block jreturn
        (setf _animation (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
        (setf (slot-value this 'f_rangeAnimation) _animation)
        (setf (slot-value this 'f_sensorRangeAnimation) _animation)
        (jm_setSelected_1 this nil))))

    
(unless (fboundp 'jm_setSelected_1) (defgeneric jm_setSelected_1 (this p1)))
(defmethod jm_setSelected_1 ((this RTSLayer) _selected)
  (declare (ignorable this _selected))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_selected) _selected))))

    
(unless (fboundp 'jm_isSelected_0) (defgeneric jm_isSelected_0 (this)))
(defmethod jm_isSelected_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_selected)))))

    
(unless (fboundp 'jm_getPercentComplete_0) (defgeneric jm_getPercentComplete_0 (this)))
(defmethod jm_getPercentComplete_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_percentCompleteP)))))

    
(unless (fboundp 'jm_getScrollSelectionForm_0) (defgeneric jm_getScrollSelectionForm_0 (this)))
(defmethod jm_getScrollSelectionForm_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (ScrollSelectionForm.jm_getNullScrollSelectionForm_0)))))

    
(unless (fboundp 'jm_initInputProcessors_0) (defgeneric jm_initInputProcessors_0 (this)))
(defmethod jm_initInputProcessors_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (GameInputProcessorUtil.jm_init_1 (slot-value this 'f_inputProcessorArray)))))

    
(unless (fboundp 'jm_processBuiltTick_1) (defgeneric jm_processBuiltTick_1 (this p1)))
(defmethod jm_processBuiltTick_1 ((this RTSLayer) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_animationInterface) (slot-value this 'f_indexedButShouldBeRotationAnimationInterface)))))

    
(unless (fboundp 'jm_processTick_1) (defgeneric jm_processTick_1 (this p1)))
(defmethod jm_processTick_1 ((this RTSLayer) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let ()
    (block jreturn
        (handler-case (progn
            (if (jm_isCompleted_0 this)
                (progn
                (jm_processBuiltTick_1 this _allBinaryLayerManager))
                (progn
                (jm_build_0 this))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this "processTick" _e)))))))

    
(unless (fboundp 'jm_processInput_1) (defgeneric jm_processInput_1 (this p1)))
(defmethod jm_processInput_1 ((this RTSLayer) _layerManager)
  (declare (ignorable this _layerManager))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_reload_0) (defgeneric jm_reload_0 (this)))
(defmethod jm_reload_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onMovement_1) (defgeneric jm_onMovement_1 (this p1)))
(defmethod jm_onMovement_1 ((this RTSLayer) _trackingEvent)
  (declare (ignorable this _trackingEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onMovementFound_1) (defgeneric jm_onMovementFound_1 (this p1)))
(defmethod jm_onMovementFound_1 ((this RTSLayer) _trackingEvent)
  (declare (ignorable this _trackingEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this RTSLayer) _graphics)
  (declare (ignorable this _graphics))
  (let (_viewPosition _viewX _viewY)
  (declare (ignorable _viewPosition _viewX _viewY))
    (block jreturn
        (jm_paintFirst_1 this _graphics)
        (setf _viewPosition (jm_getViewPosition_0 this))
        (setf _viewX (jm_getX_0 _viewPosition))
        (setf _viewY (jm_getY_0 _viewPosition))
        (jm_paintXY_3 (jm_getAnimationInterface_0 this) _graphics _viewX _viewY))))

    
(unless (fboundp 'jm_damage_2) (defgeneric jm_damage_2 (this p1 p2)))
(defmethod jm_damage_2 ((this RTSLayer) _damage _damageType)
  (declare (ignorable this _damage _damageType))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getSourceId_0) (defgeneric jm_getSourceId_0 (this)))
(defmethod jm_getSourceId_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (RTSLayer.jstatic_id)))))

    
(unless (fboundp 'jm_downgrade_0) (defgeneric jm_downgrade_0 (this)))
(defmethod jm_downgrade_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_downgrade_1 (slot-value this 'f_rtsLayerUtil) this))))

    
(unless (fboundp 'jm_upgrade_0) (defgeneric jm_upgrade_0 (this)))
(defmethod jm_upgrade_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_upgrade_1 (slot-value this 'f_rtsLayerUtil) this))))

    
(unless (fboundp 'jm_isCompleted_0) (defgeneric jm_isCompleted_0 (this)))
(defmethod jm_isCompleted_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (< (slot-value this 'f_hackVerticleBuild) (slot-value this 'f_BUILD_VALUE))
            (progn
            (return-from jreturn nil))
            (progn
            (return-from jreturn t))))))

    
(unless (fboundp 'jm_build_0) (defgeneric jm_build_0 (this)))
(defmethod jm_build_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isTimeTNT_0 (slot-value this 'f_buildFrameTimeHelper))
            (progn
            (setf (slot-value this 'f_animationInterface) (slot-value this 'f_buildAnimationInterface))
            (jm_nextFrame_0 (slot-value this 'f_verticleBuildAnimationInterface))
            (setf (slot-value this 'f_hackVerticleBuild) (JR.i32 (+ (slot-value this 'f_hackVerticleBuild) 1)))))
        (setf (slot-value this 'f_percentCompleteP) (JR.idiv (JR.i32 (* 100 (slot-value this 'f_hackVerticleBuild))) (slot-value this 'f_BUILD_VALUE)))
        (jm_updateInfo_0 (jm_getHudPaintable_0 this)))))

    
(unless (fboundp 'jm_isSelfUpgradeable_0) (defgeneric jm_isSelfUpgradeable_0 (this)))
(defmethod jm_isSelfUpgradeable_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_getCost_0) (defgeneric jm_getCost_0 (this)))
(defmethod jm_getCost_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getCost_1 (slot-value this 'f_rtsLayerUtil) this)))))

    
(unless (fboundp 'jm_getDowngradeCost_0) (defgeneric jm_getDowngradeCost_0 (this)))
(defmethod jm_getDowngradeCost_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getDowngradeCost_1 (slot-value this 'f_rtsLayerUtil) this)))))

    
(unless (fboundp 'jm_getUpgradeCost_0) (defgeneric jm_getUpgradeCost_0 (this)))
(defmethod jm_getUpgradeCost_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getUpgradeCost_1 (slot-value this 'f_rtsLayerUtil) this)))))

    
(unless (fboundp 'jm_isUpgradeable_0) (defgeneric jm_isUpgradeable_0 (this)))
(defmethod jm_isUpgradeable_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (< (jm_getLevel_0 this) (jm_getMaxLevel_0 this))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_isDowngradeable_0) (defgeneric jm_isDowngradeable_0 (this)))
(defmethod jm_isDowngradeable_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (> (jm_getLevel_0 this) 1)
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_getLevel_0) (defgeneric jm_getLevel_0 (this)))
(defmethod jm_getLevel_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_level)))))

    
(unless (fboundp 'jm_setLevel_1) (defgeneric jm_setLevel_1 (this p1)))
(defmethod jm_setLevel_1 ((this RTSLayer) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_level) _level))))

    
(unless (fboundp 'jm_getVerticleBuildAnimationInterface_0) (defgeneric jm_getVerticleBuildAnimationInterface_0 (this)))
(defmethod jm_getVerticleBuildAnimationInterface_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_verticleBuildAnimationInterface)))))

    
(unless (fboundp 'jm_getAnimationInterface_0) (defgeneric jm_getAnimationInterface_0 (this)))
(defmethod jm_getAnimationInterface_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_animationInterface)))))

    
(unless (fboundp 'jm_setAnimationInterface_1) (defgeneric jm_setAnimationInterface_1 (this p1)))
(defmethod jm_setAnimationInterface_1 ((this RTSLayer) _animationInterface)
  (declare (ignorable this _animationInterface))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_animationInterface) _animationInterface))))

    
(unless (fboundp 'jm_setTarget_1) (defgeneric jm_setTarget_1 (this p1)))
(defmethod jm_setTarget_1 ((this RTSLayer) _targetGameLayer)
  (declare (ignorable this _targetGameLayer))
  (let (_anotherTargetDistance _waypointBehaviorBase)
  (declare (ignorable _anotherTargetDistance _waypointBehaviorBase))
    (block jreturn
        (setf _anotherTargetDistance (jm_getDistance_2 (slot-value this 'f_layerDistanceUtil) this _targetGameLayer))
        (setf _waypointBehaviorBase (jm_getWaypointBehavior_0 this))
        (jm_setTargetWithDistance_2 _waypointBehaviorBase _targetGameLayer _anotherTargetDistance))))

    
(unless (fboundp 'jm_createHudPaintable_0) (defgeneric jm_createHudPaintable_0 (this)))
(defmethod jm_createHudPaintable_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHudPaintable_0) (defgeneric jm_getHudPaintable_0 (this)))
(defmethod jm_getHudPaintable_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getMaxLevel_0) (defgeneric jm_getMaxLevel_0 (this)))
(defmethod jm_getMaxLevel_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_maxLevel)))))

    
(unless (fboundp 'jm_setMaxLevel_1) (defgeneric jm_setMaxLevel_1 (this p1)))
(defmethod jm_setMaxLevel_1 ((this RTSLayer) _maxLevel)
  (declare (ignorable this _maxLevel))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_maxLevel) _maxLevel))))

    
(unless (fboundp 'jm_getHealthInterface_0) (defgeneric jm_getHealthInterface_0 (this)))
(defmethod jm_getHealthInterface_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_healthInterface)))))

    
(unless (fboundp 'jm_setHealthInterface_1) (defgeneric jm_setHealthInterface_1 (this p1)))
(defmethod jm_setHealthInterface_1 ((this RTSLayer) _healthInterface)
  (declare (ignorable this _healthInterface))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_healthInterface) _healthInterface))))

    
(unless (fboundp 'jm_getRTSFormInput_0) (defgeneric jm_getRTSFormInput_0 (this)))
(defmethod jm_getRTSFormInput_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_rtsFormInput)))))

    
(unless (fboundp 'jm_isDestroyed_0) (defgeneric jm_isDestroyed_0 (this)))
(defmethod jm_isDestroyed_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_destroyed)))))

    
(unless (fboundp 'jm_setDestroyed_1) (defgeneric jm_setDestroyed_1 (this p1)))
(defmethod jm_setDestroyed_1 ((this RTSLayer) _destroyed)
  (declare (ignorable this _destroyed))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_destroyed) _destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_add_1 (DestroyedLayerProcessor.jm_getInstance_0) this)
            (jm_removeListener_1 (ViewPositionEventHandler.jm_getInstance_0) this))))))

    
(unless (fboundp 'jm_getEndGeographicMapCellPositionList_0) (defgeneric jm_getEndGeographicMapCellPositionList_0 (this)))
(defmethod jm_getEndGeographicMapCellPositionList_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getOccupyingGeographicMapCellPositionList_0 (slot-value this 'f_geographicMapCellPositionAreaBase))))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionArea_0) (defgeneric jm_getGeographicMapCellPositionArea_0 (this)))
(defmethod jm_getGeographicMapCellPositionArea_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_geographicMapCellPositionAreaBase)))))

    
(unless (fboundp 'jm_shouldHandleStartSameAsEnd_0) (defgeneric jm_shouldHandleStartSameAsEnd_0 (this)))
(defmethod jm_shouldHandleStartSameAsEnd_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_handleCost_1) (defgeneric jm_handleCost_1 (this p1)))
(defmethod jm_handleCost_1 ((this RTSLayer) _ownerLayer)
  (declare (ignorable this _ownerLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getWaypointBehavior_0) (defgeneric jm_getWaypointBehavior_0 (this)))
(defmethod jm_getWaypointBehavior_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getParentLayer_0) (defgeneric jm_getParentLayer_0 (this)))
(defmethod jm_getParentLayer_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRTSLayer2LogHelper_0) (defgeneric jm_getRTSLayer2LogHelper_0 (this)))
(defmethod jm_getRTSLayer2LogHelper_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_rtsLayer2LogHelper)))))

    
(unless (fboundp 'jm_getWaypointLogHelper_0) (defgeneric jm_getWaypointLogHelper_0 (this)))
(defmethod jm_getWaypointLogHelper_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypointLogHelperP)))))

    
(unless (fboundp 'jm_getWaypoint2LogHelper_0) (defgeneric jm_getWaypoint2LogHelper_0 (this)))
(defmethod jm_getWaypoint2LogHelper_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypoint2LogHelperP)))))

    
(unless (fboundp 'jm_getWaypointRunnableLogHelper_0) (defgeneric jm_getWaypointRunnableLogHelper_0 (this)))
(defmethod jm_getWaypointRunnableLogHelper_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypointRunnableLogHelperP)))))

    
(unless (fboundp 'jm_shouldAddWaypointFromBuilding_0) (defgeneric jm_shouldAddWaypointFromBuilding_0 (this)))
(defmethod jm_shouldAddWaypointFromBuilding_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getCaptionAnimationHelper_0) (defgeneric jm_getCaptionAnimationHelper_0 (this)))
(defmethod jm_getCaptionAnimationHelper_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isShowMoreCaptionStates_0) (defgeneric jm_isShowMoreCaptionStates_0 (this)))
(defmethod jm_isShowMoreCaptionStates_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_showMoreCaptionStates)))))

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this RTSLayer) _geographicMapCellHistory _geographicMapCellPositionBasicArrayList)
  (declare (ignorable this _geographicMapCellHistory _geographicMapCellPositionBasicArrayList))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(defmethod jm_getCurrentGeographicMapCellPosition_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getTopLeftGeographicMapCellPosition_0) (defgeneric jm_getTopLeftGeographicMapCellPosition_0 (this)))
(defmethod jm_getTopLeftGeographicMapCellPosition_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getMoveOutOfBuildAreaPath_1) (defgeneric jm_getMoveOutOfBuildAreaPath_1 (this p1)))
(defmethod jm_getMoveOutOfBuildAreaPath_1 ((this RTSLayer) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_1) (defgeneric jm_setClosestGeographicMapCellHistory_1 (this p1)))
(defmethod jm_setClosestGeographicMapCellHistory_1 ((this RTSLayer) _pathsList)
  (declare (ignorable this _pathsList))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_teleportTo_1) (defgeneric jm_teleportTo_1 (this p1)))
(defmethod jm_teleportTo_1 ((this RTSLayer) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setLoad_1) (defgeneric jm_setLoad_1 (this p1)))
(defmethod jm_setLoad_1 ((this RTSLayer) _resource)
  (declare (ignorable this _resource))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_trackTo_1) (defgeneric jm_trackTo_1 (this p1)))
(defmethod jm_trackTo_1 ((this RTSLayer) _reason)
  (declare (ignorable this _reason))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_trackToDXY_2) (defgeneric jm_trackToDXY_2 (this p1 p2)))
(defmethod jm_trackToDXY_2 ((this RTSLayer) _dx _dy)
  (declare (ignorable this _dx _dy))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getTrackingEvent_0) (defgeneric jm_getTrackingEvent_0 (this)))
(defmethod jm_getTrackingEvent_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_buildingChase_2) (defgeneric jm_buildingChase_2 (this p1 p2)))
(defmethod jm_buildingChase_2 ((this RTSLayer) _allbinaryLayer _cellPosition)
  (declare (ignorable this _allbinaryLayer _cellPosition))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_allStop_0) (defgeneric jm_allStop_0 (this)))
(defmethod jm_allStop_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(defun RTSLayer.jm_getMinStaticType_0 ()
  (let ()
    (block jreturn
        (return-from jreturn 1))))

    
(defun RTSLayer.jm_getMaxStaticType_0 ()
  (let ()
    (block jreturn
        (return-from jreturn 4))))

    
(defun RTSLayer.jm_isRTSLayer_1 (_layerInterface)
  (declare (ignorable _layerInterface))
  (let ()
    (block jreturn
        (if (and (>= (jm_getType_0 _layerInterface) (RTSLayer.jm_getMinStaticType_0)) (<= (jm_getType_0 _layerInterface) (RTSLayer.jm_getMaxStaticType_0)))
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_implmentsTickableInterface_0) (defgeneric jm_implmentsTickableInterface_0 (this)))
(defmethod jm_implmentsTickableInterface_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_implmentsGameInputInterface_0) (defgeneric jm_implmentsGameInputInterface_0 (this)))
(defmethod jm_implmentsGameInputInterface_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_getRootName_0) (defgeneric jm_getRootName_0 (this)))
(defmethod jm_getRootName_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_rootName)))))

    
(unless (fboundp 'jm_getRotationAnimationInterface_0) (defgeneric jm_getRotationAnimationInterface_0 (this)))
(defmethod jm_getRotationAnimationInterface_0 ((this RTSLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_indexedButShouldBeRotationAnimationInterface)))))

    
(unless (fboundp 'jm_setFrame_1) (defgeneric jm_setFrame_1 (this p1)))
(defmethod jm_setFrame_1 ((this RTSLayer) _index)
  (declare (ignorable this _index))
  (let ()
    (block jreturn
        (jm_setFrame_1 (jm_getRotationAnimationInterface_0 this) _index))))

    
(unless (fboundp 'jm_setRotationAnimationInterface_1) (defgeneric jm_setRotationAnimationInterface_1 (this p1)))
(defmethod jm_setRotationAnimationInterface_1 ((this RTSLayer) _rotationAnimationInterface)
  (declare (ignorable this _rotationAnimationInterface))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_indexedButShouldBeRotationAnimationInterface) _rotationAnimationInterface))))
(JR.inheritStatics "RTSLayer" "MultiPlayerGameLayer")
(JR.inheritStatics "RTSLayer" "TickableInterface")
(JR.inheritStatics "RTSLayer" "GameInputInterface")
(JR.inheritStatics "RTSLayer" "GameKeyEventSourceInterface")
(JR.inheritStatics "RTSLayer" "RTSInterface")
(JR.inheritStatics "RTSLayer" "PathFindingLayerInterface")


(JR.classPackage "RTSLayer" "org.allbinary.game.layer")

