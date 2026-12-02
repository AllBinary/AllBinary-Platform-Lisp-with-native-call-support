;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass NullPathFindingLayer (JObject)
  ())

(defvar NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER :jnone)
(defun NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER ()
  (when (eq NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER :jnone) (setf NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER (NullPathFindingLayer.jnew_0)))
  NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER)
(defun (setf NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER) (value) (setf NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER value))

(defun NullPathFindingLayer.jnew_0 ()
  (let ((this (make-instance 'NullPathFindingLayer)))
    (NullPathFindingLayer.jinit_0 this)
    this))

(defun NullPathFindingLayer.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getEndGeographicMapCellPositionList_0) (defgeneric jm_getEndGeographicMapCellPositionList_0 (this)))
(defmethod jm_getEndGeographicMapCellPositionList_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_shouldHandleStartSameAsEnd_0) (defgeneric jm_shouldHandleStartSameAsEnd_0 (this)))
(defmethod jm_shouldHandleStartSameAsEnd_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionArea_0) (defgeneric jm_getGeographicMapCellPositionArea_0 (this)))
(defmethod jm_getGeographicMapCellPositionArea_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHudPaintable_0) (defgeneric jm_getHudPaintable_0 (this)))
(defmethod jm_getHudPaintable_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_handleCost_1) (defgeneric jm_handleCost_1 (this p1)))
(defmethod jm_handleCost_1 ((this NullPathFindingLayer) _ownerLayer)
  (declare (ignorable this _ownerLayer))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getParentLayer_0) (defgeneric jm_getParentLayer_0 (this)))
(defmethod jm_getParentLayer_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRTSLayer2LogHelper_0) (defgeneric jm_getRTSLayer2LogHelper_0 (this)))
(defmethod jm_getRTSLayer2LogHelper_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setTarget_1) (defgeneric jm_setTarget_1 (this p1)))
(defmethod jm_setTarget_1 ((this NullPathFindingLayer) _targetGameLayer)
  (declare (ignorable this _targetGameLayer))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_init_2) (defgeneric jm_init_2 (this p1 p2)))
(defmethod jm_init_2 ((this NullPathFindingLayer) _geographicMapCellHistory _geographicMapCellPositionBasicArrayList)
  (declare (ignorable this _geographicMapCellHistory _geographicMapCellPositionBasicArrayList))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getMoveOutOfBuildAreaPath_1) (defgeneric jm_getMoveOutOfBuildAreaPath_1 (this p1)))
(defmethod jm_getMoveOutOfBuildAreaPath_1 ((this NullPathFindingLayer) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_1) (defgeneric jm_setClosestGeographicMapCellHistory_1 (this p1)))
(defmethod jm_setClosestGeographicMapCellHistory_1 ((this NullPathFindingLayer) _pathsList)
  (declare (ignorable this _pathsList))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_teleportTo_1) (defgeneric jm_teleportTo_1 (this p1)))
(defmethod jm_teleportTo_1 ((this NullPathFindingLayer) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setLoad_1) (defgeneric jm_setLoad_1 (this p1)))
(defmethod jm_setLoad_1 ((this NullPathFindingLayer) _resource)
  (declare (ignorable this _resource))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isSelected_0) (defgeneric jm_isSelected_0 (this)))
(defmethod jm_isSelected_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_shouldAddWaypointFromBuilding_0) (defgeneric jm_shouldAddWaypointFromBuilding_0 (this)))
(defmethod jm_shouldAddWaypointFromBuilding_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isShowMoreCaptionStates_0) (defgeneric jm_isShowMoreCaptionStates_0 (this)))
(defmethod jm_isShowMoreCaptionStates_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_trackTo_1) (defgeneric jm_trackTo_1 (this p1)))
(defmethod jm_trackTo_1 ((this NullPathFindingLayer) _reason)
  (declare (ignorable this _reason))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_trackToDXY_2) (defgeneric jm_trackToDXY_2 (this p1 p2)))
(defmethod jm_trackToDXY_2 ((this NullPathFindingLayer) _dx _dy)
  (declare (ignorable this _dx _dy))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_buildingChase_2) (defgeneric jm_buildingChase_2 (this p1 p2)))
(defmethod jm_buildingChase_2 ((this NullPathFindingLayer) _allbinaryLayer _cellPosition)
  (declare (ignorable this _allbinaryLayer _cellPosition))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getTrackingEvent_0) (defgeneric jm_getTrackingEvent_0 (this)))
(defmethod jm_getTrackingEvent_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_allStop_0) (defgeneric jm_allStop_0 (this)))
(defmethod jm_allStop_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(defmethod jm_getCurrentGeographicMapCellPosition_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getTopLeftGeographicMapCellPosition_0) (defgeneric jm_getTopLeftGeographicMapCellPosition_0 (this)))
(defmethod jm_getTopLeftGeographicMapCellPosition_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCaptionAnimationHelper_0) (defgeneric jm_getCaptionAnimationHelper_0 (this)))
(defmethod jm_getCaptionAnimationHelper_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWaypointBehavior_0) (defgeneric jm_getWaypointBehavior_0 (this)))
(defmethod jm_getWaypointBehavior_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWaypointLogHelper_0) (defgeneric jm_getWaypointLogHelper_0 (this)))
(defmethod jm_getWaypointLogHelper_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWaypoint2LogHelper_0) (defgeneric jm_getWaypoint2LogHelper_0 (this)))
(defmethod jm_getWaypoint2LogHelper_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWaypointRunnableLogHelper_0) (defgeneric jm_getWaypointRunnableLogHelper_0 (this)))
(defmethod jm_getWaypointRunnableLogHelper_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGroupInterface_0) (defgeneric jm_getGroupInterface_0 (this)))
(defmethod jm_getGroupInterface_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isDestroyed_0) (defgeneric jm_isDestroyed_0 (this)))
(defmethod jm_isDestroyed_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getSourceId_0) (defgeneric jm_getSourceId_0 (this)))
(defmethod jm_getSourceId_0 ((this NullPathFindingLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "NullPathFindingLayer" "PathFindingLayerInterface")


(JR.classPackage "NullPathFindingLayer" "org.allbinary.game.layer")

