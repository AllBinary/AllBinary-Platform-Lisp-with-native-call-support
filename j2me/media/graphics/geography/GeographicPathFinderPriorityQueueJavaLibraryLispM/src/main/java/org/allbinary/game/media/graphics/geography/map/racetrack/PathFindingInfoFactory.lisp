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

;1.4.2
(defclass PathFindingInfoFactory (BasePathFindingInfoFactory)
  ((f_pathFindingInfo :initform nil)
   (f_pathFinder :initform nil)))

(defvar PathFindingInfoFactory.jcell_instance :jnone)
(defun PathFindingInfoFactory.jstatic_instance ()
  (when (eq PathFindingInfoFactory.jcell_instance :jnone) (setf PathFindingInfoFactory.jcell_instance (PathFindingInfoFactory.jnew_0)))
  PathFindingInfoFactory.jcell_instance)
(defun (setf PathFindingInfoFactory.jstatic_instance) (value) (setf PathFindingInfoFactory.jcell_instance value))

(defvar PathFindingInfoFactory.jcell_MAX :jnone)
(defun PathFindingInfoFactory.jstatic_MAX ()
  (when (eq PathFindingInfoFactory.jcell_MAX :jnone) (setf PathFindingInfoFactory.jcell_MAX 32768))
  PathFindingInfoFactory.jcell_MAX)
(defun (setf PathFindingInfoFactory.jstatic_MAX) (value) (setf PathFindingInfoFactory.jcell_MAX value))

    
(defun PathFindingInfoFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PathFindingInfoFactory.jstatic_instance)))))

    
(defun PathFindingInfoFactory.jm_initMax_1 (_max)
  (declare (ignorable _max))
  (let ()
    (block jreturn
        (setf (PathFindingInfoFactory.jstatic_MAX) _max))))

    
(defun PathFindingInfoFactory.jnew_0 ()
  (let ((this (make-instance 'PathFindingInfoFactory)))
    (PathFindingInfoFactory.jinit_0 this)
    this))

(defun PathFindingInfoFactory.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasePathFindingInfoFactory" 0 this)
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_pathFindingInfo) (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactory.jnew_1 (PathFindingInfoFactory.jstatic_MAX)) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (setf (slot-value this 'f_pathFinder) (PathFinder.jnew_0))))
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
        (jm_init_1 (slot-value this 'f_pathFinder) _geographicMapInterface)
        (jm_setPathFinder_1 _pathFindingInfo (slot-value this 'f_pathFinder))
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
  (let ()
    (block jreturn nil)))

    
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

