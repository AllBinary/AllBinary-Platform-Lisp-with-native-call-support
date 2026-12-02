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

(defclass PathFindingNodeCostInfoFactoryInterface (JObject)
  ())

(defun PathFindingNodeCostInfoFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'PathFindingNodeCostInfoFactoryInterface)))
    (PathFindingNodeCostInfoFactoryInterface.jinit_0 this)
    this))

(defun PathFindingNodeCostInfoFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_4) (defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(defmethod jm_getInstance_4 ((this PathFindingNodeCostInfoFactoryInterface) _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
  (declare (ignorable this _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd))
  (error (JR.newException "AbstractMethodError" "getInstance")))

    
(unless (fboundp 'jm_getInstance_2) (defgeneric jm_getInstance_2 (this p1 p2)))
(defmethod jm_getInstance_2 ((this PathFindingNodeCostInfoFactoryInterface) _comingFromGeographicMapCellPosition _geographicMapCellPosition)
  (declare (ignorable this _comingFromGeographicMapCellPosition _geographicMapCellPosition))
  (error (JR.newException "AbstractMethodError" "getInstance")))

    
(unless (fboundp 'jm_getTotalCost_2) (defgeneric jm_getTotalCost_2 (this p1 p2)))
(defmethod jm_getTotalCost_2 ((this PathFindingNodeCostInfoFactoryInterface) _comingFromGeographicMapCellPosition _geographicMapCellPosition)
  (declare (ignorable this _comingFromGeographicMapCellPosition _geographicMapCellPosition))
  (error (JR.newException "AbstractMethodError" "getTotalCost")))
(JR.inheritStatics "PathFindingNodeCostInfoFactoryInterface" "PathFindingNodeCostInfoFactoryBaseInterface")


(JR.classPackage "PathFindingNodeCostInfoFactoryInterface" "org.allbinary.media.graphics.geography.pathfinding")

