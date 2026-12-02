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

(defclass WaypointBase (JObject)
  ((f_connectedWaypointList :initform nil)
   (f_sound :initform nil)
   (f_allBinaryGameLayerManagerP :initform nil)))

(defvar WaypointBase.jcell_NULL_WAYPOINT_BASE :jnone)
(defun WaypointBase.jstatic_NULL_WAYPOINT_BASE ()
  (when (eq WaypointBase.jcell_NULL_WAYPOINT_BASE :jnone) (setf WaypointBase.jcell_NULL_WAYPOINT_BASE (WaypointBase.jnew_1 (NoSound.jm_getInstance_0))))
  WaypointBase.jcell_NULL_WAYPOINT_BASE)
(defun (setf WaypointBase.jstatic_NULL_WAYPOINT_BASE) (value) (setf WaypointBase.jcell_NULL_WAYPOINT_BASE value))

    
(defun WaypointBase.jnew_1 (_sound)
  (declare (ignorable _sound))
  (let ((this (make-instance 'WaypointBase)))
    (WaypointBase.jinit_1 this _sound)
    this))

(defun WaypointBase.jinit_1 (this _sound)
  (declare (ignorable this _sound))
    (setf (slot-value this 'f_connectedWaypointList) (BasicArrayListD.jnew_0))
    
    (setf (slot-value this 'f_allBinaryGameLayerManagerP) (AllBinaryGameLayerManager.jm_getNullInstance_0))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_sound) _sound)))
  this)

    
(unless (fboundp 'jm_getSound_0) (defgeneric jm_getSound_0 (this)))
(defmethod jm_getSound_0 ((this WaypointBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_sound)))))

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this WaypointBase) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_allBinaryGameLayerManagerP) _allBinaryGameLayerManager))))

    
(unless (fboundp 'jm_getConnectedWaypointList_0) (defgeneric jm_getConnectedWaypointList_0 (this)))
(defmethod jm_getConnectedWaypointList_0 ((this WaypointBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_connectedWaypointList)))))

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this WaypointBase) _eventObject)
  (declare (ignorable this _eventObject))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_getPathFindingInfo_1) (defgeneric jm_getPathFindingInfo_1 (this p1)))
(defmethod jm_getPathFindingInfo_1 ((this WaypointBase) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPathsList_3) (defgeneric jm_getPathsList_3 (this p1 p2 p3)))
(defmethod jm_getPathsList_3 ((this WaypointBase) _geographicMapCellPosition _pathFindingInfo _multipassState)
  (declare (ignorable this _geographicMapCellPosition _pathFindingInfo _multipassState))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPathsListRunnable_1) (defgeneric jm_getPathsListRunnable_1 (this p1)))
(defmethod jm_getPathsListRunnable_1 ((this WaypointBase) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPathsListFromCacheOnly_1) (defgeneric jm_getPathsListFromCacheOnly_1 (this p1)))
(defmethod jm_getPathsListFromCacheOnly_1 ((this WaypointBase) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this WaypointBase) _unitLayer)
  (declare (ignorable this _unitLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this WaypointBase))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getType_0) (defgeneric jm_getType_0 (this)))
(defmethod jm_getType_0 ((this WaypointBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))
(JR.inheritStatics "WaypointBase" "EventListenerInterface")


(JR.classPackage "WaypointBase" "org.allbinary.game.layer.waypoint")

