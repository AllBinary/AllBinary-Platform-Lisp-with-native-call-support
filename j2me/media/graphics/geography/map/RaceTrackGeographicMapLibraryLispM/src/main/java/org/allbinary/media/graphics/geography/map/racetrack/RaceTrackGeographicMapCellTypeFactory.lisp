;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RaceTrackGeographicMapCellTypeFactory (GeographicMapCellTypeFactory)
  ((f_EMPTY_CELL_TYPE :initform nil)
   (f_EASY_CELL_TYPE :initform nil)
   (f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_TOP_LEFT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_TOP_RIGHT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE :initform nil)
   (f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE :initform nil)
   (f_START_LINE_ROAD_CELL_TYPE :initform nil)
   (f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE :initform nil)
   (f_FINISH_LINE_ROAD_CELL_TYPE :initform nil)))

(defvar RaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone)
(defun RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC ()
  (when (eq RaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone) (setf RaceTrackGeographicMapCellTypeFactory.jcell_instanceC (RaceTrackGeographicMapCellTypeFactory.jnew_0)))
  RaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(defun (setf RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC) (value) (setf RaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))

    
(defun RaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))

    
(defun RaceTrackGeographicMapCellTypeFactory.jnew_0 ()
  (let ((this (make-instance 'RaceTrackGeographicMapCellTypeFactory)))
    (RaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    this))

(defun RaceTrackGeographicMapCellTypeFactory.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "GeographicMapCellTypeFactory" 0 this)
    (setf (slot-value this 'f_EMPTY_CELL_TYPE) (GeographicMapCellType.jnew_2 0 (JR.i32 (- 1))))
    (setf (slot-value this 'f_EASY_CELL_TYPE) (slot-value this 'f_EMPTY_CELL_TYPE))
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_FINISH_LINE_ROAD_CELL_TYPE) (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
  (let (_raceTrackGeographicMapCellTypes)
  (declare (ignorable _raceTrackGeographicMapCellTypes))
    (block jreturn
        (setf _raceTrackGeographicMapCellTypes (RaceTrackGeographicMapCellTypes.jm_getInstance_0))
        (setf (slot-value this 'f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE) (slot-value _raceTrackGeographicMapCellTypes 'f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE))
        (setf (slot-value this 'f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE) (slot-value _raceTrackGeographicMapCellTypes 'f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE))
        (setf (slot-value this 'f_TOP_LEFT_TURN_ROAD_CELL_TYPE) (slot-value _raceTrackGeographicMapCellTypes 'f_TOP_LEFT_TURN_ROAD_CELL_TYPE))
        (setf (slot-value this 'f_TOP_RIGHT_TURN_ROAD_CELL_TYPE) (slot-value _raceTrackGeographicMapCellTypes 'f_TOP_RIGHT_TURN_ROAD_CELL_TYPE))
        (setf (slot-value this 'f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) (slot-value _raceTrackGeographicMapCellTypes 'f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE))
        (setf (slot-value this 'f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE) (slot-value _raceTrackGeographicMapCellTypes 'f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE))
        (setf (slot-value this 'f_START_LINE_ROAD_CELL_TYPE) (slot-value _raceTrackGeographicMapCellTypes 'f_START_LINE_ROAD_CELL_TYPE))
        (setf (slot-value this 'f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE) (slot-value _raceTrackGeographicMapCellTypes 'f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))))
  this)

    
(unless (fboundp 'jm_getStartType_0) (defgeneric jm_getStartType_0 (this)))
(defmethod jm_getStartType_0 ((this RaceTrackGeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getType_0 (slot-value this 'f_START_LINE_ROAD_CELL_TYPE))))))

    
(unless (fboundp 'jm_getEndType_0) (defgeneric jm_getEndType_0 (this)))
(defmethod jm_getEndType_0 ((this RaceTrackGeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getType_0 (slot-value this 'f_FINISH_LINE_ROAD_CELL_TYPE))))))

    
(unless (fboundp 'jm_getEmptyType_0) (defgeneric jm_getEmptyType_0 (this)))
(defmethod jm_getEmptyType_0 ((this RaceTrackGeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getType_0 (slot-value this 'f_EMPTY_CELL_TYPE))))))

    
(unless (fboundp 'jm_isPath_1) (defgeneric jm_isPath_1 (this p1)))
(defmethod jm_isPath_1 ((this RaceTrackGeographicMapCellTypeFactory) _cellType)
  (declare (ignorable this _cellType))
  (let ()
    (block jreturn
        (if (and (not (eq _cellType (slot-value this 'f_EMPTY_CELL_TYPE))) (not (eq _cellType (slot-value this 'f_EASY_CELL_TYPE))))
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))
(JR.inheritStatics "RaceTrackGeographicMapCellTypeFactory" "GeographicMapCellTypeFactory")


(JR.classPackage "RaceTrackGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.racetrack")

