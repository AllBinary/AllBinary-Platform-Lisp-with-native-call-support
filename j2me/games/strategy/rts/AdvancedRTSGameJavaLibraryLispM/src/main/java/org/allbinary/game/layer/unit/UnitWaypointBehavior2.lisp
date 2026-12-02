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

(defclass UnitWaypointBehavior2 (UnitWaypointBehavior)
  ((f_logUtil :initform nil)
   (f_unitWaypointStrings :initform nil)
   (f_basicColorFactory :initform nil)
   (f_layerDistanceUtil :initform nil)
   (f_pathFindingThreadPool :initform nil)
   (f_progressTimeDelayHelper :initform nil)
   (f_wanderPathsList :initform nil)
   (f_waypointPathRunnable :initform nil)
   (f_sensorRange :initform 0)
   (f_closeRange :initform 0)
   (f_nextUnvisitedPathGeographicMapCellPosition :initform nil)
   (f_afterNextUnvisitedPathGeographicMapCellPosition :initform nil)
   (f_waitingOnTargetPath :initform nil)
   (f_waitingOnWaypointPath :initform nil)
   (f_targetWithoutCachedPathLayerInterface :initform nil)
   (f_buildingSteeringVisitor :initform nil)))

(defclass UnitWaypointBehavior2_BuildingSteeringVisitor (SteeringVisitor)
  ((f_positionList :initform nil)))

(defun UnitWaypointBehavior2_BuildingSteeringVisitor.jnew_0 ()
  (let ((this (make-instance 'UnitWaypointBehavior2_BuildingSteeringVisitor)))
    (UnitWaypointBehavior2_BuildingSteeringVisitor.jinit_0 this)
    this))

(defun UnitWaypointBehavior2_BuildingSteeringVisitor.jinit_0 (this)
  (JR.superInit "SteeringVisitor" 0 this)
        (setf (slot-value this 'f_positionList) (BasicArrayListD.jnew_0))
  this)

        
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this UnitWaypointBehavior2_BuildingSteeringVisitor) _anyType)
  (declare (ignorable this _anyType))
  (let (_logUtil _allbinaryLayer _cellPosition _clear _commonStrings)
  (declare (ignorable _logUtil _allbinaryLayer _cellPosition _clear _commonStrings))
    (block jreturn
            (setf _logUtil (LogUtil.jm_getInstance_0))
            (handler-case (progn
                (if (> (jm_size_0 (jm_getList_0 this)) 0)
                    (progn
                    (setf _allbinaryLayer (jm_get_1 (jm_getList_0 this) 0))
                    (setf _cellPosition (jm_get_1 (jm_getPositionList_0 this) 0))
                    (setf _clear (jm_buildingChase_2 this _allbinaryLayer _cellPosition))
                    (if _clear
                        (progn
                        (jm_clear_0 (jm_getList_0 this))
                        (jm_clear_0 (slot-value this 'f_positionList))
                        (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))
                    (return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE))))
                (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (setf _commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 _logUtil (slot-value _commonStrings 'f_EXCEPTION) this "visit" _e)
                (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))))))

        
(unless (fboundp 'jm_getPositionList_0) (defgeneric jm_getPositionList_0 (this)))
(defmethod jm_getPositionList_0 ((this UnitWaypointBehavior2_BuildingSteeringVisitor))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (return-from jreturn (slot-value this 'f_positionList)))))
(JR.inheritStatics "UnitWaypointBehavior2_BuildingSteeringVisitor" "SteeringVisitor")


(defvar UnitWaypointBehavior2.jcell_runningWaypointPathList :jnone)
(defun UnitWaypointBehavior2.jstatic_runningWaypointPathList ()
  (when (eq UnitWaypointBehavior2.jcell_runningWaypointPathList :jnone) (setf UnitWaypointBehavior2.jcell_runningWaypointPathList (BasicArrayListD.jnew_0)))
  UnitWaypointBehavior2.jcell_runningWaypointPathList)
(defun (setf UnitWaypointBehavior2.jstatic_runningWaypointPathList) (value) (setf UnitWaypointBehavior2.jcell_runningWaypointPathList value))

(defvar UnitWaypointBehavior2.jcell_TARGET_DISTANCE :jnone)
(defun UnitWaypointBehavior2.jstatic_TARGET_DISTANCE ()
  (when (eq UnitWaypointBehavior2.jcell_TARGET_DISTANCE :jnone) (setf UnitWaypointBehavior2.jcell_TARGET_DISTANCE "Target Distance"))
  UnitWaypointBehavior2.jcell_TARGET_DISTANCE)
(defun (setf UnitWaypointBehavior2.jstatic_TARGET_DISTANCE) (value) (setf UnitWaypointBehavior2.jcell_TARGET_DISTANCE value))

(defvar UnitWaypointBehavior2.jcell_TARGET_LAYER :jnone)
(defun UnitWaypointBehavior2.jstatic_TARGET_LAYER ()
  (when (eq UnitWaypointBehavior2.jcell_TARGET_LAYER :jnone) (setf UnitWaypointBehavior2.jcell_TARGET_LAYER "Target Layer"))
  UnitWaypointBehavior2.jcell_TARGET_LAYER)
(defun (setf UnitWaypointBehavior2.jstatic_TARGET_LAYER) (value) (setf UnitWaypointBehavior2.jcell_TARGET_LAYER value))

    
(defun UnitWaypointBehavior2.jnew_2 (_ownerAdvancedRTSGameLayer _fakeWaypoint)
  (declare (ignorable _ownerAdvancedRTSGameLayer _fakeWaypoint))
  (let ((this (make-instance 'UnitWaypointBehavior2)))
    (UnitWaypointBehavior2.jinit_2 this _ownerAdvancedRTSGameLayer _fakeWaypoint)
    this))

(defun UnitWaypointBehavior2.jinit_2 (this _ownerAdvancedRTSGameLayer _fakeWaypoint)
  (declare (ignorable this _ownerAdvancedRTSGameLayer _fakeWaypoint))
  (let (_features)
  (declare (ignorable _features))
    (block jreturn
        (progn (JR.superInit "UnitWaypointBehavior" 2 this _ownerAdvancedRTSGameLayer _fakeWaypoint)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_unitWaypointStrings) (UnitWaypointStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_layerDistanceUtil) (LayerDistanceUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pathFindingThreadPool) (PathFindingThreadPool.jm_getInstance_0))
    
    
    
    (setf (slot-value this 'f_sensorRange) 0)
    (setf (slot-value this 'f_closeRange) 0)
    (setf (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_afterNextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (setf (slot-value this 'f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    (setf (slot-value this 'f_buildingSteeringVisitor) (UnitWaypointBehavior2_BuildingSteeringVisitor.jnew_0)) nil)
        (setf (slot-value this 'f_progressTimeDelayHelper) (TimeDelayHelper.jnew_1 5000))
        (setf (slot-value this 'f_wanderPathsList) (BasicArrayListD.jnew_0))
        (setf _features (Features.jm_getInstance_0))
        (setf (slot-value this 'f_waypointPathRunnable) (if (J2MEUtil.jm_isHTML_0) (MultipassWaypointPathRunnable.jnew_0) (WaypointPathRunnable.jnew_0)))))
  this)

    
(unless (fboundp 'jm_initRange_1) (defgeneric jm_initRange_1 (this p1)))
(defmethod jm_initRange_1 ((this UnitWaypointBehavior2) _weaponRange)
  (declare (ignorable this _weaponRange))
  (let ()
    (block jreturn
        (call-next-method this _weaponRange)
        (setf (slot-value this 'f_closeRange) _weaponRange)
        (setf (slot-value this 'f_sensorRange) (JR.i32 (* _weaponRange 4)))
        (jm_initRange_3 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) (slot-value this 'f_closeRange) (slot-value this 'f_sensorRange)))))

    
(unless (fboundp 'jm_getNextUnvisitedPathGeographicMapCellPosition_0) (defgeneric jm_getNextUnvisitedPathGeographicMapCellPosition_0 (this)))
(defmethod jm_getNextUnvisitedPathGeographicMapCellPosition_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_isRunning_0) (defgeneric jm_isRunning_0 (this)))
(defmethod jm_isRunning_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isRunning_0 (slot-value this 'f_waypointPathRunnable))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_processTick_1) (defgeneric jm_processTick_1 (this p1)))
(defmethod jm_processTick_1 ((this UnitWaypointBehavior2) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let ()
    (block jreturn
        (if (jm_isRunning_0 (slot-value this 'f_waypointPathRunnable))
            (progn
            (if (not (eq (slot-value this 'f_waypointPathsListP) (UnitWaypointBehavior2.jstatic_runningWaypointPathList)))
                (progn
                (jm_setRunning_1 (slot-value this 'f_waypointPathRunnable) nil)
                (if (slot-value this 'f_waitingOnTargetPath)
                    (progn
                    (jm_setTargetPath_0 this))
                    (if (slot-value this 'f_waitingOnWaypointPath)
                    (progn
                    (jm_setWaypointPath_1 this (jm_getTargetLayer_0 (slot-value this 'f_waypointPathRunnable))))
                    (progn
                    (JR.throw (JR.newException "Exception" "Should not happen"))))))
                (progn
                (return-from jreturn)))))
        (jm_processTargetList_0 this)
        (if (not (jm_isRunning_0 (slot-value this 'f_waypointPathRunnable)))
            (progn
            (jm_processWaypoint_0 this))
            (progn
            (return-from jreturn)))
        (if (not (jm_isRunning_0 (slot-value this 'f_waypointPathRunnable)))
            (progn
            (jm_processTargeting_0 this))
            (progn
            (return-from jreturn)))
        (if (not (jm_isRunning_0 (slot-value this 'f_waypointPathRunnable)))
            (progn
            (jm_teleportIfNoProgress_0 this))
            (progn
            (return-from jreturn))))))

    
(unless (fboundp 'jm_onEnemyMovement_1) (defgeneric jm_onEnemyMovement_1 (this p1)))
(defmethod jm_onEnemyMovement_1 ((this UnitWaypointBehavior2) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let (_anotherTargetDistance)
  (declare (ignorable _anotherTargetDistance))
    (block jreturn
        (setf _anotherTargetDistance (jm_getDistance_2 (slot-value this 'f_layerDistanceUtil) (slot-value this 'f_associatedAdvancedRTSGameLayer) _layerInterface))
        (if (eq _layerInterface (slot-value this 'f_currentTargetLayerInterfaceP))
            (progn
            (jm_setCurrentTargetDistance_1 this _anotherTargetDistance))
            (progn
            (jm_processPossibleTarget_2 this _layerInterface _anotherTargetDistance))))))

    
(unless (fboundp 'jm_processPossibleTarget_2) (defgeneric jm_processPossibleTarget_2 (this p1 p2)))
(defmethod jm_processPossibleTarget_2 ((this UnitWaypointBehavior2) _layerInterface _anotherTargetDistance)
  (declare (ignorable this _layerInterface _anotherTargetDistance))
  (let (_isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed)
  (declare (ignorable _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
    (block jreturn
        (setf _isShorterThanCurrentTargetDistance (> (jm_getCurrentTargetDistance_0 this) _anotherTargetDistance))
        (setf _isCurrentTargetDestroyed (and (not (eq (slot-value this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (jm_isDestroyed_0 (slot-value this 'f_currentTargetLayerInterfaceP))))
        (jm_processPossibleTarget_6 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed)
        (if (and (and (jm_isWaypointListEmptyOrOnlyTargets_0 this) (jm_isInSensorRange_2 this _layerInterface _anotherTargetDistance)) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (progn
            (jm_processSetTarget_4 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance)
            (jm_setTarget_2 this _layerInterface _anotherTargetDistance))
            (if (and (jm_isCloseRange_2 this _layerInterface _anotherTargetDistance) (or _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
            (progn
            (jm_processPossibleTargetCloser_4 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance)
            (jm_setTarget_2 this _layerInterface _anotherTargetDistance)))))))

    
(unless (fboundp 'jm_teleportIfNoProgress_0) (defgeneric jm_teleportIfNoProgress_0 (this)))
(defmethod jm_teleportIfNoProgress_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let (_geographicMapCellPosition)
  (declare (ignorable _geographicMapCellPosition))
    (block jreturn
        (if (or (jm_isTrackingWaypoint_0 this) (jm_isDestroyed_0 (jm_getParentLayer_0 (slot-value this 'f_associatedAdvancedRTSGameLayer))))
            (progn
            (if (and (jm_isTimeTNT_0 (slot-value this 'f_progressTimeDelayHelper)) (not (eq (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
                (progn
                (jm_teleportTo_1 (slot-value this 'f_associatedAdvancedRTSGameLayer) (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition))))
            (if (jm_isTimeTNT_0 (jm_getCompleteTimeDelayHelper_0 this))
                (progn
                (setf _geographicMapCellPosition (jm_get_1 (jm_getTracked_0 (slot-value this 'f_currentGeographicMapCellHistoryP)) (JR.i32 (- (jm_getSize_0 (slot-value this 'f_currentGeographicMapCellHistoryP)) 1))))
                (jm_teleportTo_1 (slot-value this 'f_associatedAdvancedRTSGameLayer) _geographicMapCellPosition))))))))

    
(unless (fboundp 'jm_setTarget_2) (defgeneric jm_setTarget_2 (this p1 p2)))
(defmethod jm_setTarget_2 ((this UnitWaypointBehavior2) _layerInterface _anotherTargetDistance)
  (declare (ignorable this _layerInterface _anotherTargetDistance))
  (let (_geographicMapCellPosition _pathFindingLayerInterface _waypoint _list)
  (declare (ignorable _geographicMapCellPosition _pathFindingLayerInterface _waypoint _list))
    (block jreturn
        (jm_setTarget_4 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) this _layerInterface _anotherTargetDistance)
        (jm_update_2 (jm_getCaptionAnimationHelper_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_TARGET) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN))
        (jm_setLoad_1 (slot-value this 'f_associatedAdvancedRTSGameLayer) 0)
        (jm_setCurrentTargetDistance_1 this _anotherTargetDistance)
        (jm_setCurrentTargetLayerInterface_1 this _layerInterface)
        (jm_setTrackingWaypoint_1 this nil)
        (jm_clear_0 (slot-value this 'f_targetList))
        (if (and (not (jm_isCloseRange_2 this _layerInterface _anotherTargetDistance)) (jm_canInsertWaypoint_2 this 0 (slot-value this 'f_currentTargetLayerInterfaceP)))
            (progn
            (setf _geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)))
            (setf _pathFindingLayerInterface (slot-value this 'f_currentTargetLayerInterfaceP))
            (setf _waypoint (jm_getWaypoint_0 (jm_getWaypointBehavior_0 _pathFindingLayerInterface)))
            (setf _list (jm_getPathsListFromCacheOnly_1 _waypoint _geographicMapCellPosition))
            (jm_setWaypointPathsList_1 this _list)
            (if (null (slot-value this 'f_waypointPathsListP))
                (progn
                (setf (slot-value this 'f_targetWithoutCachedPathLayerInterface) (slot-value this 'f_currentTargetLayerInterfaceP)))
                (if (/= (jm_size_0 (slot-value this 'f_waypointPathsListP)) 0)
                (progn
                (jm_setTargetPath_0 this)))))))))

    
(unless (fboundp 'jm_setTargetPath_0) (defgeneric jm_setTargetPath_0 (this)))
(defmethod jm_setTargetPath_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (not (eq (slot-value this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (if (jm_isDestroyed_0 (slot-value this 'f_currentTargetLayerInterfaceP))
                (progn
                (jm_setTargetPath_1 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer))
                (jm_update_2 (jm_getCaptionAnimationHelper_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_KILL) (slot-value (slot-value this 'f_basicColorFactory) 'f_ORANGE))
                (jm_clearTarget_0 this)
                (return-from jreturn)))
            (if (eq (slot-value this 'f_currentTargetLayerInterfaceP) (jm_getTargetLayer_0 (slot-value this 'f_waypointPathRunnable)))
                (progn
                (jm_setTargetPathIgnoreNewPath_2 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) this)
                (jm_insertWaypoint_2 this 0 (slot-value this 'f_currentTargetLayerInterfaceP))
                (jm_setRandomGeographicMapCellHistory_1 this (slot-value this 'f_waypointPathsListP)))))))))

    
(unless (fboundp 'jm_setGeographicMapCellHistoryPath_1) (defgeneric jm_setGeographicMapCellHistoryPath_1 (this p1)))
(defmethod jm_setGeographicMapCellHistoryPath_1 ((this UnitWaypointBehavior2) _geographicMapCellPositionBasicArrayList)
  (declare (ignorable this _geographicMapCellPositionBasicArrayList))
  (let ()
    (block jreturn
        (jm_setCurrentPathGeographicMapCellPosition_1 this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (setf (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (call-next-method this _geographicMapCellPositionBasicArrayList))))

    
(unless (fboundp 'jm_processWaypoint_0) (defgeneric jm_processWaypoint_0 (this)))
(defmethod jm_processWaypoint_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let (_size _targetLayer _geographicMapCellPosition _list _oldWaypointLayer)
  (declare (ignorable _size _targetLayer _geographicMapCellPosition _list _oldWaypointLayer))
    (block jreturn
        (setf _size (jm_size_0 (slot-value this 'f_targetList)))
        (if (> _size 0)
            (progn
            (setf _targetLayer (jm_get_1 (slot-value this 'f_targetList) 0))
            (jm_processWaypoint_4 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) this _targetLayer _size)
            (if (jm_isDestroyed_0 _targetLayer)
                (progn
                (jm_update_2 (jm_getCaptionAnimationHelper_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_WAYPOINT_DESTROYED_SHORT) (slot-value (slot-value this 'f_basicColorFactory) 'f_YELLOW))
                (jm_removeWaypoint_2 this _targetLayer (slot-value (slot-value this 'f_unitWaypointStrings) 'f_WAYPOINT_DESTROYED)))
                (progn
                (setf _geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)))
                (if (jm_isTrackingWaypoint_0 this)
                    (progn
                    (jm_processWaypointTracked_2 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) this)
                    (if (jm_visitIfAtMidPoint_1 this _geographicMapCellPosition)
                        (progn
                        (jm_processWaypointTrackedVisit_2 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) _geographicMapCellPosition)))
                    (if (and (jm_isAllVisited2_0 (slot-value this 'f_currentGeographicMapCellHistoryP)) (not (eq (slot-value this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))))
                        (progn
                        (setf _oldWaypointLayer (slot-value this 'f_currentTargetLayerInterfaceP))
                        (jm_visit_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 _oldWaypointLayer)) (slot-value this 'f_associatedAdvancedRTSGameLayer))
                        (jm_update_2 (jm_getCaptionAnimationHelper_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_ALL_VISITED_SHORT) (slot-value (slot-value this 'f_basicColorFactory) 'f_GREEN))
                        (jm_removeWaypoint_2 this (slot-value this 'f_currentTargetLayerInterfaceP) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_ALL_VISITED)))))
                    (if (or (null (slot-value this 'f_currentTargetLayerInterfaceP)) (slot-value this 'f_waypointOverridesAttacking))
                    (progn
                    (setf _list (jm_getPathsListFromCacheOnly_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 _targetLayer)) _geographicMapCellPosition))
                    (jm_setWaypointPathsList_1 this _list)
                    (if (null (slot-value this 'f_waypointPathsListP))
                        (progn
                        (setf (slot-value this 'f_waitingOnWaypointPath) t)
                        (jm_update_2 (jm_getCaptionAnimationHelper_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_THINKING) (slot-value (slot-value this 'f_basicColorFactory) 'f_GREEN))
                        (jm_runWaypointPathTask_1 this _targetLayer)
                        (return-from jreturn)))
                    (jm_setWaypointPath_1 this _targetLayer)))))))))))

    
(unless (fboundp 'jm_wander_0) (defgeneric jm_wander_0 (this)))
(defmethod jm_wander_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isAllVisited2_0 (slot-value this 'f_currentGeographicMapCellHistoryP))
            (progn
            (jm_wander_1 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer))
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_WANDERING) (slot-value (slot-value this 'f_basicColorFactory) 'f_RED))
            (jm_clear_0 (slot-value this 'f_wanderPathsList))
            (jm_add_1 (slot-value this 'f_wanderPathsList) (jm_getSurroundingGeographicMapCellPositionList_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)))
            (jm_setRandomGeographicMapCellHistory_1 this (slot-value this 'f_wanderPathsList))))
        (jm_visitIfAtMidPoint_1 this (jm_getCurrentPathGeographicMapCellPosition_0 this))
        (jm_updateCurrentPathGeographicMapCellPosition_0 this)
        (jm_trackTo_1 (slot-value this 'f_associatedAdvancedRTSGameLayer) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_NEXT_PATH_NODE)))))

    
(unless (fboundp 'jm_visitIfAtMidPoint_1) (defgeneric jm_visitIfAtMidPoint_1 (this p1)))
(defmethod jm_visitIfAtMidPoint_1 ((this UnitWaypointBehavior2) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_unitLayer _point _afterNextPoint _beyondMidPoint)
  (declare (ignorable _unitLayer _point _afterNextPoint _beyondMidPoint))
    (block jreturn
        (setf _unitLayer (slot-value this 'f_associatedAdvancedRTSGameLayer))
        (if (and (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (eq (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition) _geographicMapCellPosition))
            (progn
            (setf _point (jm_getMidPoint_0 _geographicMapCellPosition))
            (setf _afterNextPoint (jm_getMidPoint_0 (slot-value this 'f_afterNextUnvisitedPathGeographicMapCellPosition)))
            (setf _beyondMidPoint t)
            (if (eq (jm_getColumn_0 _geographicMapCellPosition) (jm_getColumn_0 (slot-value this 'f_afterNextUnvisitedPathGeographicMapCellPosition)))
                (progn
                nil)
                (if (< (jm_getX_0 _point) (jm_getX_0 _afterNextPoint))
                (progn
                (if (< (JR.i32 (+ (jm_getXP_0 _unitLayer) (jm_getHalfWidth_0 _unitLayer))) (jm_getX_0 _point))
                    (progn
                    (setf _beyondMidPoint nil))))
                (progn
                (if (> (JR.i32 (+ (jm_getXP_0 _unitLayer) (jm_getHalfWidth_0 _unitLayer))) (jm_getX_0 _point))
                    (progn
                    (setf _beyondMidPoint nil))))))
            (if (eq (jm_getRow_0 _geographicMapCellPosition) (jm_getRow_0 (slot-value this 'f_afterNextUnvisitedPathGeographicMapCellPosition)))
                (progn
                nil)
                (if (< (jm_getY_0 _point) (jm_getY_0 _afterNextPoint))
                (progn
                (if (< (JR.i32 (+ (jm_getYP_0 _unitLayer) (jm_getHalfHeight_0 _unitLayer))) (jm_getY_0 _point))
                    (progn
                    (setf _beyondMidPoint nil))))
                (progn
                (if (> (JR.i32 (+ (jm_getYP_0 _unitLayer) (jm_getHalfHeight_0 _unitLayer))) (jm_getY_0 _point))
                    (progn
                    (setf _beyondMidPoint nil))))))
            (if _beyondMidPoint
                (progn
                (return-from jreturn (jm_visit_1 (slot-value this 'f_currentGeographicMapCellHistoryP) _geographicMapCellPosition))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_processTargetList_0) (defgeneric jm_processTargetList_0 (this)))
(defmethod jm_processTargetList_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let (_layerInterface _index)
  (declare (ignorable _layerInterface _index))
    (block jreturn
        (setf (slot-value this 'f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
        (progn
            (setf _index (JR.i32 (- (jm_size_0 (jm_getPossibleTargetList_0 this)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _layerInterface (jm_get_1 (jm_getPossibleTargetList_0 this) _index))
            (if (jm_isDestroyed_0 _layerInterface)
                (progn
                (jm_remove_1 (jm_getPossibleTargetList_0 this) _layerInterface))
                (progn
                (jm_onEnemyMovement_1 this _layerInterface))))
                (setf _index (JR.i32 (- _index 1))))))
        (if (not (eq (slot-value this 'f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (setf (slot-value this 'f_waitingOnTargetPath) t)
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_THINKING_ABOUT_TARGET) (slot-value (slot-value this 'f_basicColorFactory) 'f_GREEN))
            (jm_runWaypointPathTask_1 this (slot-value this 'f_currentTargetLayerInterfaceP))))
        (jm_clear_0 (jm_getPossibleTargetList_0 this)))))

    
(unless (fboundp 'jm_processTargeting_0) (defgeneric jm_processTargeting_0 (this)))
(defmethod jm_processTargeting_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let (_dx _dy _point)
  (declare (ignorable _dx _dy _point))
    (block jreturn
        (if (and (not (eq (slot-value this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (or (jm_isInSensorRange_2 this (slot-value this 'f_currentTargetLayerInterfaceP) (jm_getCurrentTargetDistance_0 this)) (jm_isTrackingWaypoint_0 this)))
            (progn
            (if (jm_isDestroyed_0 (slot-value this 'f_currentTargetLayerInterfaceP))
                (progn
                (jm_targetDestroyed_1 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer))
                (jm_update_2 (jm_getCaptionAnimationHelper_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_KILL) (slot-value (slot-value this 'f_basicColorFactory) 'f_ORANGE))
                (jm_clearTarget_0 this)
                (return-from jreturn)))
            (setf _dx 0)
            (setf _dy 0)
            (if (jm_isTrackingWaypoint_0 this)
                (progn
                (jm_updateCurrentPathGeographicMapCellPosition_0 this)
                (setf _point (jm_getMidPoint_0 (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition)))
                (setf _dx (JR.i32 (- (JR.i32 (+ (jm_getXP_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (jm_getHalfWidth_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)))) (jm_getX_0 _point))))
                (setf _dy (JR.i32 (- (JR.i32 (+ (jm_getYP_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (jm_getHalfHeight_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)))) (jm_getY_0 _point))))
                (jm_processTargeting_3 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) _dx _dy))
                (progn
                (jm_processTargetingNonWayPoint_3 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) _dx _dy)
                (setf _dx (JR.i32 (- (JR.i32 (+ (jm_getXP_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (jm_getHalfWidth_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)))) (JR.i32 (+ (jm_getXP_0 (slot-value this 'f_currentTargetLayerInterfaceP)) (jm_getHalfWidth_0 (slot-value this 'f_currentTargetLayerInterfaceP)))))))
                (setf _dy (JR.i32 (- (JR.i32 (+ (jm_getYP_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (jm_getHalfHeight_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)))) (JR.i32 (+ (jm_getYP_0 (slot-value this 'f_currentTargetLayerInterfaceP)) (jm_getHalfHeight_0 (slot-value this 'f_currentTargetLayerInterfaceP)))))))))
            (jm_trackToDXY_2 (slot-value this 'f_associatedAdvancedRTSGameLayer) _dx _dy))
            (progn
            (if (jm_isDestroyed_0 (jm_getParentLayer_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)))
                (progn
                (jm_wander_0 this))
                (progn
                (if (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_showMoreCaptionStates)
                    (progn
                    (jm_update_2 (jm_getCaptionAnimationHelper_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_STOP) (slot-value (slot-value this 'f_basicColorFactory) 'f_YELLOW))))
                (jm_allStop_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)))))))))

    
(unless (fboundp 'jm_updateCurrentPathGeographicMapCellPosition_0) (defgeneric jm_updateCurrentPathGeographicMapCellPosition_0 (this)))
(defmethod jm_updateCurrentPathGeographicMapCellPosition_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setLastPathGeographicMapCellPosition_1 this (jm_getCurrentPathGeographicMapCellPosition_0 this))
        (jm_setCurrentPathGeographicMapCellPosition_1 this (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition))
        (setf (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition) (jm_getFirstUnvisited_0 (slot-value this 'f_currentGeographicMapCellHistoryP)))
        (setf (slot-value this 'f_afterNextUnvisitedPathGeographicMapCellPosition) (jm_getAfterIfNotLast_1 (slot-value this 'f_currentGeographicMapCellHistoryP) (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition)))
        (if (not (eq (jm_getCurrentPathGeographicMapCellPosition_0 this) (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition)))
            (progn
            (jm_setStartTimeTNT_0 (slot-value this 'f_progressTimeDelayHelper)))))))

    
(unless (fboundp 'jm_setWaypointPath_1) (defgeneric jm_setWaypointPath_1 (this p1)))
(defmethod jm_setWaypointPath_1 ((this UnitWaypointBehavior2) _waypointLayer)
  (declare (ignorable this _waypointLayer))
  (let (_MAX)
  (declare (ignorable _MAX))
    (block jreturn
        (if (/= (jm_size_0 (slot-value this 'f_waypointPathsListP)) 0)
            (progn
            (jm_setCurrentTargetLayerInterface_1 this _waypointLayer)
            (setf _MAX (Integer.jstatic_MAX_VALUE))
            (jm_setCurrentTargetDistance_1 this _MAX)
            (jm_setRandomGeographicMapCellHistory_1 this (slot-value this 'f_waypointPathsListP)))
            (progn
            (jm_visit_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 _waypointLayer)) (slot-value this 'f_associatedAdvancedRTSGameLayer))
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (slot-value this 'f_associatedAdvancedRTSGameLayer)) (slot-value (slot-value this 'f_unitWaypointStrings) 'f_ALREADY_THERE_SHORT) (slot-value (slot-value this 'f_basicColorFactory) 'f_YELLOW))
            (jm_removeWaypoint_2 this _waypointLayer (slot-value (slot-value this 'f_unitWaypointStrings) 'f_ALREADY_THERE)))))))

    
(unless (fboundp 'jm_runWaypointPathTask_1) (defgeneric jm_runWaypointPathTask_1 (this p1)))
(defmethod jm_runWaypointPathTask_1 ((this UnitWaypointBehavior2) _waypointLayer)
  (declare (ignorable this _waypointLayer))
  (let ()
    (block jreturn
        (jm_setWaypointPathsList_1 this (UnitWaypointBehavior2.jstatic_runningWaypointPathList))
        (if (jm_isRunning_0 (slot-value this 'f_waypointPathRunnable))
            (progn
            (JR.throw (JR.newException "Exception" "Should never be running here"))))
        (jm_setRunning_1 (slot-value this 'f_waypointPathRunnable) t)
        (jm_setUnitLayer_1 (slot-value this 'f_waypointPathRunnable) (slot-value this 'f_associatedAdvancedRTSGameLayer))
        (jm_setTargetLayer_1 (slot-value this 'f_waypointPathRunnable) _waypointLayer)
        (jm_runTask_1 (slot-value this 'f_pathFindingThreadPool) (slot-value this 'f_waypointPathRunnable)))))

    
(unless (fboundp 'jm_removeWaypoint_2) (defgeneric jm_removeWaypoint_2 (this p1 p2)))
(defmethod jm_removeWaypoint_2 ((this UnitWaypointBehavior2) _waypointLayer _reason)
  (declare (ignorable this _waypointLayer _reason))
  (let ()
    (block jreturn
        (jm_removeWaypoint_4 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) this _waypointLayer _reason)
        (jm_remove_1 (slot-value this 'f_targetList) _waypointLayer)
        (jm_removeWaypointList_3 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) this (slot-value this 'f_targetList))
        (if (eq (slot-value this 'f_currentTargetLayerInterfaceP) _waypointLayer)
            (progn
            (jm_removeWaypointClear_1 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer))
            (jm_clearTarget_0 this))))))

    
(unless (fboundp 'jm_clearTarget_0) (defgeneric jm_clearTarget_0 (this)))
(defmethod jm_clearTarget_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let (_MAX)
  (declare (ignorable _MAX))
    (block jreturn
        (jm_clearTarget_1 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer))
        (jm_setCurrentTargetLayerInterface_1 this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
        (jm_setTrackingWaypoint_1 this nil)
        (setf _MAX (Integer.jstatic_MAX_VALUE))
        (jm_setCurrentTargetDistance_1 this _MAX)
        (jm_fireEvent_1 (TrackingEventHandler.jm_getInstance_0) (jm_getTrackingEvent_0 (slot-value this 'f_associatedAdvancedRTSGameLayer))))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let (_list _layerInterface _index)
  (declare (ignorable _list _layerInterface _index))
    (block jreturn
        (setf _list (slot-value this 'f_targetList))
        (if (= (jm_size_0 _list) 0)
            (progn
            (return-from jreturn t)))
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _layerInterface (jm_get_1 _list _index))
            (if (jm_isWaypointListEmptyOrOnlyTargets_0 _layerInterface)
                (progn
                (return-from jreturn nil))))
                (setf _index (JR.i32 (- _index 1))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_isCloseRange_2) (defgeneric jm_isCloseRange_2 (this p1 p2)))
(defmethod jm_isCloseRange_2 ((this UnitWaypointBehavior2) _layerInterface _targetDistance)
  (declare (ignorable this _layerInterface _targetDistance))
  (let ()
    (block jreturn
        (return-from jreturn (< _targetDistance (JR.i32 (+ (slot-value this 'f_closeRange) (jm_getHalfHeight_0 _layerInterface))))))))

    
(unless (fboundp 'jm_isInSensorRange_2) (defgeneric jm_isInSensorRange_2 (this p1 p2)))
(defmethod jm_isInSensorRange_2 ((this UnitWaypointBehavior2) _layerInterface _targetDistance)
  (declare (ignorable this _layerInterface _targetDistance))
  (let ()
    (block jreturn
        (return-from jreturn (< _targetDistance (JR.i32 (+ (slot-value this 'f_sensorRange) (jm_getHalfHeight_0 _layerInterface))))))))

    
(unless (fboundp 'jm_getCurrentTargetingStateString_0) (defgeneric jm_getCurrentTargetingStateString_0 (this)))
(defmethod jm_getCurrentTargetingStateString_0 ((this UnitWaypointBehavior2))
  (declare (ignorable this))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (if (not (eq (slot-value this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (jm_append_1 _stringBuffer (UnitWaypointBehavior2.jstatic_TARGET_LAYER))
            (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
            (jm_append_1 _stringBuffer (jm_getName_0 (slot-value this 'f_currentTargetLayerInterfaceP)))
            (jm_append_1 _stringBuffer " with ")
            (jm_append_1 _stringBuffer (UnitWaypointBehavior2.jstatic_TARGET_DISTANCE))
            (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
            (jm_appendint_1 _stringBuffer (jm_getCurrentTargetDistance_0 this))))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))

    
(unless (fboundp 'jm_addWaypointFromUser_1) (defgeneric jm_addWaypointFromUser_1 (this p1)))
(defmethod jm_addWaypointFromUser_1 ((this UnitWaypointBehavior2) _advancedRTSGameLayer)
  (declare (ignorable this _advancedRTSGameLayer))
  (let ()
    (block jreturn
        (if (jm_isDestroyed_0 _advancedRTSGameLayer)
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str _advancedRTSGameLayer))))))
        (jm_addWaypointFromUser_2 (slot-value (slot-value this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (slot-value this 'f_associatedAdvancedRTSGameLayer) _advancedRTSGameLayer)
        (jm_clear_0 (slot-value this 'f_targetList))
        (jm_add_1 (slot-value this 'f_targetList) _advancedRTSGameLayer)
        (jm_clearTarget_0 this))))

    
(unless (fboundp 'jm_addBuildingChase_2) (defgeneric jm_addBuildingChase_2 (this p1 p2)))
(defmethod jm_addBuildingChase_2 ((this UnitWaypointBehavior2) _allbinaryLayer _cellPosition)
  (declare (ignorable this _allbinaryLayer _cellPosition))
  (let ()
    (block jreturn
        (if (not (jm_contains_1 (jm_getList_0 (slot-value this 'f_buildingSteeringVisitor)) _allbinaryLayer))
            (progn
            (jm_add_1 (jm_getList_0 (slot-value this 'f_buildingSteeringVisitor)) _allbinaryLayer)
            (jm_add_1 (jm_getPositionList_0 (slot-value this 'f_buildingSteeringVisitor)) _cellPosition)))
        (if (not (jm_contains_1 (jm_getSteeringVisitorList_0 this) (slot-value this 'f_buildingSteeringVisitor)))
            (progn
            (jm_add_1 (jm_getSteeringVisitorList_0 this) (slot-value this 'f_buildingSteeringVisitor)))))))

    
(unless (fboundp 'jm_buildingChase_2) (defgeneric jm_buildingChase_2 (this p1 p2)))
(defmethod jm_buildingChase_2 ((this UnitWaypointBehavior2) _allbinaryLayer _cellPosition)
  (declare (ignorable this _allbinaryLayer _cellPosition))
  (let ()
    (block jreturn
        (return-from jreturn (jm_buildingChase_2 (slot-value this 'f_associatedAdvancedRTSGameLayer) _allbinaryLayer _cellPosition)))))
(JR.inheritStatics "UnitWaypointBehavior2" "UnitWaypointBehavior")


(JR.classPackage "UnitWaypointBehavior2" "org.allbinary.game.layer.unit")

