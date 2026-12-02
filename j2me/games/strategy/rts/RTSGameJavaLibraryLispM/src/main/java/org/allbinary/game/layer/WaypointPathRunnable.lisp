;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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

(defclass WaypointPathRunnable (WaypointPathRunnableBase)
  ((f_logUtil :initform nil)))

    
(defun WaypointPathRunnable.jnew_0 ()
  (let ((this (make-instance 'WaypointPathRunnable)))
    (WaypointPathRunnable.jinit_0 this)
    this))

(defun WaypointPathRunnable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "WaypointPathRunnableBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this WaypointPathRunnable))
  (declare (ignorable this))
  (let (_waypointBehavior _geographicMapCellPosition _commonStrings)
  (declare (ignorable _waypointBehavior _geographicMapCellPosition _commonStrings))
    (block jreturn
        (handler-case (progn
            (jm_start_1 (jm_getWaypointRunnableLogHelper_0 (slot-value this 'f_pathFindingLayer)) (slot-value this 'f_pathFindingLayer))
            (setf _waypointBehavior (jm_getWaypointBehavior_0 (slot-value this 'f_pathFindingLayer)))
            (setf _geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (slot-value this 'f_pathFindingLayer)))
            (if (null _geographicMapCellPosition)
                (progn
                (JR.throw (JR.newException "Exception" "Should never be running here"))))
            (jm_setWaypointPathsList_1 _waypointBehavior (jm_getPathsListRunnable_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 (slot-value this 'f_targetPathFindingLayer))) _geographicMapCellPosition))
            (jm_end_1 (jm_getWaypointRunnableLogHelper_0 (slot-value this 'f_pathFindingLayer)) (slot-value this 'f_pathFindingLayer))
            (Thread.jm_sleep_1 (JR.i64 (+ 15 (JR.i32 (* (slot-value this 'f_priorityP) 2))))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_RUN) _e)
            (jm_setRunning_1 this nil)))))))

    
(unless (fboundp 'jm_isDone_0) (defgeneric jm_isDone_0 (this)))
(defmethod jm_isDone_0 ((this WaypointPathRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))
(JR.inheritStatics "WaypointPathRunnable" "WaypointPathRunnableBase")


(JR.classPackage "WaypointPathRunnable" "org.allbinary.game.layer")

