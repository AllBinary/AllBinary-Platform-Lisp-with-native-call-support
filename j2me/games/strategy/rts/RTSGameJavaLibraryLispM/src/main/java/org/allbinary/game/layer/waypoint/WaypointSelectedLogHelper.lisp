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

(defclass WaypointSelectedLogHelper (WaypointLogHelper)
  ((f_logUtil :initform nil)
   (f_commonSeps :initform nil)
   (f_stringUtil :initform nil)))

(defvar WaypointSelectedLogHelper.jcell_instanceC :jnone)
(defun WaypointSelectedLogHelper.jstatic_instanceC ()
  (when (eq WaypointSelectedLogHelper.jcell_instanceC :jnone) (setf WaypointSelectedLogHelper.jcell_instanceC (WaypointSelectedLogHelper.jnew_0)))
  WaypointSelectedLogHelper.jcell_instanceC)
(defun (setf WaypointSelectedLogHelper.jstatic_instanceC) (value) (setf WaypointSelectedLogHelper.jcell_instanceC value))

(defun WaypointSelectedLogHelper.jnew_0 ()
  (let ((this (make-instance 'WaypointSelectedLogHelper)))
    (WaypointSelectedLogHelper.jinit_0 this)
    this))

(defun WaypointSelectedLogHelper.jinit_0 (this)
  (JR.superInit "WaypointLogHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
  this)

    
(defun WaypointSelectedLogHelper.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (WaypointSelectedLogHelper.jstatic_instanceC)))))

    
(unless (fboundp 'jm_onWaypointEvent_2) (defgeneric jm_onWaypointEvent_2 (this p1 p2)))
(defmethod jm_onWaypointEvent_2 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer " onWaypointEvent: ")
        (jm_append_1 _stringBuffer (jm_getName_0 _advancedRTSGameLayer))
        (if (not (null (jm_getParentLayer_0 _advancedRTSGameLayer)))
            (progn
            (jm_append_1 _stringBuffer " With Parent: ")
            (jm_append_1 _stringBuffer (jm_getName_0 (jm_getParentLayer_0 _advancedRTSGameLayer)))))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "onWaypointEvent"))))

    
(unless (fboundp 'jm_addWaypointFromBuilding_2) (defgeneric jm_addWaypointFromBuilding_2 (this p1 p2)))
(defmethod jm_addWaypointFromBuilding_2 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer _advancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer " Adding Waypoint: ")
        (jm_append_1 _stringBuffer (jm_getName_0 _advancedRTSGameLayer))
        (if (not (null (jm_getParentLayer_0 _advancedRTSGameLayer)))
            (progn
            (jm_append_1 _stringBuffer " With Parent: ")
            (jm_append_1 _stringBuffer (jm_getName_0 (jm_getParentLayer_0 _advancedRTSGameLayer)))))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: onWaypointEvent"))))

    
(unless (fboundp 'jm_addWaypointFromBuildingList_3) (defgeneric jm_addWaypointFromBuildingList_3 (this p1 p2 p3)))
(defmethod jm_addWaypointFromBuildingList_3 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer _advancedRTSGameLayer _list)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _advancedRTSGameLayer _list))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer " Waypoints: ")
        (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) _list))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: onWaypointEvent"))))

    
(unless (fboundp 'jm_insertWaypoint_4) (defgeneric jm_insertWaypoint_4 (this p1 p2 p3 p4)))
(defmethod jm_insertWaypoint_4 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer _waypointName)
        (jm_append_1 _stringBuffer " Insert: ")
        (jm_append_1 _stringBuffer (jm_getName_0 _rtsLayer))
        (jm_append_1 _stringBuffer " for Waypoint: ")
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: insertWaypoint"))))

    
(unless (fboundp 'jm_insertWaypointList_5) (defgeneric jm_insertWaypointList_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_insertWaypointList_5 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName _list)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _index _rtsLayer _waypointName _list))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer _waypointName)
        (jm_append_1 _stringBuffer " Insert: ")
        (jm_append_1 _stringBuffer (jm_getName_0 _rtsLayer))
        (jm_append_1 _stringBuffer " Waypoints: ")
        (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) _list))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: insertWaypoint"))))

    
(unless (fboundp 'jm_setRandomGeographicMapCellHistoryList_2) (defgeneric jm_setRandomGeographicMapCellHistoryList_2 (this p1 p2)))
(defmethod jm_setRandomGeographicMapCellHistoryList_2 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer _pathsList)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _pathsList))
  (let (_size _stringBuffer)
  (declare (ignorable _size _stringBuffer))
    (block jreturn
        (setf _size (jm_size_0 _pathsList))
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_START))
        (jm_appendint_1 _stringBuffer _size)
        (jm_append_1 _stringBuffer " -> ")
        (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) _pathsList))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: setRandomGeographicMapCellHistory"))))

    
(unless (fboundp 'jm_moveAwayFromBuilding_1) (defgeneric jm_moveAwayFromBuilding_1 (this p1)))
(defmethod jm_moveAwayFromBuilding_1 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " Trying to move away from building")) this "selected: moveAwayFromBuilding"))))

    
(unless (fboundp 'jm_needToMove_2) (defgeneric jm_needToMove_2 (this p1 p2)))
(defmethod jm_needToMove_2 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer _unitWaypointBehavior)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _unitWaypointBehavior))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) (jm_getMovementLogicAsString_0 _unitWaypointBehavior))) this "needToMove"))))

    
(unless (fboundp 'jm_setRandomGeographicMapCellHistory_1) (defgeneric jm_setRandomGeographicMapCellHistory_1 (this p1)))
(defmethod jm_setRandomGeographicMapCellHistory_1 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " pathsList is null")) this "setRandomGeographicMapCellHistory"))))

    
(unless (fboundp 'jm_setCurrentPathGeographicMapCellPosition_3) (defgeneric jm_setCurrentPathGeographicMapCellPosition_3 (this p1 p2 p3)))
(defmethod jm_setCurrentPathGeographicMapCellPosition_3 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer _existingCurrentPathGeographicMapCellPosition _currentPathGeographicMapCellPosition)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _existingCurrentPathGeographicMapCellPosition _currentPathGeographicMapCellPosition))
  (let ()
    (block jreturn
        (if (null _existingCurrentPathGeographicMapCellPosition)
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " currentPathGeographicMapCellPosition: ") (jm_toString_1 (slot-value this 'f_stringUtil) _currentPathGeographicMapCellPosition))) this "setCurrentPathGeographicMapCellPosition"))))))

    
(unless (fboundp 'jm_setNextUnvisitedPathGeographicMapCellPosition_3) (defgeneric jm_setNextUnvisitedPathGeographicMapCellPosition_3 (this p1 p2 p3)))
(defmethod jm_setNextUnvisitedPathGeographicMapCellPosition_3 ((this WaypointSelectedLogHelper) _associatedAdvancedRTSGameLayer _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition))
  (let ()
    (block jreturn
        (if (not (eq _existingNextUnvisitedPathGeographicMapCellPosition _nextUnvisitedPathGeographicMapCellPosition))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " nextUnvisitedPathGeographicMapCellPosition: ") (jm_toString_1 (slot-value this 'f_stringUtil) _nextUnvisitedPathGeographicMapCellPosition))) this "setNextUnvisitedPathGeographicMapCellPosition"))))))
(JR.inheritStatics "WaypointSelectedLogHelper" "WaypointLogHelper")


(JR.classPackage "WaypointSelectedLogHelper" "org.allbinary.game.layer.waypoint")

