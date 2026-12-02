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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WaypointPathRunnableBase (JObject)
  ((f_layerDistanceUtil :initform nil)
   (f_pathFindingLayer :initform nil)
   (f_targetPathFindingLayer :initform nil)
   (f_priorityP :initform 0)
   (f_runningP :initform nil)))

(defun WaypointPathRunnableBase.jnew_0 ()
  (let ((this (make-instance 'WaypointPathRunnableBase)))
    (WaypointPathRunnableBase.jinit_0 this)
    this))

(defun WaypointPathRunnableBase.jinit_0 (this)
    (setf (slot-value this 'f_layerDistanceUtil) (LayerDistanceUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pathFindingLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (setf (slot-value this 'f_targetPathFindingLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (setf (slot-value this 'f_priorityP) (Integer.jstatic_MAX_VALUE))
    
  this)

    
(unless (fboundp 'jm_isRunning_0) (defgeneric jm_isRunning_0 (this)))
(defmethod jm_isRunning_0 ((this WaypointPathRunnableBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_runningP)))))

    
(unless (fboundp 'jm_setRunning_1) (defgeneric jm_setRunning_1 (this p1)))
(defmethod jm_setRunning_1 ((this WaypointPathRunnableBase) _isRunning)
  (declare (ignorable this _isRunning))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_runningP) _isRunning))))

    
(unless (fboundp 'jm_setThread_1) (defgeneric jm_setThread_1 (this p1)))
(defmethod jm_setThread_1 ((this WaypointPathRunnableBase) _thread)
  (declare (ignorable this _thread))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setTargetLayer_1) (defgeneric jm_setTargetLayer_1 (this p1)))
(defmethod jm_setTargetLayer_1 ((this WaypointPathRunnableBase) _waypointLayer)
  (declare (ignorable this _waypointLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_targetPathFindingLayer) _waypointLayer)
        (jm_setPriority_0 this))))

    
(unless (fboundp 'jm_setPriority_0) (defgeneric jm_setPriority_0 (this)))
(defmethod jm_setPriority_0 ((this WaypointPathRunnableBase))
  (declare (ignorable this))
  (let (_pathFindingLayer _targetLayer _distance _distanceCategory)
  (declare (ignorable _pathFindingLayer _targetLayer _distance _distanceCategory))
    (block jreturn
        (setf _pathFindingLayer (slot-value this 'f_pathFindingLayer))
        (setf _targetLayer (slot-value this 'f_targetPathFindingLayer))
        (if (not (null _targetLayer))
            (progn
            (setf _distance (jm_getDistance_2 (slot-value this 'f_layerDistanceUtil) _targetLayer _pathFindingLayer))
            (setf _distanceCategory (JR.idiv _distance 70))
            (setf (slot-value this 'f_priorityP) _distanceCategory))))))

    
(unless (fboundp 'jm_getTargetLayer_0) (defgeneric jm_getTargetLayer_0 (this)))
(defmethod jm_getTargetLayer_0 ((this WaypointPathRunnableBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_targetPathFindingLayer)))))

    
(unless (fboundp 'jm_setUnitLayer_1) (defgeneric jm_setUnitLayer_1 (this p1)))
(defmethod jm_setUnitLayer_1 ((this WaypointPathRunnableBase) _unitLayer)
  (declare (ignorable this _unitLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_pathFindingLayer) _unitLayer))))

    
(unless (fboundp 'jm_getPriority_0) (defgeneric jm_getPriority_0 (this)))
(defmethod jm_getPriority_0 ((this WaypointPathRunnableBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_priorityP)))))

    
(unless (fboundp 'jm_isDone_0) (defgeneric jm_isDone_0 (this)))
(defmethod jm_isDone_0 ((this WaypointPathRunnableBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this WaypointPathRunnableBase))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this WaypointPathRunnableBase))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "WaypointPathRunnableBase" "RunnableInterface")
(JR.inheritStatics "WaypointPathRunnableBase" "PriorityRunnable")


(JR.classPackage "WaypointPathRunnableBase" "org.allbinary.game.layer")

