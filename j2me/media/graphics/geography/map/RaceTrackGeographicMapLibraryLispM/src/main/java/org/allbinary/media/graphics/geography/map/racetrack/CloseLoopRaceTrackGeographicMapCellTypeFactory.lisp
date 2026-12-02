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

(defclass CloseLoopRaceTrackGeographicMapCellTypeFactory (RaceTrackGeographicMapCellTypeFactory)
  ())

(defvar CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone)
(defun CloseLoopRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC ()
  (when (eq CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone) (setf CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC (CloseLoopRaceTrackGeographicMapCellTypeFactory.jnew_0)))
  CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(defun (setf CloseLoopRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC) (value) (setf CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))

    
(defun CloseLoopRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (CloseLoopRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))

    
(defun CloseLoopRaceTrackGeographicMapCellTypeFactory.jnew_0 ()
  (let ((this (make-instance 'CloseLoopRaceTrackGeographicMapCellTypeFactory)))
    (CloseLoopRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    this))

(defun CloseLoopRaceTrackGeographicMapCellTypeFactory.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "RaceTrackGeographicMapCellTypeFactory" 0 this)
  (let ()
    (block jreturn
        (setf (slot-value this 'f_EMPTY_CELL_TYPE) (slot-value (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0) 'f_EMPTY_CELL_TYPE))
        (setf (slot-value this 'f_EASY_CELL_TYPE) (slot-value this 'f_EMPTY_CELL_TYPE))
        (setf (slot-value this 'f_FINISH_LINE_ROAD_CELL_TYPE) (slot-value this 'f_START_LINE_ROAD_CELL_TYPE))))
  this)
(JR.inheritStatics "CloseLoopRaceTrackGeographicMapCellTypeFactory" "RaceTrackGeographicMapCellTypeFactory")


(JR.classPackage "CloseLoopRaceTrackGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.racetrack")

