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
  ((f_pathFindingNodeCostInfoAdjacencyList :initform nil)))

    
(defun PathFindingNodeCostInfoFactory.jnew_1 (_max)
  (declare (ignorable _max))
  (let ((this (make-instance 'PathFindingNodeCostInfoFactory)))
    (PathFindingNodeCostInfoFactory.jinit_1 this _max)
    this))

(defun PathFindingNodeCostInfoFactory.jinit_1 (this _max)
  (declare (ignorable this _max))
  (JR.superInit "PathFindingNodeCostInfoFactoryBase" 0 this)
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_pathFindingNodeCostInfoAdjacencyList) (JR.newArray nil _max _max))))
  this)

    
(unless (fboundp 'jm_create_5) (defgeneric jm_create_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_create_5 ((this PathFindingNodeCostInfoFactory) _geographicMapInterface _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
  (declare (ignorable this _geographicMapInterface _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd))
  (let ()
    (block jreturn
        (jm_getInstance_4 this _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd))))

    
(unless (fboundp 'jm_getInstance_4) (defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(defmethod jm_getInstance_4 ((this PathFindingNodeCostInfoFactory) _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
  (declare (ignorable this _goingToGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd))
  (let (_pathFindingNodeCostInfo)
  (declare (ignorable _pathFindingNodeCostInfo))
    (block jreturn
        (setf _pathFindingNodeCostInfo (jm_getInstance_2 this _goingToGeographicMapCellPosition _geographicMapCellPosition))
        (if (null _pathFindingNodeCostInfo)
            (progn
            (setf _pathFindingNodeCostInfo (PathFindingNodeCostInfo.jnew_2 _costFromStart _costToEnd))
            (jm_setCalculatedTotalCost_0 _pathFindingNodeCostInfo)
            (setf (aref (aref (slot-value this 'f_pathFindingNodeCostInfoAdjacencyList) (jm_getId_0 _geographicMapCellPosition)) (jm_getId_0 _goingToGeographicMapCellPosition)) _pathFindingNodeCostInfo))
            (progn
            (jm_setCostFromStart_1 _pathFindingNodeCostInfo _costFromStart)
            (jm_setCostToEnd_1 _pathFindingNodeCostInfo _costToEnd)
            (jm_setCalculatedTotalCost_0 _pathFindingNodeCostInfo)))
        (return-from jreturn _pathFindingNodeCostInfo))))

    
(unless (fboundp 'jm_getInstance_2) (defgeneric jm_getInstance_2 (this p1 p2)))
(defmethod jm_getInstance_2 ((this PathFindingNodeCostInfoFactory) _goingToFromGeographicMapCellPosition _geographicMapCellPosition)
  (declare (ignorable this _goingToFromGeographicMapCellPosition _geographicMapCellPosition))
  (let ()
    (block jreturn
        (return-from jreturn (aref (aref (slot-value this 'f_pathFindingNodeCostInfoAdjacencyList) (jm_getId_0 _geographicMapCellPosition)) (jm_getId_0 _goingToFromGeographicMapCellPosition))))))

    
(unless (fboundp 'jm_getTotalCost_3) (defgeneric jm_getTotalCost_3 (this p1 p2 p3)))
(defmethod jm_getTotalCost_3 ((this PathFindingNodeCostInfoFactory) _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition)
  (declare (ignorable this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (jm_getInstance_2 this _comingFromGeographicMapCellPosition _geographicMapCellPosition) 'f_totalCostP)))))
(JR.inheritStatics "PathFindingNodeCostInfoFactory" "PathFindingNodeCostInfoFactoryBase")


(JR.classPackage "PathFindingNodeCostInfoFactory" "org.allbinary.media.graphics.geography.pathfinding")

