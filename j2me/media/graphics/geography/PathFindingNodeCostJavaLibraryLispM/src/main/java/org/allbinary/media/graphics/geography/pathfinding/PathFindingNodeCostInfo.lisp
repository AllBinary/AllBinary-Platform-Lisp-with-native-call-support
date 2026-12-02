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

(defclass PathFindingNodeCostInfo (JObject)
  ((f_pathFindingNodeCostInfoData :initform nil)
   (f_costFromStartP :initform 0)
   (f_costToEndP :initform 0)
   (f_totalCostP :initform 0)))

    
(defun PathFindingNodeCostInfo.jnew_2 (_costFromStart _costToGoal)
  (declare (ignorable _costFromStart _costToGoal))
  (let ((this (make-instance 'PathFindingNodeCostInfo)))
    (PathFindingNodeCostInfo.jinit_2 this _costFromStart _costToGoal)
    this))

(defun PathFindingNodeCostInfo.jinit_2 (this _costFromStart _costToGoal)
  (declare (ignorable this _costFromStart _costToGoal))
    (setf (slot-value this 'f_pathFindingNodeCostInfoData) (PathFindingNodeCostInfoData.jm_getInstance_0))
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_costFromStartP) _costFromStart)
        (setf (slot-value this 'f_costToEndP) _costToGoal)
        (jm_setCalculatedTotalCost_0 this)))
  this)

    
(unless (fboundp 'jm_setCostToEnd_1) (defgeneric jm_setCostToEnd_1 (this p1)))
(defmethod jm_setCostToEnd_1 ((this PathFindingNodeCostInfo) _costToEnd)
  (declare (ignorable this _costToEnd))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_costToEndP) _costToEnd))))

    
(unless (fboundp 'jm_setTotalCost_1) (defgeneric jm_setTotalCost_1 (this p1)))
(defmethod jm_setTotalCost_1 ((this PathFindingNodeCostInfo) _totalCost)
  (declare (ignorable this _totalCost))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_totalCostP) _totalCost))))

    
(unless (fboundp 'jm_setCalculatedTotalCost_0) (defgeneric jm_setCalculatedTotalCost_0 (this)))
(defmethod jm_setCalculatedTotalCost_0 ((this PathFindingNodeCostInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_totalCostP) (JR.i64 (+ (slot-value this 'f_costFromStartP) (slot-value this 'f_costToEndP))))
        (if (> (slot-value this 'f_totalCostP) (slot-value (slot-value this 'f_pathFindingNodeCostInfoData) 'f_MAX_NODE_COST))
            (progn
            (JR.throw (JR.newException "Exception" "Max Cost Exceeded")))))))

    
(unless (fboundp 'jm_setCostFromStart_1) (defgeneric jm_setCostFromStart_1 (this p1)))
(defmethod jm_setCostFromStart_1 ((this PathFindingNodeCostInfo) _cost)
  (declare (ignorable this _cost))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_costFromStartP) _cost))))

    
(unless (fboundp 'jm_addCostFromStart_1) (defgeneric jm_addCostFromStart_1 (this p1)))
(defmethod jm_addCostFromStart_1 ((this PathFindingNodeCostInfo) _cost)
  (declare (ignorable this _cost))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_costFromStartP) (JR.i64 (+ (slot-value this 'f_costFromStartP) _cost))))))

    
(unless (fboundp 'jm_compareTo_1) (defgeneric jm_compareTo_1 (this p1)))
(defmethod jm_compareTo_1 ((this PathFindingNodeCostInfo) _pathFindingNodeCostInfo)
  (declare (ignorable this _pathFindingNodeCostInfo))
  (let ()
    (block jreturn
        (if (< (slot-value this 'f_totalCostP) (slot-value _pathFindingNodeCostInfo 'f_totalCostP))
            (progn
            (return-from jreturn (JR.i32 (- 1))))
            (if (> (slot-value this 'f_totalCostP) (slot-value _pathFindingNodeCostInfo 'f_totalCostP))
            (progn
            (return-from jreturn 1))))
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this PathFindingNodeCostInfo))
  (declare (ignorable this))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (JR.className this))
        (jm_append_1 _stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))
        (jm_append_1 _stringBuffer "CostFromStart: ")
        (jm_appendlong_1 _stringBuffer (slot-value this 'f_costFromStartP))
        (jm_append_1 _stringBuffer " CostToEnd: ")
        (jm_appendlong_1 _stringBuffer (slot-value this 'f_costToEndP))
        (jm_append_1 _stringBuffer " TotalCost: ")
        (jm_appendlong_1 _stringBuffer (slot-value this 'f_totalCostP))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))
(JR.inheritStatics "PathFindingNodeCostInfo" "Comparable")


(JR.classPackage "PathFindingNodeCostInfo" "org.allbinary.media.graphics.geography.pathfinding")

