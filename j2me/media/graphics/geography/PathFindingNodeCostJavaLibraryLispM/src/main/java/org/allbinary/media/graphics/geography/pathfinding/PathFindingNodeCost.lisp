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

(defclass PathFindingNodeCost (PathFindingNode)
  ((f_commonSeps :initform nil)
   (f_pathFindingNodeCostInfoP :initform nil)))

(defvar PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY :jnone)
(defun PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY ()
  (when (eq PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY :jnone) (setf PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY (JR.newArray nil 0 0)))
  PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY)
(defun (setf PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY) (value) (setf PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY value))

    
(defun PathFindingNodeCost.jnew_3 (_parent _geographicMapCellPosition _pathFindingNodeCostInfo)
  (declare (ignorable _parent _geographicMapCellPosition _pathFindingNodeCostInfo))
  (let ((this (make-instance 'PathFindingNodeCost)))
    (PathFindingNodeCost.jinit_3 this _parent _geographicMapCellPosition _pathFindingNodeCostInfo)
    this))

(defun PathFindingNodeCost.jinit_3 (this _parent _geographicMapCellPosition _pathFindingNodeCostInfo)
  (declare (ignorable this _parent _geographicMapCellPosition _pathFindingNodeCostInfo))
  (let ()
    (block jreturn
        (progn (JR.superInit "PathFindingNode" 2 this _parent _geographicMapCellPosition)
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
     nil)
        (setf (slot-value this 'f_pathFindingNodeCostInfoP) _pathFindingNodeCostInfo)
        (if (null (slot-value this 'f_geographicMapCellPosition))
            (progn
            (JR.throw (JR.newException "Exception" "No GeographicMapCellPosition"))))
        (if (null (jm_getPathFindingNodeCostInfo_0 this))
            (progn
            (JR.throw (JR.newException "Exception" "No PathFindingNodeCostInfo"))))))
  this)

    
(unless (fboundp 'jm_getPathFindingNodeCostInfo_0) (defgeneric jm_getPathFindingNodeCostInfo_0 (this)))
(defmethod jm_getPathFindingNodeCostInfo_0 ((this PathFindingNodeCost))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_pathFindingNodeCostInfoP)))))

    
(unless (fboundp 'jm_setPathFindingNodeCostInfo_1) (defgeneric jm_setPathFindingNodeCostInfo_1 (this p1)))
(defmethod jm_setPathFindingNodeCostInfo_1 ((this PathFindingNodeCost) _pathFindingNodeCostInfo)
  (declare (ignorable this _pathFindingNodeCostInfo))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_pathFindingNodeCostInfoP) _pathFindingNodeCostInfo))))

    
(unless (fboundp 'jm_compareTo_1) (defgeneric jm_compareTo_1 (this p1)))
(defmethod jm_compareTo_1 ((this PathFindingNodeCost) _pathFindingNodeCost)
  (declare (ignorable this _pathFindingNodeCost))
  (let ()
    (block jreturn
        (return-from jreturn (jm_compareTo_1 (slot-value this 'f_pathFindingNodeCostInfoP) (slot-value _pathFindingNodeCost 'f_pathFindingNodeCostInfoP))))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this PathFindingNodeCost))
  (declare (ignorable this))
  (let (_stringBuffer _pathFindingNode)
  (declare (ignorable _stringBuffer _pathFindingNode))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (JR.className this))
        (jm_append_1 _stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))
        (jm_append_1 _stringBuffer (jm_toString_0 (jm_getPathFindingNodeCostInfo_0 this)))
        (jm_append_1 _stringBuffer " Path: ")
        (jm_append_1 _stringBuffer (JR.toString (slot-value this 'f_geographicMapCellPosition)))
        (setf _pathFindingNode (slot-value this 'f_parent))
        (block jbreak (loop while (not (null _pathFindingNode)) do
                (block jcontinue
            (jm_append_1 _stringBuffer (JR.toString (slot-value _pathFindingNode 'f_geographicMapCellPosition)))
            (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
            (setf _pathFindingNode (slot-value _pathFindingNode 'f_parent)))))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))
(JR.inheritStatics "PathFindingNodeCost" "PathFindingNode")
(JR.inheritStatics "PathFindingNodeCost" "Comparable")


(JR.classPackage "PathFindingNodeCost" "org.allbinary.media.graphics.geography.pathfinding")

