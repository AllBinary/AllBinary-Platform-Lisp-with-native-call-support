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
;;;; package org.allbinary.game.input.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AssignWaypointsUtil (JObject)
  ((f_logUtil :initform nil)
   (f_WAYPOINT_EVENT :initform nil)))

(defvar AssignWaypointsUtil.jcell_instance :jnone)
(defun AssignWaypointsUtil.jstatic_instance ()
  (when (eq AssignWaypointsUtil.jcell_instance :jnone) (setf AssignWaypointsUtil.jcell_instance (AssignWaypointsUtil.jnew_0)))
  AssignWaypointsUtil.jcell_instance)
(defun (setf AssignWaypointsUtil.jstatic_instance) (value) (setf AssignWaypointsUtil.jcell_instance value))

(defun AssignWaypointsUtil.jnew_0 ()
  (let ((this (make-instance 'AssignWaypointsUtil)))
    (AssignWaypointsUtil.jinit_0 this)
    this))

(defun AssignWaypointsUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_WAYPOINT_EVENT) (RTSLayerEvent.jnew_1 (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)))
  this)

    
(defun AssignWaypointsUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (AssignWaypointsUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_set_2) (defgeneric jm_set_2 (this p1 p2)))
(defmethod jm_set_2 ((this AssignWaypointsUtil) _unitLayer _ownerAdvancedRTSGameLayer)
  (declare (ignorable this _unitLayer _ownerAdvancedRTSGameLayer))
  (let (_list _unitWaypointBehavior _ownedWaypointLayer _index _waypointLayer _commonStrings)
  (declare (ignorable _list _unitWaypointBehavior _ownedWaypointLayer _index _waypointLayer _commonStrings))
    (block jreturn
        (handler-case (progn
            (setf _list (jm_getOwnedWaypointList_0 (jm_getWaypointBehavior_0 _ownerAdvancedRTSGameLayer)))
            (setf _unitWaypointBehavior (jm_getWaypointBehavior_0 _unitLayer))
            (progn
                (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _ownedWaypointLayer (jm_get_1 _list _index))
                (jm_setRtsLayer_1 (slot-value this 'f_WAYPOINT_EVENT) _ownedWaypointLayer)
                (jm_onWaypointEvent_1 _unitWaypointBehavior (slot-value this 'f_WAYPOINT_EVENT)))
                    (setf _index (JR.i32 (- _index 1))))))
            (setf _waypointLayer (jm_getWaypointLayer_0 (PrimaryWaypointHelper.jm_getInstance_0)))
            (if (not (eq _waypointLayer (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)))
                (progn
                (jm_setRtsLayer_1 (slot-value this 'f_WAYPOINT_EVENT) _waypointLayer)
                (jm_onWaypointEvent_1 _unitWaypointBehavior (slot-value this 'f_WAYPOINT_EVENT)))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this "set" _e)))))))


(JR.classPackage "AssignWaypointsUtil" "org.allbinary.game.input.form")

