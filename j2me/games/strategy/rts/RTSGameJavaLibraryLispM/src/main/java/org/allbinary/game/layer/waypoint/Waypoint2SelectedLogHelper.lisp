;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass Waypoint2SelectedLogHelper (Waypoint2LogHelper)
  ((f_logUtil :initform nil)
   (f_commonSeps :initform nil)
   (f_positionStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_ENEMY_POSSIBLE_TARGET :initform nil)
   (f_CLOSE_RANGE :initform nil)
   (f_SENSOR_RANGE :initform nil)
   (f_ONLY_TARGETS :initform nil)
   (f_SHORTER_THAN_CURRENT_TARGET_DISTANCE :initform nil)
   (f_CURRENT_TARGET_DESTROYED :initform nil)
   (f_CURRENT_TARGET_NOT_AVAILABLE :initform nil)
   (f_PROCESS_POSSIBLE_TARGET :initform nil)))

(defvar Waypoint2SelectedLogHelper.jcell_instanceC :jnone)
(defun Waypoint2SelectedLogHelper.jstatic_instanceC ()
  (when (eq Waypoint2SelectedLogHelper.jcell_instanceC :jnone) (setf Waypoint2SelectedLogHelper.jcell_instanceC (Waypoint2SelectedLogHelper.jnew_0)))
  Waypoint2SelectedLogHelper.jcell_instanceC)
(defun (setf Waypoint2SelectedLogHelper.jstatic_instanceC) (value) (setf Waypoint2SelectedLogHelper.jcell_instanceC value))

(defun Waypoint2SelectedLogHelper.jnew_0 ()
  (let ((this (make-instance 'Waypoint2SelectedLogHelper)))
    (Waypoint2SelectedLogHelper.jinit_0 this)
    this))

(defun Waypoint2SelectedLogHelper.jinit_0 (this)
  (JR.superInit "Waypoint2LogHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_positionStrings) (PositionStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_ENEMY_POSSIBLE_TARGET) " Enemy Possible Target: ")
    (setf (slot-value this 'f_CLOSE_RANGE) "closeRange: ")
    (setf (slot-value this 'f_SENSOR_RANGE) " sensorRange: ")
    (setf (slot-value this 'f_ONLY_TARGETS) " Only Targets: ")
    (setf (slot-value this 'f_SHORTER_THAN_CURRENT_TARGET_DISTANCE) " isShorterThanCurrentTargetDistance: ")
    (setf (slot-value this 'f_CURRENT_TARGET_DESTROYED) " isCurrentTargetDestroyed: ")
    (setf (slot-value this 'f_CURRENT_TARGET_NOT_AVAILABLE) " isCurrentTargetNotAvailable: ")
    (setf (slot-value this 'f_PROCESS_POSSIBLE_TARGET) "selected: processPossibleTarget1")
  this)

    
(defun Waypoint2SelectedLogHelper.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (Waypoint2SelectedLogHelper.jstatic_instanceC)))))

    
(unless (fboundp 'jm_initRange_3) (defgeneric jm_initRange_3 (this p1 p2 p3)))
(defmethod jm_initRange_3 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _closeRange _sensorRange)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _closeRange _sensorRange))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value this 'f_CLOSE_RANGE))
        (jm_appendint_1 _stringBuffer _closeRange)
        (jm_append_1 _stringBuffer (slot-value this 'f_SENSOR_RANGE))
        (jm_appendint_1 _stringBuffer _sensorRange)
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: initRange"))))

    
(unless (fboundp 'jm_processPossibleTarget_6) (defgeneric jm_processPossibleTarget_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_processPossibleTarget_6 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (if (and (jm_isWaypointListEmptyOrOnlyTargets_0 _waypointBehaviorBase) (jm_isInSensorRange_2 _waypointBehaviorBase _layerInterface _anotherTargetDistance))
            (progn
            (setf _stringBuffer (StringMaker.jnew_0))
            (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
            (jm_append_1 _stringBuffer (slot-value this 'f_ONLY_TARGETS))
            (jm_appendboolean_1 _stringBuffer (jm_isWaypointListEmptyOrOnlyTargets_0 _waypointBehaviorBase))
            (jm_append_1 _stringBuffer (slot-value this 'f_SHORTER_THAN_CURRENT_TARGET_DISTANCE))
            (jm_appendboolean_1 _stringBuffer _isShorterThanCurrentTargetDistance)
            (jm_append_1 _stringBuffer (slot-value this 'f_CURRENT_TARGET_DESTROYED))
            (jm_appendboolean_1 _stringBuffer _isCurrentTargetDestroyed)
            (jm_append_1 _stringBuffer (slot-value this 'f_CURRENT_TARGET_NOT_AVAILABLE))
            (jm_appendboolean_1 _stringBuffer (null (jm_getCurrentTargetLayerInterface_0 _waypointBehaviorBase)))
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this (slot-value this 'f_PROCESS_POSSIBLE_TARGET)))))))

    
(unless (fboundp 'jm_processSetTarget_4) (defgeneric jm_processSetTarget_4 (this p1 p2 p3 p4)))
(defmethod jm_processSetTarget_4 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (jm_getCurrentTargetingStateString_0 _waypointBehaviorBase))
        (jm_append_1 _stringBuffer (slot-value this 'f_ENEMY_POSSIBLE_TARGET))
        (jm_append_1 _stringBuffer (jm_getName_0 _layerInterface))
        (jm_append_1 _stringBuffer " anotherTargetDistance: ")
        (jm_appendint_1 _stringBuffer _anotherTargetDistance)
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: processPossibleTarget2"))))

    
(unless (fboundp 'jm_processPossibleTargetCloser_4) (defgeneric jm_processPossibleTargetCloser_4 (this p1 p2 p3 p4)))
(defmethod jm_processPossibleTargetCloser_4 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (jm_getCurrentTargetingStateString_0 _waypointBehaviorBase))
        (jm_append_1 _stringBuffer (slot-value this 'f_ENEMY_POSSIBLE_TARGET))
        (jm_append_1 _stringBuffer (jm_getName_0 _layerInterface))
        (jm_append_1 _stringBuffer " anotherTargetDistance: ")
        (jm_appendint_1 _stringBuffer _anotherTargetDistance)
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: processPossibleTarget3"))))

    
(unless (fboundp 'jm_setTarget_4) (defgeneric jm_setTarget_4 (this p1 p2 p3 p4)))
(defmethod jm_setTarget_4 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _waypointBehaviorBase _layerInterface _anotherTargetDistance))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (jm_getName_0 _waypointBehaviorBase))
        (jm_append_1 _stringBuffer " targeting: ")
        (jm_append_1 _stringBuffer (jm_getName_0 _layerInterface))
        (jm_append_1 _stringBuffer " at: ")
        (jm_appendint_1 _stringBuffer _anotherTargetDistance)
        (jm_append_1 _stringBuffer " instead of: ")
        (jm_append_1 _stringBuffer (jm_getCurrentTargetingStateString_0 _waypointBehaviorBase))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: setTarget"))))

    
(unless (fboundp 'jm_setTargetPath_1) (defgeneric jm_setTargetPath_1 (this p1)))
(defmethod jm_setTargetPath_1 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) "Target Destroyed" this "selected: setTargetPath"))))

    
(unless (fboundp 'jm_setTargetPathIgnoreNewPath_2) (defgeneric jm_setTargetPathIgnoreNewPath_2 (this p1 p2)))
(defmethod jm_setTargetPathIgnoreNewPath_2 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _waypointBehaviorBase)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _waypointBehaviorBase))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer " Set Path To Target: ")
        (jm_append_1 _stringBuffer (jm_getName_0 (jm_getCurrentTargetLayerInterface_0 _waypointBehaviorBase)))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) (jm_getCurrentTargetLayerInterface_0 _waypointBehaviorBase)))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: setTargetPath"))))

    
(unless (fboundp 'jm_processWaypoint_4) (defgeneric jm_processWaypoint_4 (this p1 p2 p3 p4)))
(defmethod jm_processWaypoint_4 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _waypointBehaviorBase _targetLayer _size)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _waypointBehaviorBase _targetLayer _size))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer " Size: ")
        (jm_appendint_1 _stringBuffer _size)
        (jm_append_1 _stringBuffer " Waypoint: ")
        (jm_append_1 _stringBuffer (jm_getName_0 _targetLayer))
        (jm_append_1 _stringBuffer " Target: ")
        (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) (jm_getCurrentTargetLayerInterface_0 _waypointBehaviorBase)))
        (jm_append_1 _stringBuffer " isTrackingWaypoint: ")
        (jm_appendboolean_1 _stringBuffer (jm_isTrackingWaypoint_0 _waypointBehaviorBase))
        (jm_append_1 _stringBuffer " WaypointOverridesAttacking: ")
        (jm_appendboolean_1 _stringBuffer (jm_isWaypointOverridesAttacking_0 _waypointBehaviorBase))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: processWaypoint"))))

    
(unless (fboundp 'jm_processWaypointTracked_2) (defgeneric jm_processWaypointTracked_2 (this p1 p2)))
(defmethod jm_processWaypointTracked_2 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _waypointBehaviorBase)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _waypointBehaviorBase))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer " currentPathGeographicMapCellPosition: ")
        (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) (jm_getCurrentPathGeographicMapCellPosition_0 _waypointBehaviorBase)))
        (jm_append_1 _stringBuffer " nextUnvisitedPathGeographicMapCellPosition: ")
        (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) (jm_getNextUnvisitedPathGeographicMapCellPosition_0 _waypointBehaviorBase)))
        (jm_append_1 _stringBuffer " Tracked: ")
        (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) (jm_getTracked_0 (jm_getCurrentGeographicMapCellHistory_0 _waypointBehaviorBase))))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: processWaypoint"))))

    
(unless (fboundp 'jm_processWaypointTrackedVisit_2) (defgeneric jm_processWaypointTrackedVisit_2 (this p1 p2)))
(defmethod jm_processWaypointTrackedVisit_2 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _geographicMapCellPosition)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _geographicMapCellPosition))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer " Visited: ")
        (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) _geographicMapCellPosition))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: processWaypoint"))))

    
(unless (fboundp 'jm_processWaypointTrackedWithoutProgress_2) (defgeneric jm_processWaypointTrackedWithoutProgress_2 (this p1 p2)))
(defmethod jm_processWaypointTrackedWithoutProgress_2 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _reason)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _reason))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) _reason)) this "turnTo"))))

    
(unless (fboundp 'jm_wander_1) (defgeneric jm_wander_1 (this p1)))
(defmethod jm_wander_1 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_getName_0 _associatedAdvancedRTSGameLayer) this "wander"))))

    
(unless (fboundp 'jm_targetDestroyed_1) (defgeneric jm_targetDestroyed_1 (this p1)))
(defmethod jm_targetDestroyed_1 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " Target Destroyed")) this "selected: processTargeting"))))

    
(unless (fboundp 'jm_processTargeting_3) (defgeneric jm_processTargeting_3 (this p1 p2 p3)))
(defmethod jm_processTargeting_3 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _dx _dy)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _dx _dy))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_positionStrings) 'f_DX_LABEL))
        (jm_appendint_1 _stringBuffer _dx)
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_positionStrings) 'f_DY_LABEL))
        (jm_appendint_1 _stringBuffer _dy)
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: processTargeting"))))

    
(unless (fboundp 'jm_processTargetingNonWayPoint_3) (defgeneric jm_processTargetingNonWayPoint_3 (this p1 p2 p3)))
(defmethod jm_processTargetingNonWayPoint_3 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _dx _dy)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _dx _dy))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer " Targeting Non Waypoint ")
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_positionStrings) 'f_DX_LABEL))
        (jm_appendint_1 _stringBuffer _dx)
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_positionStrings) 'f_DY_LABEL))
        (jm_appendint_1 _stringBuffer _dy)
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: processTargeting"))))

    
(unless (fboundp 'jm_removeWaypoint_4) (defgeneric jm_removeWaypoint_4 (this p1 p2 p3 p4)))
(defmethod jm_removeWaypoint_4 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _waypointLayer _reason)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _waypointLayer _reason))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (jm_getName_0 _unitWaypointBehavior2))
        (jm_append_1 _stringBuffer " remove: ")
        (jm_append_1 _stringBuffer (jm_getName_0 _waypointLayer))
        (jm_append_1 _stringBuffer " because: ")
        (jm_append_1 _stringBuffer _reason)
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: removeWaypoint"))))

    
(unless (fboundp 'jm_removeWaypointList_3) (defgeneric jm_removeWaypointList_3 (this p1 p2 p3)))
(defmethod jm_removeWaypointList_3 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _list)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _list))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (jm_getName_0 _unitWaypointBehavior2))
        (jm_append_1 _stringBuffer " Waypoints: ")
        (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) _list))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: removeWaypoint"))))

    
(unless (fboundp 'jm_removeWaypointClear_1) (defgeneric jm_removeWaypointClear_1 (this p1)))
(defmethod jm_removeWaypointClear_1 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " Clearing removed waypoint")) this "selected: removeWaypoint"))))

    
(unless (fboundp 'jm_clearTarget_1) (defgeneric jm_clearTarget_1 (this p1)))
(defmethod jm_clearTarget_1 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " Cleared Target")) this "selected: clearTarget"))))

    
(unless (fboundp 'jm_addWaypointFromUser_2) (defgeneric jm_addWaypointFromUser_2 (this p1 p2)))
(defmethod jm_addWaypointFromUser_2 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer " Adding Waypoint to Selected: ")
        (jm_append_1 _stringBuffer (jm_getName_0 _advancedRTSGameLayer))
        (if (not (null (jm_getParentLayer_0 _advancedRTSGameLayer)))
            (progn
            (jm_append_1 _stringBuffer " With Parent: ")
            (jm_append_1 _stringBuffer (jm_getName_0 (jm_getParentLayer_0 _advancedRTSGameLayer)))))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: onWaypointEvent"))))

    
(unless (fboundp 'jm_targetMovedSoRetarget_1) (defgeneric jm_targetMovedSoRetarget_1 (this p1)))
(defmethod jm_targetMovedSoRetarget_1 ((this Waypoint2SelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " - target moved so retargeting")) this "turnTo"))))
(JR.inheritStatics "Waypoint2SelectedLogHelper" "Waypoint2LogHelper")


(JR.classPackage "Waypoint2SelectedLogHelper" "org.allbinary.game.layer.waypoint")

