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

(defclass Waypoint (WaypointBase)
  ((f_logUtil :initform nil)
   (f_basicArrayListUtil :initform nil)
   (f_ownerLayer :initform nil)
   (f_endList :initform nil)
   (f_paths :initform nil)))

    
(defun Waypoint.jnew_2 (_ownerLayer _sound)
  (declare (ignorable _ownerLayer _sound))
  (let ((this (make-instance 'Waypoint)))
    (Waypoint.jinit_2 this _ownerLayer _sound)
    this))

(defun Waypoint.jinit_2 (this _ownerLayer _sound)
  (declare (ignorable this _ownerLayer _sound))
  (let ()
    (block jreturn
        (progn (JR.superInit "WaypointBase" 1 this _sound)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_endList) (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil)))
    (setf (slot-value this 'f_paths) (slot-value (slot-value this 'f_basicArrayListUtil) 'f_NULL_ARRAY_OF_ARRAY)) nil)
        (setf (slot-value this 'f_ownerLayer) _ownerLayer)))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this Waypoint) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let (_geographicMapCompositeInterface _geographicMapInterface _tiledLayer)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface _tiledLayer))
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager)
        (setf _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (if (not (eq (slot-value this 'f_paths) (slot-value (slot-value this 'f_basicArrayListUtil) 'f_NULL_ARRAY_OF_ARRAY)))
            (progn
            (JR.throw (JR.newException "RuntimeException"))))
        (setf (slot-value this 'f_endList) (jm_getEndGeographicMapCellPositionList_0 (slot-value this 'f_ownerLayer)))
        (setf (slot-value this 'f_paths) (JR.newArray nil (jm_getColumns_0 _tiledLayer) (jm_getRows_0 _tiledLayer)))
        (jm_clearPaths_0 this))))

    
(unless (fboundp 'jm_releaseCachedPaths_0) (defgeneric jm_releaseCachedPaths_0 (this)))
(defmethod jm_releaseCachedPaths_0 ((this Waypoint))
  (declare (ignorable this))
  (let (_pathsList _rowIndex _columnIndex)
  (declare (ignorable _pathsList _rowIndex _columnIndex))
    (block jreturn
        (progn
            (setf _columnIndex (length (slot-value this 'f_paths)))
            (block jbreak (loop while (>= (setf _columnIndex (JR.i32 (- _columnIndex 1))) 0) do
                (block jcontinue
            (progn
                (setf _rowIndex (length (slot-value this 'f_paths)))
                (block jbreak (loop while (>= (setf _rowIndex (JR.i32 (- _rowIndex 1))) 0) do
                    (block jcontinue
                (setf _pathsList (aref (aref (slot-value this 'f_paths) _columnIndex) _rowIndex))
                (if (not (eq _pathsList (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil))))
                    (progn
                    (jm_release_1 (BasicGeographicMapExtractedPathsCacheFactory.jm_getInstance_0) _pathsList))))))))))))))

    
(unless (fboundp 'jm_getPathsListFromCacheOnly_1) (defgeneric jm_getPathsListFromCacheOnly_1 (this p1)))
(defmethod jm_getPathsListFromCacheOnly_1 ((this Waypoint) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (return-from jreturn (aref (aref (slot-value this 'f_paths) (jm_getColumn_0 _geographicMapCellPosition)) (jm_getRow_0 _geographicMapCellPosition))))))

    
(unless (fboundp 'jm_getPathsListRunnable_1) (defgeneric jm_getPathsListRunnable_1 (this p1)))
(defmethod jm_getPathsListRunnable_1 ((this Waypoint) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_pathsList)
  (declare (ignorable _pathsList))
    (block jreturn
        (setf _pathsList (aref (aref (slot-value this 'f_paths) (jm_getColumn_0 _geographicMapCellPosition)) (jm_getRow_0 _geographicMapCellPosition)))
        (if (eq _pathsList (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil)))
            (progn
            (setf _pathsList (jm_createPaths_1 this _geographicMapCellPosition))
            (setf (aref (aref (slot-value this 'f_paths) (jm_getColumn_0 _geographicMapCellPosition)) (jm_getRow_0 _geographicMapCellPosition)) _pathsList)))
        (return-from jreturn _pathsList))))

    
(unless (fboundp 'jm_getEndGeographicMapCellPosition_1) (defgeneric jm_getEndGeographicMapCellPosition_1 (this p1)))
(defmethod jm_getEndGeographicMapCellPosition_1 ((this Waypoint) _startGeographicMapCellPosition)
  (declare (ignorable this _startGeographicMapCellPosition))
  (let (_endGeographicMapCellPosition _index)
  (declare (ignorable _endGeographicMapCellPosition _index))
    (block jreturn
        (setf _endGeographicMapCellPosition (jm_getRandom_1 (slot-value this 'f_basicArrayListUtil) (slot-value this 'f_endList)))
        (if (eq _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (progn
            (progn
                (setf _index (JR.i32 (- (jm_size_0 (slot-value this 'f_endList)) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _endGeographicMapCellPosition (jm_get_1 (slot-value this 'f_endList) _index))
                (if (not (eq _startGeographicMapCellPosition _endGeographicMapCellPosition))
                    (progn
                    (return-from jbreak))))
                    (setf _index (JR.i32 (- _index 1))))))))
        (return-from jreturn _endGeographicMapCellPosition))))

    
(unless (fboundp 'jm_createPaths_1) (defgeneric jm_createPaths_1 (this p1)))
(defmethod jm_createPaths_1 ((this Waypoint) _startGeographicMapCellPosition)
  (declare (ignorable this _startGeographicMapCellPosition))
  (let (_endGeographicMapCellPosition _geographicMapCompositeInterface _geographicMapInterface _raceTrackGeographicMap _raceTrackGeographicMapCellTypeFactory _customMapGenerator _customMapArray _pathFindingInfo _list)
  (declare (ignorable _endGeographicMapCellPosition _geographicMapCompositeInterface _geographicMapInterface _raceTrackGeographicMap _raceTrackGeographicMapCellTypeFactory _customMapGenerator _customMapArray _pathFindingInfo _list))
    (block jreturn
        (if (= (jm_size_0 (slot-value this 'f_endList)) 0)
            (progn
            (return-from jreturn (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil)))))
        (setf _endGeographicMapCellPosition (jm_getEndGeographicMapCellPosition_1 this _startGeographicMapCellPosition))
        (if (null _endGeographicMapCellPosition)
            (progn
            (return-from jreturn (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil)))))
        (if (eq _startGeographicMapCellPosition _endGeographicMapCellPosition)
            (progn
            (if (jm_shouldHandleStartSameAsEnd_0 (slot-value this 'f_ownerLayer))
                (progn
                (return-from jreturn (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil))))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Start should not be End: " (JR.str (jm_size_0 (slot-value this 'f_endList))))))))))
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
        (setf _list (jm_getInstanceNoCache_3 (PathGenerator.jm_getInstance_0) _geographicMapInterface _pathFindingInfo 2))
        (if (< (jm_size_0 _list) 1)
            (progn
            (JR.throw (JR.newException "Exception" "Path may have been cleared by clearing caching"))))
        (return-from jreturn _list))))

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this Waypoint) _eventObject)
  (declare (ignorable this _eventObject))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onBuildingEvent_1) (defgeneric jm_onBuildingEvent_1 (this p1)))
(defmethod jm_onBuildingEvent_1 ((this Waypoint) _event)
  (declare (ignorable this _event))
  (let ()
    (block jreturn
        (jm_clearPaths_0 this))))

    
(unless (fboundp 'jm_clearPaths_0) (defgeneric jm_clearPaths_0 (this)))
(defmethod jm_clearPaths_0 ((this Waypoint))
  (declare (ignorable this))
  (let (_rowIndex _columnIndex)
  (declare (ignorable _rowIndex _columnIndex))
    (block jreturn
        (progn
            (setf _columnIndex (length (slot-value this 'f_paths)))
            (block jbreak (loop while (>= (setf _columnIndex (JR.i32 (- _columnIndex 1))) 0) do
                (block jcontinue
            (progn
                (setf _rowIndex (length (slot-value this 'f_paths)))
                (block jbreak (loop while (>= (setf _rowIndex (JR.i32 (- _rowIndex 1))) 0) do
                    (block jcontinue
                (setf (aref (aref (slot-value this 'f_paths) _columnIndex) _rowIndex) (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil))))))))))))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this Waypoint))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (jm_getConnectedWaypointList_0 this))
        (jm_releaseCachedPaths_0 this))))

    
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this Waypoint) _unitLayer)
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
(JR.inheritStatics "Waypoint" "WaypointBase")
(JR.inheritStatics "Waypoint" "BuildingEventListenerInterface")


(JR.classPackage "Waypoint" "org.allbinary.game.layer.waypoint")

