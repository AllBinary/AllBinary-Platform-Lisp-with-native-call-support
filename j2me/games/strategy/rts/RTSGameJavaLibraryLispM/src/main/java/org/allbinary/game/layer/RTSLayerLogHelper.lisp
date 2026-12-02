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

(defclass RTSLayerLogHelper (JObject)
  ())

(defvar RTSLayerLogHelper.jcell_instance :jnone)
(defun RTSLayerLogHelper.jstatic_instance ()
  (when (eq RTSLayerLogHelper.jcell_instance :jnone) (setf RTSLayerLogHelper.jcell_instance (RTSLayerLogHelper.jnew_0)))
  RTSLayerLogHelper.jcell_instance)
(defun (setf RTSLayerLogHelper.jstatic_instance) (value) (setf RTSLayerLogHelper.jcell_instance value))

(defun RTSLayerLogHelper.jnew_0 ()
  (let ((this (make-instance 'RTSLayerLogHelper)))
    (RTSLayerLogHelper.jinit_0 this)
    this))

(defun RTSLayerLogHelper.jinit_0 (this)
  this)

    
(defun RTSLayerLogHelper.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RTSLayerLogHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_2) (defgeneric jm_setClosestGeographicMapCellHistory_2 (this p1 p2)))
(defmethod jm_setClosestGeographicMapCellHistory_2 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer _pathsList)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _pathsList))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_trackTo_5) (defgeneric jm_trackTo_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_trackTo_5 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer _nextUnvisitedPathGeographicMapCellPosition _dx _dy _reason)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _nextUnvisitedPathGeographicMapCellPosition _dx _dy _reason))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_turnTo_8) (defgeneric jm_turnTo_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_turnTo_8 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer _dx _dy _angleInfo _angle _movementAngle _evading _targetAngle)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _dx _dy _angleInfo _angle _movementAngle _evading _targetAngle))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_doneMoving_1) (defgeneric jm_doneMoving_1 (this p1)))
(defmethod jm_doneMoving_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_closeEnough_1) (defgeneric jm_closeEnough_1 (this p1)))
(defmethod jm_closeEnough_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_movingLeft_1) (defgeneric jm_movingLeft_1 (this p1)))
(defmethod jm_movingLeft_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_movingRight_1) (defgeneric jm_movingRight_1 (this p1)))
(defmethod jm_movingRight_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_movingUp_1) (defgeneric jm_movingUp_1 (this p1)))
(defmethod jm_movingUp_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_movingDown_1) (defgeneric jm_movingDown_1 (this p1)))
(defmethod jm_movingDown_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_currentMoveEnded_1) (defgeneric jm_currentMoveEnded_1 (this p1)))
(defmethod jm_currentMoveEnded_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_evade_1) (defgeneric jm_evade_1 (this p1)))
(defmethod jm_evade_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_rotateLeft_1) (defgeneric jm_rotateLeft_1 (this p1)))
(defmethod jm_rotateLeft_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_rotateRight_1) (defgeneric jm_rotateRight_1 (this p1)))
(defmethod jm_rotateRight_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_handle_2) (defgeneric jm_handle_2 (this p1 p2)))
(defmethod jm_handle_2 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer _movementAngle)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _movementAngle))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_noRotation_1) (defgeneric jm_noRotation_1 (this p1)))
(defmethod jm_noRotation_1 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_notOnPath_4) (defgeneric jm_notOnPath_4 (this p1 p2 p3 p4)))
(defmethod jm_notOnPath_4 ((this RTSLayerLogHelper) _associatedAdvancedRTSGameLayer _geographicMapCellHistory _currentGeographicMapCellPosition _pathList)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _geographicMapCellHistory _currentGeographicMapCellPosition _pathList))
  (let ()
    (block jreturn nil)))


(JR.classPackage "RTSLayerLogHelper" "org.allbinary.game.layer")

