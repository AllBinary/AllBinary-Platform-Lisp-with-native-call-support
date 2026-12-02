;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass PathFindingNodeCostInfoFactoryBase (JObject)
  ())

(defvar PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE :jnone)
(defun PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE ()
  (when (eq PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE :jnone) (setf PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (PathFindingNodeCostInfoFactoryBase.jnew_0)))
  PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE)
(defun (setf PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE) (value) (setf PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE value))

(defun PathFindingNodeCostInfoFactoryBase.jnew_0 ()
  (let ((this (make-instance 'PathFindingNodeCostInfoFactoryBase)))
    (PathFindingNodeCostInfoFactoryBase.jinit_0 this)
    this))

(defun PathFindingNodeCostInfoFactoryBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_create_5) (defgeneric jm_create_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_create_5 ((this PathFindingNodeCostInfoFactoryBase) _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd)
  (declare (ignorable this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition _costFromStart _costToEnd))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getTotalCost_3) (defgeneric jm_getTotalCost_3 (this p1 p2 p3)))
(defmethod jm_getTotalCost_3 ((this PathFindingNodeCostInfoFactoryBase) _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition)
  (declare (ignorable this _geographicMapInterface _comingFromGeographicMapCellPosition _geographicMapCellPosition))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "PathFindingNodeCostInfoFactoryBase" "PathFindingNodeCostInfoFactoryBaseInterface")


(JR.classPackage "PathFindingNodeCostInfoFactoryBase" "org.allbinary.media.graphics.geography.pathfinding")

