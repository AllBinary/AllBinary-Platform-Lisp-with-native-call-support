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

(defclass Waypoint2LogHelper (JObject)
  ())

(defvar Waypoint2LogHelper.jcell_instance :jnone)
(defun Waypoint2LogHelper.jstatic_instance ()
  (when (eq Waypoint2LogHelper.jcell_instance :jnone) (setf Waypoint2LogHelper.jcell_instance (Waypoint2LogHelper.jnew_0)))
  Waypoint2LogHelper.jcell_instance)
(defun (setf Waypoint2LogHelper.jstatic_instance) (value) (setf Waypoint2LogHelper.jcell_instance value))

(defun Waypoint2LogHelper.jnew_0 ()
  (let ((this (make-instance 'Waypoint2LogHelper)))
    (Waypoint2LogHelper.jinit_0 this)
    this))

(defun Waypoint2LogHelper.jinit_0 (this)
  this)

    
(defun Waypoint2LogHelper.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (Waypoint2LogHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_initRange_3) (defgeneric jm_initRange_3 (this p1 p2 p3)))
(defmethod jm_initRange_3 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _closeRange _sensorRange)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _closeRange _sensorRange))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processPossibleTarget_6) (defgeneric jm_processPossibleTarget_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_processPossibleTarget_6 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance _isShorterThanCurrentTargetDistance _isCurrentTargetDestroyed))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processSetTarget_4) (defgeneric jm_processSetTarget_4 (this p1 p2 p3 p4)))
(defmethod jm_processSetTarget_4 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processPossibleTargetCloser_4) (defgeneric jm_processPossibleTargetCloser_4 (this p1 p2 p3 p4)))
(defmethod jm_processPossibleTargetCloser_4 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setTarget_4) (defgeneric jm_setTarget_4 (this p1 p2 p3 p4)))
(defmethod jm_setTarget_4 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _layerInterface _anotherTargetDistance))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setTargetPath_1) (defgeneric jm_setTargetPath_1 (this p1)))
(defmethod jm_setTargetPath_1 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setTargetPathIgnoreNewPath_2) (defgeneric jm_setTargetPathIgnoreNewPath_2 (this p1 p2)))
(defmethod jm_setTargetPathIgnoreNewPath_2 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processWaypoint_4) (defgeneric jm_processWaypoint_4 (this p1 p2 p3 p4)))
(defmethod jm_processWaypoint_4 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _targetLayer _size)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _targetLayer _size))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processWaypointTracked_2) (defgeneric jm_processWaypointTracked_2 (this p1 p2)))
(defmethod jm_processWaypointTracked_2 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processWaypointTrackedVisit_2) (defgeneric jm_processWaypointTrackedVisit_2 (this p1 p2)))
(defmethod jm_processWaypointTrackedVisit_2 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _geographicMapCellPosition)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _geographicMapCellPosition))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processWaypointTrackedWithoutProgress_2) (defgeneric jm_processWaypointTrackedWithoutProgress_2 (this p1 p2)))
(defmethod jm_processWaypointTrackedWithoutProgress_2 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _reason)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _reason))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_wander_1) (defgeneric jm_wander_1 (this p1)))
(defmethod jm_wander_1 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_targetDestroyed_1) (defgeneric jm_targetDestroyed_1 (this p1)))
(defmethod jm_targetDestroyed_1 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processTargeting_3) (defgeneric jm_processTargeting_3 (this p1 p2 p3)))
(defmethod jm_processTargeting_3 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _dx _dy)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _dx _dy))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_processTargetingNonWayPoint_3) (defgeneric jm_processTargetingNonWayPoint_3 (this p1 p2 p3)))
(defmethod jm_processTargetingNonWayPoint_3 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _dx _dy)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _dx _dy))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_removeWaypoint_4) (defgeneric jm_removeWaypoint_4 (this p1 p2 p3 p4)))
(defmethod jm_removeWaypoint_4 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _waypointLayer _reason)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _waypointLayer _reason))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_removeWaypointList_3) (defgeneric jm_removeWaypointList_3 (this p1 p2 p3)))
(defmethod jm_removeWaypointList_3 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _list)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior2 _list))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_removeWaypointClear_1) (defgeneric jm_removeWaypointClear_1 (this p1)))
(defmethod jm_removeWaypointClear_1 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_clearTarget_1) (defgeneric jm_clearTarget_1 (this p1)))
(defmethod jm_clearTarget_1 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_addWaypointFromUser_2) (defgeneric jm_addWaypointFromUser_2 (this p1 p2)))
(defmethod jm_addWaypointFromUser_2 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_targetMovedSoRetarget_1) (defgeneric jm_targetMovedSoRetarget_1 (this p1)))
(defmethod jm_targetMovedSoRetarget_1 ((this Waypoint2LogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))


(JR.classPackage "Waypoint2LogHelper" "org.allbinary.game.layer.waypoint")

