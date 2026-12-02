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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathFinder (GeographicPathFinderBase)
  ((f_logUtil :initform nil)
   (f_basicArrayListUtil :initform nil)
   (f_mathUtil :initform nil)
   (f_openPriorityQueue :initform nil)
   (f_closedSet :initform nil)
   (f_geographicMapInterface :initform nil)
   (f_costArray :initform nil)))

(defun PathFinder.jnew_0 ()
  (let ((this (make-instance 'PathFinder)))
    (PathFinder.jinit_0 this)
    this))

(defun PathFinder.jinit_0 (this)
  (JR.superInit "GeographicPathFinderBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    (setf (slot-value this 'f_mathUtil) (MathUtil.jm_getInstance_0))
    (setf (slot-value this 'f_openPriorityQueue) (ABPriorityQueue.jnew_0))
    (setf (slot-value this 'f_closedSet) (ABHashSet.jnew_0))
    (setf (slot-value this 'f_geographicMapInterface) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
    (setf (slot-value this 'f_costArray) (PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this PathFinder) _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (let (_tiledLayer _basicGeographicMapCellPositionFactory _node _sizeX _sizeY _geographicMapCellType _raceTrackGeographicMapCellType _row _column)
  (declare (ignorable _tiledLayer _basicGeographicMapCellPositionFactory _node _sizeX _sizeY _geographicMapCellType _raceTrackGeographicMapCellType _row _column))
    (block jreturn
        (setf (slot-value this 'f_geographicMapInterface) _geographicMapInterface)
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf (slot-value this 'f_costArray) (JR.newArray nil (jm_getColumns_0 _tiledLayer) (jm_getRows_0 _tiledLayer)))
        (setf _basicGeographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
        (setf _node nil)
        (setf _sizeX (length (slot-value this 'f_costArray)))
        (setf _sizeY (length (aref (slot-value this 'f_costArray) 0)))
        (progn
            (setf _column 0)
            (block jbreak (loop while (< _column _sizeX) do
                (block jcontinue
            (progn
                (setf _row 0)
                (block jbreak (loop while (< _row _sizeY) do
                    (block jcontinue
                (setf _geographicMapCellType (jm_getCellTypeAt_1 _geographicMapInterface (jm_getAt_2 _basicGeographicMapCellPositionFactory _column _row)))
                (setf _raceTrackGeographicMapCellType _geographicMapCellType)
                (setf _node (PathFindingNodeCost.jnew_3 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT) (jm_getAt_2 _basicGeographicMapCellPositionFactory _column _row) (PathFindingNodeCostInfo.jnew_2 (jm_getTravelCost_0 _raceTrackGeographicMapCellType) (JR.i32 (- 1)))))
                (setf (aref (aref (slot-value this 'f_costArray) _column) _row) _node))
                    (setf _row (JR.i32 (+ _row 1)))))))
                (setf _column (JR.i32 (+ _column 1)))))))))

    
(unless (fboundp 'jm_searchTotalPath_3) (defgeneric jm_searchTotalPath_3 (this p1 p2 p3)))
(defmethod jm_searchTotalPath_3 ((this PathFinder) _startPathFindingNodeList _endPathFindingNodeList _totalPaths)
  (declare (ignorable this _startPathFindingNodeList _endPathFindingNodeList _totalPaths))
  (let (_commonStrings)
  (declare (ignorable _commonStrings))
    (block jreturn
        (handler-case (progn
            (return-from jreturn (jm_search_2 this (jm_get_1 _startPathFindingNodeList 0) (jm_get_1 _endPathFindingNodeList 0))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this "search" _e)
            (return-from jreturn (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil)))))))))

    
(unless (fboundp 'jm_searchTotalPathN_4) (defgeneric jm_searchTotalPathN_4 (this p1 p2 p3 p4)))
(defmethod jm_searchTotalPathN_4 ((this PathFinder) _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState)
  (declare (ignorable this _startPathFindingNodeList _endPathFindingNodeList _totalPaths _multipassState))
  (let ()
    (block jreturn
        (if (eq (slot-value _multipassState 'f_step) 0)
            (progn
            (setf (slot-value _multipassState 'f_step) (JR.i32 (+ (slot-value _multipassState 'f_step) 1))))
            (if (eq (slot-value _multipassState 'f_step) 1)
            (progn
            (jm_searchStart_3 this (jm_get_1 _startPathFindingNodeList 0) (jm_get_1 _endPathFindingNodeList 0) _multipassState))
            (if (eq (slot-value _multipassState 'f_step) 2)
            (progn
            (return-from jreturn (jm_searchN_3 this (jm_get_1 _startPathFindingNodeList 0) (jm_get_1 _endPathFindingNodeList 0) _multipassState))))))
        (return-from jreturn (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil))))))

    
(unless (fboundp 'jm_search_2) (defgeneric jm_search_2 (this p1 p2)))
(defmethod jm_search_2 ((this PathFinder) _startPathFindingNode _endPathFindingNode)
  (declare (ignorable this _startPathFindingNode _endPathFindingNode))
  (let (_list _pathList)
  (declare (ignorable _list _pathList))
    (block jreturn
        (setf _list (jm_findPath_2 this (slot-value _startPathFindingNode 'f_geographicMapCellPosition) (slot-value _endPathFindingNode 'f_geographicMapCellPosition)))
        (setf _pathList (BasicArrayListD.jnew_0))
        (jm_add_1 _pathList _list)
        (return-from jreturn _pathList))))

    
(unless (fboundp 'jm_searchStart_3) (defgeneric jm_searchStart_3 (this p1 p2 p3)))
(defmethod jm_searchStart_3 ((this PathFinder) _startPathFindingNode _endPathFindingNode _multipassState)
  (declare (ignorable this _startPathFindingNode _endPathFindingNode _multipassState))
  (let ()
    (block jreturn
        (jm_findPathStart_3 this (slot-value _startPathFindingNode 'f_geographicMapCellPosition) (slot-value _endPathFindingNode 'f_geographicMapCellPosition) _multipassState))))

    
(unless (fboundp 'jm_searchN_3) (defgeneric jm_searchN_3 (this p1 p2 p3)))
(defmethod jm_searchN_3 ((this PathFinder) _startPathFindingNode _endPathFindingNode _multipassState)
  (declare (ignorable this _startPathFindingNode _endPathFindingNode _multipassState))
  (let (_list _pathList)
  (declare (ignorable _list _pathList))
    (block jreturn
        (setf _list (jm_findPathEnd_3 this (slot-value _startPathFindingNode 'f_geographicMapCellPosition) (slot-value _endPathFindingNode 'f_geographicMapCellPosition) _multipassState))
        (if (null _list)
            (progn
            (return-from jreturn (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil)))))
        (setf _pathList (BasicArrayListD.jnew_0))
        (jm_add_1 _pathList _list)
        (setf (slot-value _multipassState 'f_iteration) 0)
        (setf (slot-value _multipassState 'f_step) 0)
        (return-from jreturn _pathList))))

    
(unless (fboundp 'jm_findPath_2) (defgeneric jm_findPath_2 (this p1 p2)))
(defmethod jm_findPath_2 ((this PathFinder) _start _target)
  (declare (ignorable this _start _target))
  (let (_discoveryCalculation _node _targetColumn _targetRow _sizeX _sizeY _row _column _startNode _geographicMapInterface _basicGeographicMapCellPositionFactory _allBinaryTiledLayer _targetNode _current _neighbor _neighborInfo _calculatedCost)
  (declare (ignorable _discoveryCalculation _node _targetColumn _targetRow _sizeX _sizeY _row _column _startNode _geographicMapInterface _basicGeographicMapCellPositionFactory _allBinaryTiledLayer _targetNode _current _neighbor _neighborInfo _calculatedCost))
    (block jreturn
        (jm_clear_0 (slot-value this 'f_openPriorityQueue))
        (jm_clear_0 (slot-value this 'f_closedSet))
        (setf _discoveryCalculation 0)
        (setf _node nil)
        (setf _targetColumn (jm_getColumn_0 _target))
        (setf _targetRow (jm_getRow_0 _target))
        (setf _sizeX (length (slot-value this 'f_costArray)))
        (setf _sizeY (length (aref (slot-value this 'f_costArray) 0)))
        (progn
            (setf _column 0)
            (block jbreak (loop while (< _column _sizeX) do
                (block jcontinue
            (progn
                (setf _row 0)
                (block jbreak (loop while (< _row _sizeY) do
                    (block jcontinue
                (setf _discoveryCalculation (JR.i64 (+ (jm_abs_1 (slot-value this 'f_mathUtil) (JR.i32 (- _column _targetColumn))) (jm_abs_1 (slot-value this 'f_mathUtil) (JR.i32 (- _row _targetRow))))))
                (setf _node (aref (aref (slot-value this 'f_costArray) _column) _row))
                (setf (slot-value (slot-value _node 'f_pathFindingNodeCostInfoP) 'f_totalCostP) 0)
                (setf (slot-value (slot-value _node 'f_pathFindingNodeCostInfoP) 'f_costToEndP) _discoveryCalculation))
                    (setf _row (JR.i32 (+ _row 1)))))))
                (setf _column (JR.i32 (+ _column 1))))))
        (setf _startNode (aref (aref (slot-value this 'f_costArray) (jm_getColumn_0 _start)) (jm_getRow_0 _start)))
        (jm_add_1 (slot-value this 'f_openPriorityQueue) _startNode)
        (setf _geographicMapInterface (slot-value this 'f_geographicMapInterface))
        (setf _basicGeographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf _targetNode (aref (aref (slot-value this 'f_costArray) (jm_getColumn_0 _target)) (jm_getRow_0 _target)))
        (setf _current nil)
        (block jbreak (loop
                (block jcontinue
            (setf _current (jm_poll_0 (slot-value this 'f_openPriorityQueue)))
            (jm_add_1 (slot-value this 'f_closedSet) _current)
            (if (jm_equals_1 _current _targetNode)
                (progn
                (return-from jreturn (jm_extractPath_2 this _start _current))))
            (setf _neighbor nil)
            (setf _neighborInfo nil)
            (setf _calculatedCost 0)
            (progn
                (setf _column (JR.i32 (- (jm_getColumn_0 (slot-value _current 'f_geographicMapCellPosition)) 1)))
                (block jbreak (loop while (< _column (JR.i32 (+ (jm_getColumn_0 (slot-value _current 'f_geographicMapCellPosition)) 2))) do
                    (block jcontinue
                (progn
                    (setf _row (JR.i32 (- (jm_getRow_0 (slot-value _current 'f_geographicMapCellPosition)) 1)))
                    (block jbreak (loop while (< _row (JR.i32 (+ (jm_getRow_0 (slot-value _current 'f_geographicMapCellPosition)) 2))) do
                        (block jcontinue
                    (if (and (and (and (and (> _column 0) (> _row 0)) (< _column (jm_getColumns_0 _allBinaryTiledLayer))) (< _row (jm_getRows_0 _allBinaryTiledLayer))) (jm_isOnMap_1 _geographicMapInterface (jm_getAt_2 _basicGeographicMapCellPositionFactory _column _row)))
                        (progn
                        (setf _neighbor (aref (aref (slot-value this 'f_costArray) _column) _row))
                        (if (jm_contains_1 (slot-value this 'f_closedSet) _neighbor)
                            (progn
                            (return-from jcontinue)))
                        (setf _neighborInfo (slot-value _neighbor 'f_pathFindingNodeCostInfoP))
                        (setf _calculatedCost (JR.i64 (+ (JR.i64 (+ (slot-value _neighborInfo 'f_costToEndP) (slot-value _neighborInfo 'f_costFromStartP))) (slot-value (slot-value _current 'f_pathFindingNodeCostInfoP) 'f_totalCostP))))
                        (if (or (< _calculatedCost (slot-value _neighborInfo 'f_totalCostP)) (not (jm_contains_1 (slot-value this 'f_openPriorityQueue) _neighbor)))
                            (progn
                            (setf (slot-value _neighborInfo 'f_totalCostP) _calculatedCost)
                            (setf (slot-value _neighbor 'f_parent) _current)
                            (if (not (jm_contains_1 (slot-value this 'f_openPriorityQueue) _neighbor))
                                (progn
                                (if (jm_isOfFourDirections_2 _geographicMapInterface (slot-value _current 'f_geographicMapCellPosition) (slot-value _neighbor 'f_geographicMapCellPosition))
                                    (progn
                                    (jm_add_1 (slot-value this 'f_openPriorityQueue) _neighbor))))))))))
                        (setf _row (JR.i32 (+ _row 1)))))))
                    (setf _column (JR.i32 (+ _column 1)))))))
                (unless (not (jm_isEmpty_0 (slot-value this 'f_openPriorityQueue))) (return-from jbreak))))
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_findPathStart_3) (defgeneric jm_findPathStart_3 (this p1 p2 p3)))
(defmethod jm_findPathStart_3 ((this PathFinder) _start _target _multipassState)
  (declare (ignorable this _start _target _multipassState))
  (let (_discoveryCalculation _node _targetColumn _targetRow _sizeX _sizeY _row _column _startNode)
  (declare (ignorable _discoveryCalculation _node _targetColumn _targetRow _sizeX _sizeY _row _column _startNode))
    (block jreturn
        (jm_clear_0 (slot-value this 'f_openPriorityQueue))
        (jm_clear_0 (slot-value this 'f_closedSet))
        (setf _discoveryCalculation 0)
        (setf _node nil)
        (setf _targetColumn (jm_getColumn_0 _target))
        (setf _targetRow (jm_getRow_0 _target))
        (setf _sizeX (length (slot-value this 'f_costArray)))
        (setf _sizeY (length (aref (slot-value this 'f_costArray) 0)))
        (progn
            (setf _column 0)
            (block jbreak (loop while (< _column _sizeX) do
                (block jcontinue
            (progn
                (setf _row 0)
                (block jbreak (loop while (< _row _sizeY) do
                    (block jcontinue
                (setf _discoveryCalculation (JR.i64 (+ (jm_abs_1 (slot-value this 'f_mathUtil) (JR.i32 (- _column _targetColumn))) (jm_abs_1 (slot-value this 'f_mathUtil) (JR.i32 (- _row _targetRow))))))
                (setf _node (aref (aref (slot-value this 'f_costArray) _column) _row))
                (setf (slot-value (slot-value _node 'f_pathFindingNodeCostInfoP) 'f_totalCostP) 0)
                (setf (slot-value (slot-value _node 'f_pathFindingNodeCostInfoP) 'f_costToEndP) _discoveryCalculation))
                    (setf _row (JR.i32 (+ _row 1)))))))
                (setf _column (JR.i32 (+ _column 1))))))
        (setf _startNode (aref (aref (slot-value this 'f_costArray) (jm_getColumn_0 _start)) (jm_getRow_0 _start)))
        (jm_add_1 (slot-value this 'f_openPriorityQueue) _startNode)
        (setf (slot-value _multipassState 'f_step) (JR.i32 (+ (slot-value _multipassState 'f_step) 1))))))

    
(unless (fboundp 'jm_findPathEnd_3) (defgeneric jm_findPathEnd_3 (this p1 p2 p3)))
(defmethod jm_findPathEnd_3 ((this PathFinder) _start _target _multipassState)
  (declare (ignorable this _start _target _multipassState))
  (let (_geographicMapInterface _basicGeographicMapCellPositionFactory _allBinaryTiledLayer _targetNode _current _total _neighbor _neighborInfo _calculatedCost _row _column)
  (declare (ignorable _geographicMapInterface _basicGeographicMapCellPositionFactory _allBinaryTiledLayer _targetNode _current _total _neighbor _neighborInfo _calculatedCost _row _column))
    (block jreturn
        (setf _geographicMapInterface (slot-value this 'f_geographicMapInterface))
        (setf _basicGeographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf _targetNode (aref (aref (slot-value this 'f_costArray) (jm_getColumn_0 _target)) (jm_getRow_0 _target)))
        (setf _current nil)
        (setf _total 0)
        (block jbreak (loop
                (block jcontinue
            (setf _current (jm_poll_0 (slot-value this 'f_openPriorityQueue)))
            (jm_add_1 (slot-value this 'f_closedSet) _current)
            (if (jm_equals_1 _current _targetNode)
                (progn
                (return-from jreturn (jm_extractPath_2 this _start _current))))
            (setf _neighbor nil)
            (setf _neighborInfo nil)
            (setf _calculatedCost 0)
            (progn
                (setf _column (JR.i32 (- (jm_getColumn_0 (slot-value _current 'f_geographicMapCellPosition)) 1)))
                (block jbreak (loop while (< _column (JR.i32 (+ (jm_getColumn_0 (slot-value _current 'f_geographicMapCellPosition)) 2))) do
                    (block jcontinue
                (progn
                    (setf _row (JR.i32 (- (jm_getRow_0 (slot-value _current 'f_geographicMapCellPosition)) 1)))
                    (block jbreak (loop while (< _row (JR.i32 (+ (jm_getRow_0 (slot-value _current 'f_geographicMapCellPosition)) 2))) do
                        (block jcontinue
                    (if (and (and (and (and (> _column 0) (> _row 0)) (< _column (jm_getColumns_0 _allBinaryTiledLayer))) (< _row (jm_getRows_0 _allBinaryTiledLayer))) (jm_isOnMap_1 _geographicMapInterface (jm_getAt_2 _basicGeographicMapCellPositionFactory _column _row)))
                        (progn
                        (setf _neighbor (aref (aref (slot-value this 'f_costArray) _column) _row))
                        (if (jm_contains_1 (slot-value this 'f_closedSet) _neighbor)
                            (progn
                            (return-from jcontinue)))
                        (setf _neighborInfo (slot-value _neighbor 'f_pathFindingNodeCostInfoP))
                        (setf _calculatedCost (JR.i64 (+ (JR.i64 (+ (slot-value _neighborInfo 'f_costToEndP) (slot-value _neighborInfo 'f_costFromStartP))) (slot-value (slot-value _current 'f_pathFindingNodeCostInfoP) 'f_totalCostP))))
                        (if (or (< _calculatedCost (slot-value _neighborInfo 'f_totalCostP)) (not (jm_contains_1 (slot-value this 'f_openPriorityQueue) _neighbor)))
                            (progn
                            (setf (slot-value _neighborInfo 'f_totalCostP) _calculatedCost)
                            (setf (slot-value _neighbor 'f_parent) _current)
                            (if (not (jm_contains_1 (slot-value this 'f_openPriorityQueue) _neighbor))
                                (progn
                                (if (jm_isOfFourDirections_2 _geographicMapInterface (slot-value _current 'f_geographicMapCellPosition) (slot-value _neighbor 'f_geographicMapCellPosition))
                                    (progn
                                    (jm_add_1 (slot-value this 'f_openPriorityQueue) _neighbor))))))))))
                        (setf _row (JR.i32 (+ _row 1)))))))
                    (setf _column (JR.i32 (+ _column 1))))))
            (setf _total (JR.i32 (+ _total 1)))
            (if (> _total 10)
                (progn
                (return-from jreturn (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil))))))
                (unless (not (jm_isEmpty_0 (slot-value this 'f_openPriorityQueue))) (return-from jbreak))))
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_extractPath_2) (defgeneric jm_extractPath_2 (this p1 p2)))
(defmethod jm_extractPath_2 ((this PathFinder) _start _current)
  (declare (ignorable this _start _current))
  (let (_path)
  (declare (ignorable _path))
    (block jreturn
        (setf _path (BasicArrayListD.jnew_0))
        (block jbreak (loop while (not (eq (slot-value _current 'f_parent) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))) do
                (block jcontinue
            (jm_add_1 _path (slot-value _current 'f_geographicMapCellPosition))
            (setf _current (slot-value _current 'f_parent)))))
        (jm_add_1 _path _start)
        (jm_reverse_1 (slot-value this 'f_basicArrayListUtil) _path)
        (return-from jreturn _path))))
(JR.inheritStatics "PathFinder" "GeographicPathFinderBase")


(JR.classPackage "PathFinder" "org.allbinary.media.graphics.geography.pathfinding")

