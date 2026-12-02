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

(defclass PathFindingInfoFactory (BasePathFindingInfoFactory)
  ((f_MAX_DIRECTIONS :initform 0)
   (f_pathFindingInfo :initform nil)
   (f_basicGeographicMapGraph :initform nil)
   (f_basicGeographicMapPathFinder :initform nil)
   (f_pathFinderGraphVisitorFactoryInterface :initform nil)))

(defvar PathFindingInfoFactory.jcell_instance :jnone)
(defun PathFindingInfoFactory.jstatic_instance ()
  (when (eq PathFindingInfoFactory.jcell_instance :jnone) (setf PathFindingInfoFactory.jcell_instance nil))
  PathFindingInfoFactory.jcell_instance)
(defun (setf PathFindingInfoFactory.jstatic_instance) (value) (setf PathFindingInfoFactory.jcell_instance value))

    
(defun PathFindingInfoFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PathFindingInfoFactory.jstatic_instance)))))

    
(defun PathFindingInfoFactory.jm_initMax_1 (_max)
  (declare (ignorable _max))
  (let ()
    (block jreturn
        (setf (PathFindingInfoFactory.jstatic_instance) (PathFindingInfoFactory.jnew_2 (SimplePathFinderGraphVisitorFactory.jnew_3 1 1 (Integer.jstatic_MAX_VALUE)) _max)))))

    
(defun PathFindingInfoFactory.jnew_2 (_pathFinderGraphVisitorFactoryInterface _max)
  (declare (ignorable _pathFinderGraphVisitorFactoryInterface _max))
  (let ((this (make-instance 'PathFindingInfoFactory)))
    (PathFindingInfoFactory.jinit_2 this _pathFinderGraphVisitorFactoryInterface _max)
    this))

(defun PathFindingInfoFactory.jinit_2 (this _pathFinderGraphVisitorFactoryInterface _max)
  (declare (ignorable this _pathFinderGraphVisitorFactoryInterface _max))
  (JR.superInit "BasePathFindingInfoFactory" 0 this)
    (setf (slot-value this 'f_MAX_DIRECTIONS) 4)
    
    
    
    
  (let (_commonStrings)
  (declare (ignorable _commonStrings))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (PreLogUtil.jm_put_3 "Using Dynamic Path Finding" this (slot-value _commonStrings 'f_GET_INSTANCE))
        (setf (slot-value this 'f_basicGeographicMapPathFinder) (BasicGeographicMapPathFinder.jnew_1 _max))
        (setf (slot-value this 'f_pathFindingInfo) (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactory.jnew_1 _max) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (setf (slot-value this 'f_basicGeographicMapGraph) (BasicGeographicMapGraph.jnew_1 (jm_getPathFindingNodeCostInfoFactoryInterface_0 (slot-value this 'f_pathFindingInfo))))
        (setf (slot-value this 'f_pathFinderGraphVisitorFactoryInterface) _pathFinderGraphVisitorFactoryInterface)))
  this)

    
(unless (fboundp 'jm_getInstancePathFindingInfo_2) (defgeneric jm_getInstancePathFindingInfo_2 (this p1 p2)))
(defmethod jm_getInstancePathFindingInfo_2 ((this PathFindingInfoFactory) _geographicMapInterface _mapArray)
  (declare (ignorable this _geographicMapInterface _mapArray))
  (let (_pathFindingInfo)
  (declare (ignorable _pathFindingInfo))
    (block jreturn
        (setf _pathFindingInfo (PathFindingInfo.jnew_3 (jm_getPathFindingNodeCostInfoFactoryInterface_0 (slot-value this 'f_pathFindingInfo)) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (jm_init_0 (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0))
        (jm_init_3 this _geographicMapInterface _pathFindingInfo _mapArray)
        (jm_init_3 (slot-value this 'f_basicGeographicMapPathFinder) _geographicMapInterface (slot-value this 'f_basicGeographicMapGraph) (jm_getInstance_1 (slot-value this 'f_pathFinderGraphVisitorFactoryInterface) _geographicMapInterface))
        (jm_setPathFinder_1 _pathFindingInfo (slot-value this 'f_basicGeographicMapPathFinder))
        (return-from jreturn _pathFindingInfo))))

    
(unless (fboundp 'jm_init_3) (defgeneric jm_init_3 (this p1 p2 p3)))
(defmethod jm_init_3 ((this PathFindingInfoFactory) _geographicMapInterface _pathFindingInfo _mapArray)
  (declare (ignorable this _geographicMapInterface _pathFindingInfo _mapArray))
  (let ()
    (block jreturn
        (call-next-method this _geographicMapInterface _pathFindingInfo _mapArray)
        (jm_buildPathFindingNodes_3 this _geographicMapInterface _pathFindingInfo _mapArray))))

    
(unless (fboundp 'jm_buildPathFindingNodesForCellPosition_4) (defgeneric jm_buildPathFindingNodesForCellPosition_4 (this p1 p2 p3 p4)))
(defmethod jm_buildPathFindingNodesForCellPosition_4 ((this PathFindingInfoFactory) _geographicMapInterface _pathFindingInfo _mapArray _cellPosition)
  (declare (ignorable this _geographicMapInterface _pathFindingInfo _mapArray _cellPosition))
  (let (_geographicMapCellPositionFactory _cellTypeId _geographicMapCellType _raceTrackGeographicMapCellType _allBinaryTiledLayer _pathFindingNodeCostInfoFactoryInterface _basicGeographicMapUtil _row _column _goingToGeographicMapCellPosition _costFromStart _costToEnd _index)
  (declare (ignorable _geographicMapCellPositionFactory _cellTypeId _geographicMapCellType _raceTrackGeographicMapCellType _allBinaryTiledLayer _pathFindingNodeCostInfoFactoryInterface _basicGeographicMapUtil _row _column _goingToGeographicMapCellPosition _costFromStart _costToEnd _index))
    (block jreturn
        (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
        (setf _cellTypeId (aref (aref _mapArray (jm_getRow_0 _cellPosition)) (jm_getColumn_0 _cellPosition)))
        (setf _geographicMapCellType (jm_get_1 (GeographicMapCellTypeFactory.jm_getInstance_0) (jm_getCellTypeFromMapCellTypeInt_1 _geographicMapInterface _cellTypeId)))
        (setf _raceTrackGeographicMapCellType _geographicMapCellType)
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf _pathFindingNodeCostInfoFactoryInterface (jm_getPathFindingNodeCostInfoFactoryInterface_0 _pathFindingInfo))
        (setf _basicGeographicMapUtil (BasicGeographicMapUtil.jm_getInstance_0))
        (setf _row 0)
        (setf _column 0)
        (setf _goingToGeographicMapCellPosition nil)
        (setf _costFromStart 0)
        (setf _costToEnd 0)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (slot-value this 'f_MAX_DIRECTIONS)) do
                (block jcontinue
            (setf _row (jm_getBorderingRow_2 _basicGeographicMapUtil _index _cellPosition))
            (setf _column (jm_getBorderingColumn_2 _basicGeographicMapUtil _index _cellPosition))
            (if (and (and (and (< _row (jm_getRows_0 _allBinaryTiledLayer)) (< _column (jm_getColumns_0 _allBinaryTiledLayer))) (>= _row 0)) (>= _column 0))
                (progn
                (setf _goingToGeographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory _column _row))
                (setf _costFromStart (jm_getTravelCost_0 _raceTrackGeographicMapCellType))
                (setf _costToEnd _costFromStart)
                (jm_create_5 _pathFindingNodeCostInfoFactoryInterface _geographicMapInterface _goingToGeographicMapCellPosition _cellPosition _costFromStart _costToEnd))))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_buildPathFindingNodes_3) (defgeneric jm_buildPathFindingNodes_3 (this p1 p2 p3)))
(defmethod jm_buildPathFindingNodes_3 ((this PathFindingInfoFactory) _geographicMapInterface _pathFindingInfo _mapArray)
  (declare (ignorable this _geographicMapInterface _pathFindingInfo _mapArray))
  (let (_geographicMapCellPositionFactory _allBinaryTiledLayer _totalColumns _totalRows _row _column)
  (declare (ignorable _geographicMapCellPositionFactory _allBinaryTiledLayer _totalColumns _totalRows _row _column))
    (block jreturn
        (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf _totalColumns (jm_getColumns_0 _allBinaryTiledLayer))
        (setf _totalRows (jm_getRows_0 _allBinaryTiledLayer))
        (progn
            (setf _column 0)
            (block jbreak (loop while (< _column _totalColumns) do
                (block jcontinue
            (progn
                (setf _row 0)
                (block jbreak (loop while (< _row _totalRows) do
                    (block jcontinue
                (jm_buildPathFindingNodesForCellPosition_4 this _geographicMapInterface _pathFindingInfo _mapArray (jm_getAt_2 _geographicMapCellPositionFactory _column _row)))
                    (setf _row (JR.i32 (+ _row 1)))))))
                (setf _column (JR.i32 (+ _column 1)))))))))
(JR.inheritStatics "PathFindingInfoFactory" "BasePathFindingInfoFactory")


(JR.classPackage "PathFindingInfoFactory" "org.allbinary.game.media.graphics.geography.map.racetrack")

