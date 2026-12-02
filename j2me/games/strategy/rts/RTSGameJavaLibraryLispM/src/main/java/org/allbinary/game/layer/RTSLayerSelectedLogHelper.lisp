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

(defclass RTSLayerSelectedLogHelper (RTSLayerLogHelper)
  ((f_logUtil :initform nil)
   (f_commonSeps :initform nil)
   (f_positionStrings :initform nil)
   (f_TRACKTO_TURNTO :initform nil)))

(defvar RTSLayerSelectedLogHelper.jcell_instanceC :jnone)
(defun RTSLayerSelectedLogHelper.jstatic_instanceC ()
  (when (eq RTSLayerSelectedLogHelper.jcell_instanceC :jnone) (setf RTSLayerSelectedLogHelper.jcell_instanceC (RTSLayerSelectedLogHelper.jnew_0)))
  RTSLayerSelectedLogHelper.jcell_instanceC)
(defun (setf RTSLayerSelectedLogHelper.jstatic_instanceC) (value) (setf RTSLayerSelectedLogHelper.jcell_instanceC value))

(defun RTSLayerSelectedLogHelper.jnew_0 ()
  (let ((this (make-instance 'RTSLayerSelectedLogHelper)))
    (RTSLayerSelectedLogHelper.jinit_0 this)
    this))

(defun RTSLayerSelectedLogHelper.jinit_0 (this)
  (JR.superInit "RTSLayerLogHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_positionStrings) (PositionStrings.jm_getInstance_0))
    (setf (slot-value this 'f_TRACKTO_TURNTO) "trackTo:turnTo")
  this)

    
(defun RTSLayerSelectedLogHelper.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RTSLayerSelectedLogHelper.jstatic_instanceC)))))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_2) (defgeneric jm_setClosestGeographicMapCellHistory_2 (this p1 p2)))
(defmethod jm_setClosestGeographicMapCellHistory_2 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer _pathsList)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _pathsList))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_START))
        (jm_appendint_1 _stringBuffer (jm_size_0 _pathsList))
        (jm_append_1 _stringBuffer " -> ")
        (jm_append_1 _stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) _pathsList))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: setClosestGeographicMapCellHistory"))))

    
(unless (fboundp 'jm_trackTo_5) (defgeneric jm_trackTo_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_trackTo_5 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer _nextUnvisitedPathGeographicMapCellPosition _dx _dy _reason)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _nextUnvisitedPathGeographicMapCellPosition _dx _dy _reason))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) _nextUnvisitedPathGeographicMapCellPosition))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_positionStrings) 'f_DX_LABEL))
        (jm_appendint_1 _stringBuffer _dx)
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_positionStrings) 'f_DY_LABEL))
        (jm_appendint_1 _stringBuffer _dy)
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer _reason)
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selected: trackTo"))))

    
(unless (fboundp 'jm_turnTo_8) (defgeneric jm_turnTo_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_turnTo_8 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer _dx _dy _angleInfo _angle _movementAngle _evading _targetAngle)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _dx _dy _angleInfo _angle _movementAngle _evading _targetAngle))
  (let (_stringBuffer _angleIncrement)
  (declare (ignorable _stringBuffer _angleIncrement))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (jm_getName_0 _associatedAdvancedRTSGameLayer))
        (jm_append_1 _stringBuffer " steering - ")
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_positionStrings) 'f_DX_LABEL))
        (jm_appendint_1 _stringBuffer _dx)
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_positionStrings) 'f_DY_LABEL))
        (jm_appendint_1 _stringBuffer _dy)
        (jm_append_1 _stringBuffer " angle: ")
        (jm_appendint_1 _stringBuffer _angle)
        (jm_append_1 _stringBuffer " movementAngle: ")
        (jm_append_1 _stringBuffer (slot-value _movementAngle 'f_name))
        (jm_append_1 _stringBuffer (slot-value (slot-value this 'f_commonSeps) 'f_FORWARD_SLASH))
        (jm_appendshort_1 _stringBuffer (JR.i16 (jm_getValue_0 _movementAngle)))
        (if (not (null _angleInfo))
            (progn
            (setf _angleIncrement (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 _angleInfo)))
            (jm_append_1 _stringBuffer " angleIncrement: ")
            (jm_appendshort_1 _stringBuffer _angleIncrement)))
        (jm_append_1 _stringBuffer " Evading: ")
        (jm_appendboolean_1 _stringBuffer _evading)
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_doneMoving_1) (defgeneric jm_doneMoving_1 (this p1)))
(defmethod jm_doneMoving_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - done moving 0,0")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_closeEnough_1) (defgeneric jm_closeEnough_1 (this p1)))
(defmethod jm_closeEnough_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - close enough")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_movingLeft_1) (defgeneric jm_movingLeft_1 (this p1)))
(defmethod jm_movingLeft_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - allow movingLeft")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_movingRight_1) (defgeneric jm_movingRight_1 (this p1)))
(defmethod jm_movingRight_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - allow movingRight")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_movingUp_1) (defgeneric jm_movingUp_1 (this p1)))
(defmethod jm_movingUp_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - allow movingUp")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_movingDown_1) (defgeneric jm_movingDown_1 (this p1)))
(defmethod jm_movingDown_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - allow movingDown")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_currentMoveEnded_1) (defgeneric jm_currentMoveEnded_1 (this p1)))
(defmethod jm_currentMoveEnded_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - correct angle, but movement not needed for current deltas so reseting movement angle")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_evade_1) (defgeneric jm_evade_1 (this p1)))
(defmethod jm_evade_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - evade")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_rotateLeft_1) (defgeneric jm_rotateLeft_1 (this p1)))
(defmethod jm_rotateLeft_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - rotating left")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_rotateRight_1) (defgeneric jm_rotateRight_1 (this p1)))
(defmethod jm_rotateRight_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - rotating right")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_handle_2) (defgeneric jm_handle_2 (this p1 p2)))
(defmethod jm_handle_2 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer _movementAngle)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _movementAngle))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendshort_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - movementAngle: ") (slot-value _movementAngle 'f_name)) (slot-value (slot-value this 'f_commonSeps) 'f_FORWARD_SLASH)) (JR.i16 (jm_getValue_0 _movementAngle)))) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_noRotation_1) (defgeneric jm_noRotation_1 (this p1)))
(defmethod jm_noRotation_1 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer)
  (declare (ignorable this _associatedAdvancedRTSGameLayer))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) " steering - Do not rotate")) this (slot-value this 'f_TRACKTO_TURNTO)))))

    
(unless (fboundp 'jm_notOnPath_4) (defgeneric jm_notOnPath_4 (this p1 p2 p3 p4)))
(defmethod jm_notOnPath_4 ((this RTSLayerSelectedLogHelper) _associatedAdvancedRTSGameLayer _geographicMapCellHistory _currentGeographicMapCellPosition _pathList)
  (declare (ignorable this _associatedAdvancedRTSGameLayer _geographicMapCellHistory _currentGeographicMapCellPosition _pathList))
  (let (_stringUtil)
  (declare (ignorable _stringUtil))
    (block jreturn
        (setf _stringUtil (StringUtil.jm_getInstance_0))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 _associatedAdvancedRTSGameLayer)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_getTotalVisited_0 _geographicMapCellHistory)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (jm_toString_1 _stringUtil _currentGeographicMapCellPosition)) " - trying to move but not on path: ") (jm_toString_1 _stringUtil _pathList))) this "turnTo"))))
(JR.inheritStatics "RTSLayerSelectedLogHelper" "RTSLayerLogHelper")


(JR.classPackage "RTSLayerSelectedLogHelper" "org.allbinary.game.layer")

