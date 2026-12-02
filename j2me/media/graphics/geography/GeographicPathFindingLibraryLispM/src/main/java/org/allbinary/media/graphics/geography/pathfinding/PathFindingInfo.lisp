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

(defclass PathFindingInfo (JObject)
  ((f_pathFinder :initform nil)
   (f_startPathFindingNodeList :initform nil)
   (f_endPathFindingNodeList :initform nil)
   (f_pathFindingNodeCostInfoFactoryInterface :initform nil)))

(defvar PathFindingInfo.jcell_NULL_PATH_FINDING_INFO :jnone)
(defun PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO ()
  (when (eq PathFindingInfo.jcell_NULL_PATH_FINDING_INFO :jnone) (setf PathFindingInfo.jcell_NULL_PATH_FINDING_INFO (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))
  PathFindingInfo.jcell_NULL_PATH_FINDING_INFO)
(defun (setf PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO) (value) (setf PathFindingInfo.jcell_NULL_PATH_FINDING_INFO value))

    
(defun PathFindingInfo.jnew_3 (_pathFindingNodeCostInfoFactoryInterface _startPathFindingNodeList _endPathFindingNodeList)
  (declare (ignorable _pathFindingNodeCostInfoFactoryInterface _startPathFindingNodeList _endPathFindingNodeList))
  (let ((this (make-instance 'PathFindingInfo)))
    (PathFindingInfo.jinit_3 this _pathFindingNodeCostInfoFactoryInterface _startPathFindingNodeList _endPathFindingNodeList)
    this))

(defun PathFindingInfo.jinit_3 (this _pathFindingNodeCostInfoFactoryInterface _startPathFindingNodeList _endPathFindingNodeList)
  (declare (ignorable this _pathFindingNodeCostInfoFactoryInterface _startPathFindingNodeList _endPathFindingNodeList))
    (setf (slot-value this 'f_pathFinder) (GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE))
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_pathFindingNodeCostInfoFactoryInterface) _pathFindingNodeCostInfoFactoryInterface)
        (setf (slot-value this 'f_startPathFindingNodeList) _startPathFindingNodeList)
        (setf (slot-value this 'f_endPathFindingNodeList) _endPathFindingNodeList)))
  this)

    
(unless (fboundp 'jm_getStartPathFindingNodeList_0) (defgeneric jm_getStartPathFindingNodeList_0 (this)))
(defmethod jm_getStartPathFindingNodeList_0 ((this PathFindingInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_startPathFindingNodeList)))))

    
(unless (fboundp 'jm_getEndPathFindingNodeList_0) (defgeneric jm_getEndPathFindingNodeList_0 (this)))
(defmethod jm_getEndPathFindingNodeList_0 ((this PathFindingInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_endPathFindingNodeList)))))

    
(unless (fboundp 'jm_getPathFinder_0) (defgeneric jm_getPathFinder_0 (this)))
(defmethod jm_getPathFinder_0 ((this PathFindingInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_pathFinder)))))

    
(unless (fboundp 'jm_addStartPathFindingNode_1) (defgeneric jm_addStartPathFindingNode_1 (this p1)))
(defmethod jm_addStartPathFindingNode_1 ((this PathFindingInfo) _startPathFindingNode)
  (declare (ignorable this _startPathFindingNode))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_startPathFindingNodeList) _startPathFindingNode))))

    
(unless (fboundp 'jm_addEndPathFindingNode_1) (defgeneric jm_addEndPathFindingNode_1 (this p1)))
(defmethod jm_addEndPathFindingNode_1 ((this PathFindingInfo) _endPathFindingNode)
  (declare (ignorable this _endPathFindingNode))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_endPathFindingNodeList) _endPathFindingNode))))

    
(unless (fboundp 'jm_setPathFinder_1) (defgeneric jm_setPathFinder_1 (this p1)))
(defmethod jm_setPathFinder_1 ((this PathFindingInfo) _pathFinder)
  (declare (ignorable this _pathFinder))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_pathFinder) _pathFinder))))

    
(unless (fboundp 'jm_getPathFindingNodeCostInfoFactoryInterface_0) (defgeneric jm_getPathFindingNodeCostInfoFactoryInterface_0 (this)))
(defmethod jm_getPathFindingNodeCostInfoFactoryInterface_0 ((this PathFindingInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_pathFindingNodeCostInfoFactoryInterface)))))
(JR.inheritStatics "PathFindingInfo" "PathFindingInfoInterface")


(JR.classPackage "PathFindingInfo" "org.allbinary.media.graphics.geography.pathfinding")

