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

(defclass PathFindingNodeCostInfoFactoryBaseInterface (JObject)
  ())

(defun PathFindingNodeCostInfoFactoryBaseInterface.jnew_0 ()
  (let ((this (make-instance 'PathFindingNodeCostInfoFactoryBaseInterface)))
    (PathFindingNodeCostInfoFactoryBaseInterface.jinit_0 this)
    this))

(defun PathFindingNodeCostInfoFactoryBaseInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_create_5) (defgeneric jm_create_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_create_5 ((this PathFindingNodeCostInfoFactoryBaseInterface) _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
  (declare (ignorable this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd))
  (error (JR.newException "AbstractMethodError" "create")))

    
(unless (fboundp 'jm_getTotalCost_3) (defgeneric jm_getTotalCost_3 (this p1 p2 p3)))
(defmethod jm_getTotalCost_3 ((this PathFindingNodeCostInfoFactoryBaseInterface) _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition)
  (declare (ignorable this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition))
  (error (JR.newException "AbstractMethodError" "getTotalCost")))


(JR.classPackage "PathFindingNodeCostInfoFactoryBaseInterface" "org.allbinary.media.graphics.geography.pathfinding")

