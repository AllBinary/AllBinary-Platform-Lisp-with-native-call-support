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
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WaypointLayerInterface (JObject)
  ())

(defun WaypointLayerInterface.jnew_0 ()
  (let ((this (make-instance 'WaypointLayerInterface)))
    (WaypointLayerInterface.jinit_0 this)
    this))

(defun WaypointLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this WaypointLayerInterface) _geographicMapCellHistory _geographicMapCellPositionBasicArrayList)
  (declare (ignorable this _geographicMapCellHistory _geographicMapCellPositionBasicArrayList))
  (error (JR.newException "AbstractMethodError" "init")))

    
(unless (fboundp 'jm_getMoveOutOfBuildAreaPath_1) (defgeneric jm_getMoveOutOfBuildAreaPath_1 (this p1)))
(defmethod jm_getMoveOutOfBuildAreaPath_1 ((this WaypointLayerInterface) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (error (JR.newException "AbstractMethodError" "getMoveOutOfBuildAreaPath")))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_1) (defgeneric jm_setClosestGeographicMapCellHistory_1 (this p1)))
(defmethod jm_setClosestGeographicMapCellHistory_1 ((this WaypointLayerInterface) _pathsList)
  (declare (ignorable this _pathsList))
  (error (JR.newException "AbstractMethodError" "setClosestGeographicMapCellHistory")))

    
(unless (fboundp 'jm_teleportTo_1) (defgeneric jm_teleportTo_1 (this p1)))
(defmethod jm_teleportTo_1 ((this WaypointLayerInterface) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (error (JR.newException "AbstractMethodError" "teleportTo")))

    
(unless (fboundp 'jm_setLoad_1) (defgeneric jm_setLoad_1 (this p1)))
(defmethod jm_setLoad_1 ((this WaypointLayerInterface) _resource)
  (declare (ignorable this _resource))
  (error (JR.newException "AbstractMethodError" "setLoad")))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getSurroundingGeographicMapCellPositionList")))

    
(unless (fboundp 'jm_isSelected_0) (defgeneric jm_isSelected_0 (this)))
(defmethod jm_isSelected_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "isSelected")))

    
(unless (fboundp 'jm_shouldAddWaypointFromBuilding_0) (defgeneric jm_shouldAddWaypointFromBuilding_0 (this)))
(defmethod jm_shouldAddWaypointFromBuilding_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "shouldAddWaypointFromBuilding")))

    
(unless (fboundp 'jm_isShowMoreCaptionStates_0) (defgeneric jm_isShowMoreCaptionStates_0 (this)))
(defmethod jm_isShowMoreCaptionStates_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "isShowMoreCaptionStates")))

    
(unless (fboundp 'jm_trackTo_1) (defgeneric jm_trackTo_1 (this p1)))
(defmethod jm_trackTo_1 ((this WaypointLayerInterface) _reason)
  (declare (ignorable this _reason))
  (error (JR.newException "AbstractMethodError" "trackTo")))

    
(unless (fboundp 'jm_trackToDXY_2) (defgeneric jm_trackToDXY_2 (this p1 p2)))
(defmethod jm_trackToDXY_2 ((this WaypointLayerInterface) _dx _dy)
  (declare (ignorable this _dx _dy))
  (error (JR.newException "AbstractMethodError" "trackToDXY")))

    
(unless (fboundp 'jm_buildingChase_2) (defgeneric jm_buildingChase_2 (this p1 p2)))
(defmethod jm_buildingChase_2 ((this WaypointLayerInterface) _allbinaryLayer _cellPosition)
  (declare (ignorable this _allbinaryLayer _cellPosition))
  (error (JR.newException "AbstractMethodError" "buildingChase")))

    
(unless (fboundp 'jm_getTrackingEvent_0) (defgeneric jm_getTrackingEvent_0 (this)))
(defmethod jm_getTrackingEvent_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getTrackingEvent")))

    
(unless (fboundp 'jm_allStop_0) (defgeneric jm_allStop_0 (this)))
(defmethod jm_allStop_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "allStop")))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "isWaypointListEmptyOrOnlyTargets")))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(defmethod jm_getCurrentGeographicMapCellPosition_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getCurrentGeographicMapCellPosition")))

    
(unless (fboundp 'jm_getTopLeftGeographicMapCellPosition_0) (defgeneric jm_getTopLeftGeographicMapCellPosition_0 (this)))
(defmethod jm_getTopLeftGeographicMapCellPosition_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getTopLeftGeographicMapCellPosition")))

    
(unless (fboundp 'jm_getCaptionAnimationHelper_0) (defgeneric jm_getCaptionAnimationHelper_0 (this)))
(defmethod jm_getCaptionAnimationHelper_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getCaptionAnimationHelper")))

    
(unless (fboundp 'jm_getWaypointBehavior_0) (defgeneric jm_getWaypointBehavior_0 (this)))
(defmethod jm_getWaypointBehavior_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getWaypointBehavior")))

    
(unless (fboundp 'jm_getWaypointLogHelper_0) (defgeneric jm_getWaypointLogHelper_0 (this)))
(defmethod jm_getWaypointLogHelper_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getWaypointLogHelper")))

    
(unless (fboundp 'jm_getWaypoint2LogHelper_0) (defgeneric jm_getWaypoint2LogHelper_0 (this)))
(defmethod jm_getWaypoint2LogHelper_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getWaypoint2LogHelper")))

    
(unless (fboundp 'jm_getWaypointRunnableLogHelper_0) (defgeneric jm_getWaypointRunnableLogHelper_0 (this)))
(defmethod jm_getWaypointRunnableLogHelper_0 ((this WaypointLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getWaypointRunnableLogHelper")))


(JR.classPackage "WaypointLayerInterface" "org.allbinary.game.layer.waypoint")

