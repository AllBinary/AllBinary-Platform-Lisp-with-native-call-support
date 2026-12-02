;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.game.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathFinderGraphHackVisitor (BasePathFinderGraphVisitor)
  ((f_logUtil :initform nil)))

    
(defun PathFinderGraphHackVisitor.jnew_4 (_geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (declare (ignorable _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight))
  (let ((this (make-instance 'PathFinderGraphHackVisitor)))
    (PathFinderGraphHackVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
    this))

(defun PathFinderGraphHackVisitor.jinit_4 (this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (declare (ignorable this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight))
  (let ()
    (block jreturn
        (progn (JR.superInit "BasePathFinderGraphVisitor" 4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_visit_3) (defgeneric jm_visit_3 (this p1 p2 p3)))
(defmethod jm_visit_3 ((this PathFinderGraphHackVisitor) _graph _startPathFindingNodeList _endPathFindingNodeList)
  (declare (ignorable this _graph _startPathFindingNodeList _endPathFindingNodeList))
  (let ()
    (block jreturn
        (jm_fixStart_2 this _graph _startPathFindingNodeList)
        (jm_fixEnd_2 this _graph _endPathFindingNodeList)
        (jm_fixOverPassEdges_1 this _graph))))

    
(unless (fboundp 'jm_fixStart_2) (defgeneric jm_fixStart_2 (this p1 p2)))
(defmethod jm_fixStart_2 ((this PathFinderGraphHackVisitor) _graph _startPathFindingNodeList)
  (declare (ignorable this _graph _startPathFindingNodeList))
  (let (_geographicMapCellPositionFactory _tiledLayer _startPathFindingNode _geographicMapCellPosition _column _row _nextRow _geographicMapCellPositionNeighbor _index)
  (declare (ignorable _geographicMapCellPositionFactory _tiledLayer _startPathFindingNode _geographicMapCellPosition _column _row _nextRow _geographicMapCellPositionNeighbor _index))
    (block jreturn
        (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (slot-value this 'f_geographicMapInterface)))
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface)))
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _startPathFindingNodeList) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _startPathFindingNode (jm_get_1 _startPathFindingNodeList _index))
            (setf _geographicMapCellPosition (slot-value _startPathFindingNode 'f_geographicMapCellPosition))
            (setf _column (jm_getColumn_0 _geographicMapCellPosition))
            (setf _row (jm_getRow_0 _geographicMapCellPosition))
            (setf _nextRow (JR.i32 (+ _row 1)))
            (if (jm_isOnTileLayer_2 _tiledLayer _column _nextRow)
                (progn
                (setf _geographicMapCellPositionNeighbor (jm_getAt_2 _geographicMapCellPositionFactory _column _nextRow))
                (jm_removeEdge_2 _graph _geographicMapCellPosition _geographicMapCellPositionNeighbor))))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_fixEnd_2) (defgeneric jm_fixEnd_2 (this p1 p2)))
(defmethod jm_fixEnd_2 ((this PathFinderGraphHackVisitor) _graph _endPathFindingNodeList)
  (declare (ignorable this _graph _endPathFindingNodeList))
  (let (_geographicMapCellPositionFactory _tiledLayer _endPathFindingNode _geographicMapCellPosition _column _row _nextRow _geographicMapCellPositionNeighbor _index)
  (declare (ignorable _geographicMapCellPositionFactory _tiledLayer _endPathFindingNode _geographicMapCellPosition _column _row _nextRow _geographicMapCellPositionNeighbor _index))
    (block jreturn
        (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (slot-value this 'f_geographicMapInterface)))
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface)))
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _endPathFindingNodeList) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _endPathFindingNode (jm_get_1 _endPathFindingNodeList _index))
            (setf _geographicMapCellPosition (slot-value _endPathFindingNode 'f_geographicMapCellPosition))
            (jm_addVertex_1 _graph _geographicMapCellPosition)
            (setf _column (jm_getColumn_0 _geographicMapCellPosition))
            (setf _row (jm_getRow_0 _geographicMapCellPosition))
            (setf _nextRow (JR.i32 (+ _row 1)))
            (if (jm_isOnTileLayer_2 _tiledLayer _column _nextRow)
                (progn
                (setf _geographicMapCellPositionNeighbor (jm_getAt_2 _geographicMapCellPositionFactory _column _nextRow))
                (jm_addEdge_2 _graph _geographicMapCellPosition _geographicMapCellPositionNeighbor))))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_fixOverPassEdges_1) (defgeneric jm_fixOverPassEdges_1 (this p1)))
(defmethod jm_fixOverPassEdges_1 ((this PathFinderGraphHackVisitor) _graph)
  (declare (ignorable this _graph))
  (let (_geographicMapCellPositionFactory _raceTrackGeographicMap _CellPositionArray _overPassGeographicMapCellPosition _underPassGeographicMapCellPosition _rightUnderPassGeographicMapCellPosition _leftUnderPassGeographicMapCellPosition _index)
  (declare (ignorable _geographicMapCellPositionFactory _raceTrackGeographicMap _CellPositionArray _overPassGeographicMapCellPosition _underPassGeographicMapCellPosition _rightUnderPassGeographicMapCellPosition _leftUnderPassGeographicMapCellPosition _index))
    (block jreturn
        (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (slot-value this 'f_geographicMapInterface)))
        (setf _raceTrackGeographicMap (slot-value this 'f_geographicMapInterface))
        (setf _CellPositionArray (jm_getOverPassGeographicMapCellPositionArray_0 (jm_getRaceTrackData_0 _raceTrackGeographicMap)))
        (progn
            (setf _index (JR.i32 (- (length _CellPositionArray) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _overPassGeographicMapCellPosition (aref _CellPositionArray _index))
            (jm_putF_3 (slot-value this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Fixing Over Pass: " (JR.str (jm_getColumn_0 _overPassGeographicMapCellPosition))) ", ") (JR.str (jm_getRow_0 _overPassGeographicMapCellPosition))) this "fixOverPassEdges")
            (setf _underPassGeographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory (jm_getColumn_0 _overPassGeographicMapCellPosition) (jm_getRow_0 _overPassGeographicMapCellPosition)))
            (setf _rightUnderPassGeographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory (JR.i32 (+ (jm_getColumn_0 _overPassGeographicMapCellPosition) 1)) (jm_getRow_0 _overPassGeographicMapCellPosition)))
            (setf _leftUnderPassGeographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory (JR.i32 (- (jm_getColumn_0 _overPassGeographicMapCellPosition) 1)) (jm_getRow_0 _overPassGeographicMapCellPosition)))
            (jm_removeEdge_2 _graph _underPassGeographicMapCellPosition _rightUnderPassGeographicMapCellPosition)
            (jm_removeEdge_2 _graph _underPassGeographicMapCellPosition _leftUnderPassGeographicMapCellPosition)
            (jm_addVertex_1 _graph _overPassGeographicMapCellPosition)
            (jm_addEdge_2 _graph _overPassGeographicMapCellPosition _rightUnderPassGeographicMapCellPosition)
            (jm_addEdge_2 _graph _overPassGeographicMapCellPosition _leftUnderPassGeographicMapCellPosition))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_fixPath_3) (defgeneric jm_fixPath_3 (this p1 p2 p3)))
(defmethod jm_fixPath_3 ((this PathFinderGraphHackVisitor) _startPathFindingNodeList _endPathFindingNodeList _pathList)
  (declare (ignorable this _startPathFindingNodeList _endPathFindingNodeList _pathList))
  (let (_endPathFindingNode _startPathFindingNode _index)
  (declare (ignorable _endPathFindingNode _startPathFindingNode _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _startPathFindingNodeList) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _endPathFindingNode (jm_get_1 _endPathFindingNodeList _index))
            (setf _startPathFindingNode (jm_get_1 _startPathFindingNodeList _index))
            (if (jm_isSameCellPosition_2 (BasicGeographicMapUtil.jm_getInstance_0) (slot-value _startPathFindingNode 'f_geographicMapCellPosition) (slot-value _endPathFindingNode 'f_geographicMapCellPosition))
                (progn
                (if (jm_remove_1 _pathList (slot-value _endPathFindingNode 'f_geographicMapCellPosition))
                    (progn
                    (jm_remove_1 _pathList (slot-value _startPathFindingNode 'f_geographicMapCellPosition))
                    (jm_addAt_2 _pathList 0 (slot-value _startPathFindingNode 'f_geographicMapCellPosition)))))))
                (setf _index (JR.i32 (- _index 1))))))
        (jm_removeOverPassEdges_1 this _pathList))))

    
(unless (fboundp 'jm_removeOverPassEdges_1) (defgeneric jm_removeOverPassEdges_1 (this p1)))
(defmethod jm_removeOverPassEdges_1 ((this PathFinderGraphHackVisitor) _pathList)
  (declare (ignorable this _pathList))
  (let (_geographicMapCellPositionFactory _raceTrackGeographicMap _CellPositionArray _overPassGeographicMapCellPosition _underPassGeographicMapCellPosition _indexOf _index)
  (declare (ignorable _geographicMapCellPositionFactory _raceTrackGeographicMap _CellPositionArray _overPassGeographicMapCellPosition _underPassGeographicMapCellPosition _indexOf _index))
    (block jreturn
        (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (slot-value this 'f_geographicMapInterface)))
        (setf _raceTrackGeographicMap (slot-value this 'f_geographicMapInterface))
        (setf _CellPositionArray (jm_getOverPassGeographicMapCellPositionArray_0 (jm_getRaceTrackData_0 _raceTrackGeographicMap)))
        (progn
            (setf _index (JR.i32 (- (length _CellPositionArray) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _overPassGeographicMapCellPosition (aref _CellPositionArray _index))
            (setf _underPassGeographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory (jm_getColumn_0 _overPassGeographicMapCellPosition) (jm_getRow_0 _overPassGeographicMapCellPosition)))
            (setf _indexOf (jm_indexOf_1 _pathList _overPassGeographicMapCellPosition))
            (if (/= _indexOf (JR.i32 (- 1)))
                (progn
                (jm_set_2 _pathList _indexOf _underPassGeographicMapCellPosition))))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_isValid_1) (defgeneric jm_isValid_1 (this p1)))
(defmethod jm_isValid_1 ((this PathFinderGraphHackVisitor) _graphPath)
  (declare (ignorable this _graphPath))
  (let ()
    (block jreturn
        (if (and (and (> (jm_size_0 (jm_getEdgeList_0 _graphPath)) (slot-value this 'f_edgeMinimum)) (< (jm_getWeight_0 _graphPath) (slot-value this 'f_maxPathWeight))) (> (jm_getWeight_0 _graphPath) (slot-value this 'f_minPathWeight)))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))
(JR.inheritStatics "PathFinderGraphHackVisitor" "BasePathFinderGraphVisitor")


(JR.classPackage "PathFinderGraphHackVisitor" "org.allbinary.game.media.graphics.geography.map.racetrack")

