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

(defclass PathFindingNodeCostInfoData (JObject)
  ((f_MAX_TOTAL_COST :initform 0)
   (f_MAX_NODE_COST :initform 0)))

(defvar PathFindingNodeCostInfoData.jcell_instance :jnone)
(defun PathFindingNodeCostInfoData.jstatic_instance ()
  (when (eq PathFindingNodeCostInfoData.jcell_instance :jnone) (setf PathFindingNodeCostInfoData.jcell_instance (PathFindingNodeCostInfoData.jnew_0)))
  PathFindingNodeCostInfoData.jcell_instance)
(defun (setf PathFindingNodeCostInfoData.jstatic_instance) (value) (setf PathFindingNodeCostInfoData.jcell_instance value))

    
(defun PathFindingNodeCostInfoData.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PathFindingNodeCostInfoData.jstatic_instance)))))

    
(defun PathFindingNodeCostInfoData.jnew_0 ()
  (let ((this (make-instance 'PathFindingNodeCostInfoData)))
    (PathFindingNodeCostInfoData.jinit_0 this)
    this))

(defun PathFindingNodeCostInfoData.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_MAX_TOTAL_COST) (Integer.jstatic_MAX_VALUE))
    (setf (slot-value this 'f_MAX_NODE_COST) (JR.idiv (Integer.jstatic_MAX_VALUE) 10000))
  (let ()
    (block jreturn nil))
  this)


(JR.classPackage "PathFindingNodeCostInfoData" "org.allbinary.media.graphics.geography.pathfinding")

