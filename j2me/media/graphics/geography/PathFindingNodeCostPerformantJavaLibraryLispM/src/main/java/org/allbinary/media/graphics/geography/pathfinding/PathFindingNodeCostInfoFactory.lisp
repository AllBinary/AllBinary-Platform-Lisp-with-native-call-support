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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathFindingNodeCostInfoFactory (PathFindingNodeCostInfoFactoryBase)
  ())

    
(defun PathFindingNodeCostInfoFactory.jnew_1 (_max)
  (declare (ignorable _max))
  (let ((this (make-instance 'PathFindingNodeCostInfoFactory)))
    (PathFindingNodeCostInfoFactory.jinit_1 this _max)
    this))

(defun PathFindingNodeCostInfoFactory.jinit_1 (this _max)
  (declare (ignorable this _max))
  (JR.superInit "PathFindingNodeCostInfoFactoryBase" 0 this)
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_create_5) (defgeneric jm_create_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_create_5 ((this PathFindingNodeCostInfoFactory) _geographicMapInterface _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
  (declare (ignorable this _geographicMapInterface _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getTotalCost_3) (defgeneric jm_getTotalCost_3 (this p1 p2 p3)))
(defmethod jm_getTotalCost_3 ((this PathFindingNodeCostInfoFactory) _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition)
  (declare (ignorable this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition))
  (let (_geographicMapCellType _geographicMapCellType2 _raceTrackGeographicMapCellType _raceTrackGeographicMapCellType2)
  (declare (ignorable _geographicMapCellType _geographicMapCellType2 _raceTrackGeographicMapCellType _raceTrackGeographicMapCellType2))
    (block jreturn
        (setf _geographicMapCellType (jm_getCellTypeAt_1 _geographicMapInterface _comingFromGeographicMapCellPosition))
        (setf _geographicMapCellType2 (jm_getCellTypeAt_1 _geographicMapInterface _geographicMapCellPosition))
        (setf _raceTrackGeographicMapCellType _geographicMapCellType)
        (setf _raceTrackGeographicMapCellType2 _geographicMapCellType2)
        (return-from jreturn (JR.i64 (+ (jm_getTravelCost_0 _raceTrackGeographicMapCellType) (jm_getTravelCost_0 _raceTrackGeographicMapCellType2)))))))
(JR.inheritStatics "PathFindingNodeCostInfoFactory" "PathFindingNodeCostInfoFactoryBase")


(JR.classPackage "PathFindingNodeCostInfoFactory" "org.allbinary.media.graphics.geography.pathfinding")

