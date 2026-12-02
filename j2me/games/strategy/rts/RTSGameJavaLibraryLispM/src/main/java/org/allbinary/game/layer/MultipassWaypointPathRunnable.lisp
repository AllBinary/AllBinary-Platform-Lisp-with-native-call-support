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

(defclass MultipassWaypointPathRunnable (WaypointPathRunnableBase)
  ((f_logUtil :initform nil)
   (f_basicArrayListUtil :initform nil)
   (f_multipassState :initform nil)
   (f_done :initform nil)
   (f_list :initform nil)
   (f_pathFindingInfo :initform nil)
   (f_FIRST_RUNNABLE :initform nil)
   (f_SECOND_RUNNABLE :initform nil)
   (f_END_RUNNABLE :initform nil)
   (f_ALREADY_ENDED_RUNNABLE :initform nil)
   (f_currentPassRunnable :initform nil)))

(defclass MultipassWaypointPathRunnable_FirstRunnable (ARunnable)
  ((f_multipassWaypointPathRunnable :initform nil)))

        
(defun MultipassWaypointPathRunnable_FirstRunnable.jnew_1 (_multipassWaypointPathRunnable)
  (declare (ignorable _multipassWaypointPathRunnable))
  (let ((this (make-instance 'MultipassWaypointPathRunnable_FirstRunnable)))
    (MultipassWaypointPathRunnable_FirstRunnable.jinit_1 this _multipassWaypointPathRunnable)
    this))

(defun MultipassWaypointPathRunnable_FirstRunnable.jinit_1 (this _multipassWaypointPathRunnable)
  (declare (ignorable this _multipassWaypointPathRunnable))
  (JR.superInit "ARunnable" 0 this)
        
  (let ()
    (block jreturn
            (setf (slot-value this 'f_multipassWaypointPathRunnable) _multipassWaypointPathRunnable)))
  this)

        
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this MultipassWaypointPathRunnable_FirstRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_processFirstRunnable_0 (slot-value this 'f_multipassWaypointPathRunnable)))))
(JR.inheritStatics "MultipassWaypointPathRunnable_FirstRunnable" "ARunnable")


;    private boolean first = true;
(defclass MultipassWaypointPathRunnable_SecondRunnable (ARunnable)
  ((f_multipassWaypointPathRunnable :initform nil)))

        
(defun MultipassWaypointPathRunnable_SecondRunnable.jnew_1 (_multipassWaypointPathRunnable)
  (declare (ignorable _multipassWaypointPathRunnable))
  (let ((this (make-instance 'MultipassWaypointPathRunnable_SecondRunnable)))
    (MultipassWaypointPathRunnable_SecondRunnable.jinit_1 this _multipassWaypointPathRunnable)
    this))

(defun MultipassWaypointPathRunnable_SecondRunnable.jinit_1 (this _multipassWaypointPathRunnable)
  (declare (ignorable this _multipassWaypointPathRunnable))
  (JR.superInit "ARunnable" 0 this)
        
  (let ()
    (block jreturn
            (setf (slot-value this 'f_multipassWaypointPathRunnable) _multipassWaypointPathRunnable)))
  this)

        
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this MultipassWaypointPathRunnable_SecondRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_processSecondRunnable_0 (slot-value this 'f_multipassWaypointPathRunnable)))))
(JR.inheritStatics "MultipassWaypointPathRunnable_SecondRunnable" "ARunnable")


(defclass MultipassWaypointPathRunnable_EndRunnable (ARunnable)
  ((f_multipassWaypointPathRunnable :initform nil)))

        
(defun MultipassWaypointPathRunnable_EndRunnable.jnew_1 (_multipassWaypointPathRunnable)
  (declare (ignorable _multipassWaypointPathRunnable))
  (let ((this (make-instance 'MultipassWaypointPathRunnable_EndRunnable)))
    (MultipassWaypointPathRunnable_EndRunnable.jinit_1 this _multipassWaypointPathRunnable)
    this))

(defun MultipassWaypointPathRunnable_EndRunnable.jinit_1 (this _multipassWaypointPathRunnable)
  (declare (ignorable this _multipassWaypointPathRunnable))
  (JR.superInit "ARunnable" 0 this)
        
  (let ()
    (block jreturn
            (setf (slot-value this 'f_multipassWaypointPathRunnable) _multipassWaypointPathRunnable)))
  this)

        
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this MultipassWaypointPathRunnable_EndRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (jm_processEndRunnable_0 (slot-value this 'f_multipassWaypointPathRunnable)))))
(JR.inheritStatics "MultipassWaypointPathRunnable_EndRunnable" "ARunnable")


    
(defun MultipassWaypointPathRunnable.jnew_0 ()
  (let ((this (make-instance 'MultipassWaypointPathRunnable)))
    (MultipassWaypointPathRunnable.jinit_0 this)
    this))

(defun MultipassWaypointPathRunnable.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "WaypointPathRunnableBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    (setf (slot-value this 'f_multipassState) (MultipassState.jnew_0))
    (setf (slot-value this 'f_done) nil)
    (setf (slot-value this 'f_list) (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil)))
    (setf (slot-value this 'f_pathFindingInfo) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
    (setf (slot-value this 'f_FIRST_RUNNABLE) (MultipassWaypointPathRunnable_FirstRunnable.jnew_1 this))
    (setf (slot-value this 'f_SECOND_RUNNABLE) (MultipassWaypointPathRunnable_SecondRunnable.jnew_1 this))
    (setf (slot-value this 'f_END_RUNNABLE) (MultipassWaypointPathRunnable_EndRunnable.jnew_1 this))
    (setf (slot-value this 'f_ALREADY_ENDED_RUNNABLE) (ARunnable.jnew_0))
    (setf (slot-value this 'f_currentPassRunnable) (slot-value this 'f_FIRST_RUNNABLE))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_setRunning_1) (defgeneric jm_setRunning_1 (this p1)))
(defmethod jm_setRunning_1 ((this MultipassWaypointPathRunnable) _isRunning)
  (declare (ignorable this _isRunning))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_runningP) _isRunning)
        (if (slot-value this 'f_runningP)
            (progn
            (jm_reset_0 this)
            (setf (slot-value this 'f_done) nil))))))

    
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this MultipassWaypointPathRunnable))
  (declare (ignorable this))
  (let (_logUtil _commonStrings)
  (declare (ignorable _logUtil _commonStrings))
    (block jreturn
        (setf _logUtil (LogUtil.jm_getInstance_0))
        (handler-case (progn
            (jm_run_0 (slot-value this 'f_currentPassRunnable)))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 _logUtil (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_RUN) _e)
            (jm_setRunning_1 this nil)))))))

    
(unless (fboundp 'jm_reset2_0) (defgeneric jm_reset2_0 (this)))
(defmethod jm_reset2_0 ((this MultipassWaypointPathRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value (slot-value this 'f_multipassState) 'f_step) 0)
        (setf (slot-value (slot-value this 'f_multipassState) 'f_iteration) 0)
        (setf (slot-value (slot-value this 'f_multipassState) 'f_iteration2) 0)
        (setf (slot-value this 'f_pathFindingInfo) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(unless (fboundp 'jm_finish_0) (defgeneric jm_finish_0 (this)))
(defmethod jm_finish_0 ((this MultipassWaypointPathRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_reset2_0 this)
        (setf (slot-value this 'f_currentPassRunnable) (slot-value this 'f_ALREADY_ENDED_RUNNABLE))
        (setf (slot-value this 'f_done) t))))

    
(unless (fboundp 'jm_isDone_0) (defgeneric jm_isDone_0 (this)))
(defmethod jm_isDone_0 ((this MultipassWaypointPathRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_done)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this MultipassWaypointPathRunnable))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_reset2_0 this)
        (setf (slot-value this 'f_currentPassRunnable) (slot-value this 'f_FIRST_RUNNABLE))
        (setf (slot-value this 'f_done) nil))))

    
(unless (fboundp 'jm_processFirstRunnable_0) (defgeneric jm_processFirstRunnable_0 (this)))
(defmethod jm_processFirstRunnable_0 ((this MultipassWaypointPathRunnable))
  (declare (ignorable this))
  (let (_geographicMapCellPosition _localPathFindingInfo _commonStrings)
  (declare (ignorable _geographicMapCellPosition _localPathFindingInfo _commonStrings))
    (block jreturn
        (handler-case (progn
            (jm_start_1 (jm_getWaypointRunnableLogHelper_0 (slot-value this 'f_pathFindingLayer)) (slot-value this 'f_pathFindingLayer))
            (jm_reset2_0 this)
            (setf _geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (slot-value this 'f_pathFindingLayer)))
            (if (null _geographicMapCellPosition)
                (progn
                (JR.throw (JR.newException "Exception" "Should never be running here"))))
            (setf (slot-value this 'f_pathFindingInfo) (jm_getPathFindingInfo_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 (slot-value this 'f_targetPathFindingLayer))) _geographicMapCellPosition))
            (setf _localPathFindingInfo (slot-value this 'f_pathFindingInfo))
            (setf (slot-value this 'f_list) (jm_getPathsList_3 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 (slot-value this 'f_targetPathFindingLayer))) _geographicMapCellPosition _localPathFindingInfo (slot-value this 'f_multipassState)))
            (if (not (eq (slot-value this 'f_list) (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil))))
                (progn
                (jm_run_0 (slot-value this 'f_END_RUNNABLE)))
                (progn
                (setf (slot-value this 'f_currentPassRunnable) (slot-value this 'f_SECOND_RUNNABLE)))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_RUN) _e)
            (jm_setRunning_1 this nil)
            (jm_finish_0 this)))))))

    
(unless (fboundp 'jm_processSecondRunnable_0) (defgeneric jm_processSecondRunnable_0 (this)))
(defmethod jm_processSecondRunnable_0 ((this MultipassWaypointPathRunnable))
  (declare (ignorable this))
  (let (_geographicMapCellPosition _localPathFindingInfo _commonStrings)
  (declare (ignorable _geographicMapCellPosition _localPathFindingInfo _commonStrings))
    (block jreturn
        (handler-case (progn
            (setf _geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (slot-value this 'f_pathFindingLayer)))
            (setf _localPathFindingInfo (slot-value this 'f_pathFindingInfo))
            (setf (slot-value this 'f_list) (jm_getPathsList_3 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 (slot-value this 'f_targetPathFindingLayer))) _geographicMapCellPosition _localPathFindingInfo (slot-value this 'f_multipassState)))
            (if (not (eq (slot-value this 'f_list) (jm_getImmutableInstance_0 (slot-value this 'f_basicArrayListUtil))))
                (progn
                (jm_run_0 (slot-value this 'f_END_RUNNABLE)))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_RUN) _e)
            (jm_setRunning_1 this nil)
            (jm_finish_0 this)))))))

    
(unless (fboundp 'jm_processEndRunnable_0) (defgeneric jm_processEndRunnable_0 (this)))
(defmethod jm_processEndRunnable_0 ((this MultipassWaypointPathRunnable))
  (declare (ignorable this))
  (let (_waypointBehavior _commonStrings)
  (declare (ignorable _waypointBehavior _commonStrings))
    (block jreturn
        (handler-case (progn
            (setf _waypointBehavior (jm_getWaypointBehavior_0 (slot-value this 'f_pathFindingLayer)))
            (jm_setWaypointPathsList_1 _waypointBehavior (slot-value this 'f_list))
            (jm_end_1 (jm_getWaypointRunnableLogHelper_0 (slot-value this 'f_pathFindingLayer)) (slot-value this 'f_pathFindingLayer)))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_RUN) _e)
            (jm_setRunning_1 this nil))))
        (jm_finish_0 this))))
(JR.inheritStatics "MultipassWaypointPathRunnable" "WaypointPathRunnableBase")


(JR.classPackage "MultipassWaypointPathRunnable" "org.allbinary.game.layer")

