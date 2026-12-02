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

(defclass RaceTrackGeographicMapCellTypes (JObject)
  ((f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_TOP_LEFT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_TOP_RIGHT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE :initform nil)
   (f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE :initform nil)
   (f_START_LINE_ROAD_CELL_TYPE :initform nil)
   (f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE :initform nil)))

(defvar RaceTrackGeographicMapCellTypes.jcell_instance :jnone)
(defun RaceTrackGeographicMapCellTypes.jstatic_instance ()
  (when (eq RaceTrackGeographicMapCellTypes.jcell_instance :jnone) (setf RaceTrackGeographicMapCellTypes.jcell_instance (RaceTrackGeographicMapCellTypes.jnew_0)))
  RaceTrackGeographicMapCellTypes.jcell_instance)
(defun (setf RaceTrackGeographicMapCellTypes.jstatic_instance) (value) (setf RaceTrackGeographicMapCellTypes.jcell_instance value))

    
(defun RaceTrackGeographicMapCellTypes.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RaceTrackGeographicMapCellTypes.jstatic_instance)))))

    
(defun RaceTrackGeographicMapCellTypes.jnew_0 ()
  (let ((this (make-instance 'RaceTrackGeographicMapCellTypes)))
    (RaceTrackGeographicMapCellTypes.jinit_0 this)
    this))

(defun RaceTrackGeographicMapCellTypes.jinit_0 (this)
  (declare (ignorable this))
    
    
    
    
    
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 "Bottom Left Turn" 1 1 0))
        (setf (slot-value this 'f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 "Bottom Right Turn" 2 1 0))
        (setf (slot-value this 'f_TOP_LEFT_TURN_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 "Top Left Turn" 3 1 0))
        (setf (slot-value this 'f_TOP_RIGHT_TURN_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 "Top Right Turne" 4 1 0))
        (setf (slot-value this 'f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 "Horizontal Straight" 5 1 0))
        (setf (slot-value this 'f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 "Vertical Straight" 6 1 0))
        (setf (slot-value this 'f_START_LINE_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 "Start Line" 7 1 0))
        (setf (slot-value this 'f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 "Finish Line" 8 1 0))))
  this)


(JR.classPackage "RaceTrackGeographicMapCellTypes" "org.allbinary.media.graphics.geography.map.racetrack")

