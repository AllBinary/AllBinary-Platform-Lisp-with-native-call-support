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
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WorkWaypoint (Waypoint)
  ())

(defvar WorkWaypoint.jcell_ID :jnone)
(defun WorkWaypoint.jstatic_ID ()
  (when (eq WorkWaypoint.jcell_ID :jnone) (setf WorkWaypoint.jcell_ID (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 25)))
  WorkWaypoint.jcell_ID)
(defun (setf WorkWaypoint.jstatic_ID) (value) (setf WorkWaypoint.jcell_ID value))

    
(defun WorkWaypoint.jnew_1 (_ownerLayer)
  (declare (ignorable _ownerLayer))
  (let ((this (make-instance 'WorkWaypoint)))
    (WorkWaypoint.jinit_1 this _ownerLayer)
    this))

(defun WorkWaypoint.jinit_1 (this _ownerLayer)
  (declare (ignorable this _ownerLayer))
  (let ()
    (block jreturn
        (progn (JR.superInit "Waypoint" 2 this _ownerLayer (WorkSound.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this WorkWaypoint) _unitLayer)
  (declare (ignorable this _unitLayer))
  (let (_size _occupyList _outOfResources _geologicalGeographicMapCellPosition _geologicalResource _maxResourceLoad _index _waypointInfoHudPaintable _unitWaypointBehavior _rtsLayer)
  (declare (ignorable _size _occupyList _outOfResources _geologicalGeographicMapCellPosition _geologicalResource _maxResourceLoad _index _waypointInfoHudPaintable _unitWaypointBehavior _rtsLayer))
    (block jreturn
        (if (not (eq (aref (jm_getGroupInterface_0 _unitLayer) 0) (aref (jm_getGroupInterface_0 (slot-value this 'f_ownerLayer)) 0)))
            (progn
            (return-from jreturn)))
        (setf _size (jm_size_0 (jm_getConnectedWaypointList_0 this)))
        (if (> _size 0)
            (progn
            (setf _occupyList (jm_getOccupyingGeographicMapCellPositionList_0 (jm_getGeographicMapCellPositionArea_0 (slot-value this 'f_ownerLayer))))
            (setf _outOfResources t)
            (setf _geologicalGeographicMapCellPosition nil)
            (setf _geologicalResource nil)
            (progn
                (setf _index (jm_size_0 _occupyList))
                (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                    (block jcontinue
                (setf _geologicalGeographicMapCellPosition (jm_get_1 _occupyList _index))
                (setf _geologicalResource (jm_getGeologicalResource_0 _geologicalGeographicMapCellPosition))
                (if (>= (jm_getTotal_0 _geologicalResource) 1)
                    (progn
                    (setf _outOfResources nil)
                    (setf _maxResourceLoad (jm_getMaxResourceLoad_0 _unitLayer))
                    (jm_remove_1 _geologicalResource _maxResourceLoad)
                    (jm_setLoad_1 _unitLayer _maxResourceLoad)))))))
            (setf _waypointInfoHudPaintable (jm_getHudPaintable_0 (slot-value this 'f_ownerLayer)))
            (if (eq (slot-value this 'f_ownerLayer) (jm_getRtsLayer_0 _waypointInfoHudPaintable))
                (progn
                (jm_updateSelectionInfo_0 _waypointInfoHudPaintable)))
            (if (not _outOfResources)
                (progn
                (setf _unitWaypointBehavior (jm_getWaypointBehavior_0 _unitLayer))
                (setf _rtsLayer nil)
                (block jbreak (loop while (> (jm_size_0 (jm_getConnectedWaypointList_0 this)) 0) do
                        (block jcontinue
                    (setf _rtsLayer (jm_get_1 (jm_getConnectedWaypointList_0 this) 0))
                    (if (jm_isDestroyed_0 _rtsLayer)
                        (progn
                        (jm_remove_1 (jm_getConnectedWaypointList_0 this) _rtsLayer))
                        (progn
                        (jm_insertWaypoint_2 _unitWaypointBehavior 0 _rtsLayer)
                        (return-from jbreak)))))))))))))

    
(unless (fboundp 'jm_getType_0) (defgeneric jm_getType_0 (this)))
(defmethod jm_getType_0 ((this WorkWaypoint))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 2))))
(JR.inheritStatics "WorkWaypoint" "Waypoint")


(JR.classPackage "WorkWaypoint" "org.allbinary.game.layer.waypoint")

