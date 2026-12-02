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

(defclass WaypointLogHelper (JObject)
  ())

(defvar WaypointLogHelper.jcell_instance :jnone)
(defun WaypointLogHelper.jstatic_instance ()
  (when (eq WaypointLogHelper.jcell_instance :jnone) (setf WaypointLogHelper.jcell_instance (WaypointLogHelper.jnew_0)))
  WaypointLogHelper.jcell_instance)
(defun (setf WaypointLogHelper.jstatic_instance) (value) (setf WaypointLogHelper.jcell_instance value))

(defun WaypointLogHelper.jnew_0 ()
  (let ((this (make-instance 'WaypointLogHelper)))
    (WaypointLogHelper.jinit_0 this)
    this))

(defun WaypointLogHelper.jinit_0 (this)
  this)

    
(defun WaypointLogHelper.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (WaypointLogHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_onWaypointEvent_2) (defgeneric jm_onWaypointEvent_2 (this p1 p2)))
(defmethod jm_onWaypointEvent_2 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_addWaypointFromBuilding_2) (defgeneric jm_addWaypointFromBuilding_2 (this p1 p2)))
(defmethod jm_addWaypointFromBuilding_2 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_addWaypointFromBuildingList_3) (defgeneric jm_addWaypointFromBuildingList_3 (this p1 p2 p3)))
(defmethod jm_addWaypointFromBuildingList_3 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer _advancedRTSGameLayer _list)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer _list))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_insertWaypoint_4) (defgeneric jm_insertWaypoint_4 (this p1 p2 p3 p4)))
(defmethod jm_insertWaypoint_4 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_insertWaypointList_5) (defgeneric jm_insertWaypointList_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_insertWaypointList_5 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName _list)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName _list))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setRandomGeographicMapCellHistoryList_2) (defgeneric jm_setRandomGeographicMapCellHistoryList_2 (this p1 p2)))
(defmethod jm_setRandomGeographicMapCellHistoryList_2 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer _pathsList)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _pathsList))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_moveAwayFromBuilding_1) (defgeneric jm_moveAwayFromBuilding_1 (this p1)))
(defmethod jm_moveAwayFromBuilding_1 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_needToMove_2) (defgeneric jm_needToMove_2 (this p1 p2)))
(defmethod jm_needToMove_2 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setRandomGeographicMapCellHistory_1) (defgeneric jm_setRandomGeographicMapCellHistory_1 (this p1)))
(defmethod jm_setRandomGeographicMapCellHistory_1 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setCurrentPathGeographicMapCellPosition_3) (defgeneric jm_setCurrentPathGeographicMapCellPosition_3 (this p1 p2 p3)))
(defmethod jm_setCurrentPathGeographicMapCellPosition_3 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer _existingCurrentPathGeographicMapCellPosition _currentPathGeographicMapCellPosition)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _existingCurrentPathGeographicMapCellPosition _currentPathGeographicMapCellPosition))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setNextUnvisitedPathGeographicMapCellPosition_3) (defgeneric jm_setNextUnvisitedPathGeographicMapCellPosition_3 (this p1 p2 p3)))
(defmethod jm_setNextUnvisitedPathGeographicMapCellPosition_3 ((this WaypointLogHelper) _associatedAdvancedRTSGameLayer _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition))
  (let ()
    (block jreturn nil)))


(JR.classPackage "WaypointLogHelper" "org.allbinary.game.layer.waypoint")

