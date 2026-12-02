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
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass MultipassNoCacheWaypoint (WaypointBase)
  ((f_logUtil :initform nil)
   (f_ownerLayer :initform nil)))

    
(defun MultipassNoCacheWaypoint.jnew_2 (_ownerLayer _sound)
  (declare (ignorable _ownerLayer _sound))
  (let ((this (make-instance 'MultipassNoCacheWaypoint)))
    (MultipassNoCacheWaypoint.jinit_2 this _ownerLayer _sound)
    this))

(defun MultipassNoCacheWaypoint.jinit_2 (this _ownerLayer _sound)
  (declare (ignorable this _ownerLayer _sound))
  (let ()
    (block jreturn
        (progn (JR.superInit "WaypointBase" 1 this _sound)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (slot-value this 'f_ownerLayer) _ownerLayer)))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this MultipassNoCacheWaypoint) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let ()
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager))))

    
(unless (fboundp 'jm_releaseCachedPaths_0) (defgeneric jm_releaseCachedPaths_0 (this)))
(defmethod jm_releaseCachedPaths_0 ((this MultipassNoCacheWaypoint))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getPathFindingInfo_1) (defgeneric jm_getPathFindingInfo_1 (this p1)))
(defmethod jm_getPathFindingInfo_1 ((this MultipassNoCacheWaypoint) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_startGeographicMapCellPosition _endGeographicMapCellPosition _geographicMapCompositeInterface _geographicMapInterface _raceTrackGeographicMap _raceTrackGeographicMapCellTypeFactory _customMapGenerator _customMapArray _pathFindingInfo)
  (declare (ignorable _startGeographicMapCellPosition _endGeographicMapCellPosition _geographicMapCompositeInterface _geographicMapInterface _raceTrackGeographicMap _raceTrackGeographicMapCellTypeFactory _customMapGenerator _customMapArray _pathFindingInfo))
    (block jreturn
        (setf _startGeographicMapCellPosition _geographicMapCellPosition)
        (setf _endGeographicMapCellPosition (jm_getEndGeographicMapCellPosition_1 this _startGeographicMapCellPosition))
        (if (null _endGeographicMapCellPosition)
            (progn
            (return-from jreturn (PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO))))
        (if (eq _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (progn
            (if (jm_shouldHandleStartSameAsEnd_0 (slot-value this 'f_ownerLayer))
                (progn
                (return-from jreturn (PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO)))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Start should not be End: " (JR.str _endGeographicMapCellPosition))))))))
        (setf _geographicMapCompositeInterface (slot-value this 'f_allBinaryGameLayerManagerP))
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf _raceTrackGeographicMap _geographicMapInterface)
        (setf _raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 _raceTrackGeographicMap))
        (setf _customMapGenerator (jm_getCustomMapGenerator_0 _raceTrackGeographicMap))
        (jm_copyMapIntoCustomMap_0 _customMapGenerator)
        (setf _customMapArray (jm_getCustomMapArray_0 _customMapGenerator))
        (setf (aref (aref _customMapArray (jm_getRow_0 _startGeographicMapCellPosition)) (jm_getColumn_0 _startGeographicMapCellPosition)) (jm_getStartType_0 _raceTrackGeographicMapCellTypeFactory))
        (setf (aref (aref _customMapArray (jm_getRow_0 _endGeographicMapCellPosition)) (jm_getColumn_0 _endGeographicMapCellPosition)) (jm_getEndType_0 _raceTrackGeographicMapCellTypeFactory))
        (setf _pathFindingInfo (jm_getInstancePathFindingInfo_2 (PathFindingInfoFactory.jm_getInstance_0) _raceTrackGeographicMap _customMapArray))
        (return-from jreturn _pathFindingInfo))))

    
(unless (fboundp 'jm_getPathsList_3) (defgeneric jm_getPathsList_3 (this p1 p2 p3)))
(defmethod jm_getPathsList_3 ((this MultipassNoCacheWaypoint) _geographicMapCellPosition _pathFindingInfo _multipassState)
  (declare (ignorable this _geographicMapCellPosition _pathFindingInfo _multipassState))
  (let (_geographicMapCompositeInterface _geographicMapInterface _list _commonStrings)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface _list _commonStrings))
    (block jreturn
        (handler-case (progn
            (if (null _pathFindingInfo)
                (progn
                (jm_putF_3 (slot-value this 'f_logUtil) (JR.concat "pathFindingInfo: " (JR.str _pathFindingInfo)) this "getPathsList")
                (return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))
            (setf _geographicMapCompositeInterface (slot-value this 'f_allBinaryGameLayerManagerP))
            (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
            (setf _list (jm_createN_4 (PathGenerator.jm_getInstance_0) _geographicMapInterface _pathFindingInfo 2 _multipassState))
            (if (and (not (null _list)) (not (eq _list (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))
                (progn
                (if (< (jm_size_0 _list) 1)
                    (progn
                    (JR.throw (JR.newException "Exception" "Path may have been cleared by clearing caching"))))
                (return-from jreturn _list)))
            (return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this "getPathsList" _e)
            (return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))))))

    
(unless (fboundp 'jm_getEndGeographicMapCellPosition_1) (defgeneric jm_getEndGeographicMapCellPosition_1 (this p1)))
(defmethod jm_getEndGeographicMapCellPosition_1 ((this MultipassNoCacheWaypoint) _startGeographicMapCellPosition)
  (declare (ignorable this _startGeographicMapCellPosition))
  (let (_endList _endGeographicMapCellPosition _index)
  (declare (ignorable _endList _endGeographicMapCellPosition _index))
    (block jreturn
        (setf _endList (jm_getEndGeographicMapCellPositionList_0 (slot-value this 'f_ownerLayer)))
        (setf _endGeographicMapCellPosition (jm_getRandom_1 (BasicArrayListUtil.jm_getInstance_0) _endList))
        (if (eq _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (progn
            (progn
                (setf _index (JR.i32 (- (jm_size_0 _endList) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _endGeographicMapCellPosition (jm_get_1 _endList _index))
                (if (not (eq _startGeographicMapCellPosition _endGeographicMapCellPosition))
                    (progn
                    (return-from jbreak))))
                    (setf _index (JR.i32 (- _index 1))))))))
        (return-from jreturn _endGeographicMapCellPosition))))

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this MultipassNoCacheWaypoint) _eventObject)
  (declare (ignorable this _eventObject))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onBuildingEvent_1) (defgeneric jm_onBuildingEvent_1 (this p1)))
(defmethod jm_onBuildingEvent_1 ((this MultipassNoCacheWaypoint) _event)
  (declare (ignorable this _event))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this MultipassNoCacheWaypoint))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (jm_getConnectedWaypointList_0 this)))))

    
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this MultipassNoCacheWaypoint) _unitLayer)
  (declare (ignorable this _unitLayer))
  (let (_size _unitWaypointBehavior _rtsLayer)
  (declare (ignorable _size _unitWaypointBehavior _rtsLayer))
    (block jreturn
        (if (not (eq (aref (jm_getGroupInterface_0 _unitLayer) 0) (aref (jm_getGroupInterface_0 (slot-value this 'f_ownerLayer)) 0)))
            (progn
            (return-from jreturn)))
        (setf _size (jm_size_0 (jm_getConnectedWaypointList_0 this)))
        (if (> _size 0)
            (progn
            (setf _unitWaypointBehavior (jm_getWaypointBehavior_0 _unitLayer))
            (block jbreak (loop while (> (jm_size_0 (jm_getConnectedWaypointList_0 this)) 0) do
                    (block jcontinue
                (setf _rtsLayer (jm_get_1 (jm_getConnectedWaypointList_0 this) 0))
                (if (jm_isDestroyed_0 _rtsLayer)
                    (progn
                    (jm_remove_1 (jm_getConnectedWaypointList_0 this) _rtsLayer))
                    (progn
                    (jm_handleCost_1 _unitLayer (slot-value this 'f_ownerLayer))
                    (jm_insertWaypoint_2 _unitWaypointBehavior 0 _rtsLayer)
                    (return-from jbreak)))))))))))
(JR.inheritStatics "MultipassNoCacheWaypoint" "WaypointBase")
(JR.inheritStatics "MultipassNoCacheWaypoint" "BuildingEventListenerInterface")


(JR.classPackage "MultipassNoCacheWaypoint" "org.allbinary.game.layer.waypoint")

