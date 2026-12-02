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

(defclass WaypointBehaviorBase (JObject)
  ((f_ownedWaypointList :initform nil)
   (f_waypointOverridesAttacking :initform nil)
   (f_waypoint :initform nil)
   (f_steeringVisitorList :initform nil)))

    
(defun WaypointBehaviorBase.jnew_0 ()
  (let ((this (make-instance 'WaypointBehaviorBase)))
    (WaypointBehaviorBase.jinit_0 this)
    this))

(defun WaypointBehaviorBase.jinit_0 (this)
  (declare (ignorable this))
    
    (setf (slot-value this 'f_waypointOverridesAttacking) t)
    (setf (slot-value this 'f_waypoint) (WaypointBase.jstatic_NULL_WAYPOINT_BASE))
    (setf (slot-value this 'f_steeringVisitorList) (BasicArrayListD.jnew_0))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_ownedWaypointList) (BasicArrayListS.jnew_1 1))))
  this)

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.className this)))))

    
(unless (fboundp 'jm_isRunning_0) (defgeneric jm_isRunning_0 (this)))
(defmethod jm_isRunning_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_processTick_1) (defgeneric jm_processTick_1 (this p1)))
(defmethod jm_processTick_1 ((this WaypointBehaviorBase) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getOwnedWaypointList_0) (defgeneric jm_getOwnedWaypointList_0 (this)))
(defmethod jm_getOwnedWaypointList_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_ownedWaypointList)))))

    
(unless (fboundp 'jm_getWaypoint_0) (defgeneric jm_getWaypoint_0 (this)))
(defmethod jm_getWaypoint_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypoint)))))

    
(unless (fboundp 'jm_setWaypoint_1) (defgeneric jm_setWaypoint_1 (this p1)))
(defmethod jm_setWaypoint_1 ((this WaypointBehaviorBase) _waypoint)
  (declare (ignorable this _waypoint))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_waypoint) _waypoint))))

    
(unless (fboundp 'jm_getSteeringVisitorList_0) (defgeneric jm_getSteeringVisitorList_0 (this)))
(defmethod jm_getSteeringVisitorList_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_steeringVisitorList)))))

    
(unless (fboundp 'jm_getMovementLogicAsString_0) (defgeneric jm_getMovementLogicAsString_0 (this)))
(defmethod jm_getMovementLogicAsString_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isInSensorRange_2) (defgeneric jm_isInSensorRange_2 (this p1 p2)))
(defmethod jm_isInSensorRange_2 ((this WaypointBehaviorBase) _layerInterface _targetDistance)
  (declare (ignorable this _layerInterface _targetDistance))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentTargetLayerInterface_0) (defgeneric jm_getCurrentTargetLayerInterface_0 (this)))
(defmethod jm_getCurrentTargetLayerInterface_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentTargetingStateString_0) (defgeneric jm_getCurrentTargetingStateString_0 (this)))
(defmethod jm_getCurrentTargetingStateString_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isTrackingWaypoint_0) (defgeneric jm_isTrackingWaypoint_0 (this)))
(defmethod jm_isTrackingWaypoint_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentPathGeographicMapCellPosition_0) (defgeneric jm_getCurrentPathGeographicMapCellPosition_0 (this)))
(defmethod jm_getCurrentPathGeographicMapCellPosition_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellHistory_0) (defgeneric jm_getCurrentGeographicMapCellHistory_0 (this)))
(defmethod jm_getCurrentGeographicMapCellHistory_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isWaypointOverridesAttacking_0) (defgeneric jm_isWaypointOverridesAttacking_0 (this)))
(defmethod jm_isWaypointOverridesAttacking_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypointOverridesAttacking)))))

    
(unless (fboundp 'jm_getNextUnvisitedPathGeographicMapCellPosition_0) (defgeneric jm_getNextUnvisitedPathGeographicMapCellPosition_0 (this)))
(defmethod jm_getNextUnvisitedPathGeographicMapCellPosition_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_needToMove_0) (defgeneric jm_needToMove_0 (this)))
(defmethod jm_needToMove_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setWaypointPathsList_1) (defgeneric jm_setWaypointPathsList_1 (this p1)))
(defmethod jm_setWaypointPathsList_1 ((this WaypointBehaviorBase) _waypointPathsList)
  (declare (ignorable this _waypointPathsList))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWaypointPathsList_0) (defgeneric jm_getWaypointPathsList_0 (this)))
(defmethod jm_getWaypointPathsList_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setTarget_1) (defgeneric jm_setTarget_1 (this p1)))
(defmethod jm_setTarget_1 ((this WaypointBehaviorBase) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setTargetWithDistance_2) (defgeneric jm_setTargetWithDistance_2 (this p1 p2)))
(defmethod jm_setTargetWithDistance_2 ((this WaypointBehaviorBase) _layerInterface _anotherTargetDistance)
  (declare (ignorable this _layerInterface _anotherTargetDistance))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_clearTarget_0) (defgeneric jm_clearTarget_0 (this)))
(defmethod jm_clearTarget_0 ((this WaypointBehaviorBase))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_updatePathOnTargetMove_1) (defgeneric jm_updatePathOnTargetMove_1 (this p1)))
(defmethod jm_updatePathOnTargetMove_1 ((this WaypointBehaviorBase) _reason)
  (declare (ignorable this _reason))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "WaypointBehaviorBase" "TickableInterface")


(JR.classPackage "WaypointBehaviorBase" "org.allbinary.game.layer")

