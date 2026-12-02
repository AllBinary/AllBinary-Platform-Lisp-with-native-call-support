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

(defclass PathFindingLayerInterface (JObject)
  ())

(defun PathFindingLayerInterface.jnew_0 ()
  (let ((this (make-instance 'PathFindingLayerInterface)))
    (PathFindingLayerInterface.jinit_0 this)
    this))

(defun PathFindingLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getEndGeographicMapCellPositionList_0) (defgeneric jm_getEndGeographicMapCellPositionList_0 (this)))
(defmethod jm_getEndGeographicMapCellPositionList_0 ((this PathFindingLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getEndGeographicMapCellPositionList")))

    
(unless (fboundp 'jm_shouldHandleStartSameAsEnd_0) (defgeneric jm_shouldHandleStartSameAsEnd_0 (this)))
(defmethod jm_shouldHandleStartSameAsEnd_0 ((this PathFindingLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "shouldHandleStartSameAsEnd")))

    
(unless (fboundp 'jm_getGeographicMapCellPositionArea_0) (defgeneric jm_getGeographicMapCellPositionArea_0 (this)))
(defmethod jm_getGeographicMapCellPositionArea_0 ((this PathFindingLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getGeographicMapCellPositionArea")))

    
(unless (fboundp 'jm_getHudPaintable_0) (defgeneric jm_getHudPaintable_0 (this)))
(defmethod jm_getHudPaintable_0 ((this PathFindingLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getHudPaintable")))

    
(unless (fboundp 'jm_handleCost_1) (defgeneric jm_handleCost_1 (this p1)))
(defmethod jm_handleCost_1 ((this PathFindingLayerInterface) _ownerLayer)
  (declare (ignorable this _ownerLayer))
  (error (JR.newException "AbstractMethodError" "handleCost")))

    
(unless (fboundp 'jm_getParentLayer_0) (defgeneric jm_getParentLayer_0 (this)))
(defmethod jm_getParentLayer_0 ((this PathFindingLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getParentLayer")))

    
(unless (fboundp 'jm_getRTSLayer2LogHelper_0) (defgeneric jm_getRTSLayer2LogHelper_0 (this)))
(defmethod jm_getRTSLayer2LogHelper_0 ((this PathFindingLayerInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getRTSLayer2LogHelper")))

    
(unless (fboundp 'jm_setTarget_1) (defgeneric jm_setTarget_1 (this p1)))
(defmethod jm_setTarget_1 ((this PathFindingLayerInterface) _targetGameLayer)
  (declare (ignorable this _targetGameLayer))
  (error (JR.newException "AbstractMethodError" "setTarget")))
(JR.inheritStatics "PathFindingLayerInterface" "WaypointLayerInterface")
(JR.inheritStatics "PathFindingLayerInterface" "GameKeyEventSourceInterface")
(JR.inheritStatics "PathFindingLayerInterface" "GroupInterfaceCompositeInterface")
(JR.inheritStatics "PathFindingLayerInterface" "DestroyableInterface")


(JR.classPackage "PathFindingLayerInterface" "org.allbinary.game.layer")

