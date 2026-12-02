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

(defclass EmptyRaceRaceTrackGeographicMapCellTypeFactory (RaceTrackGeographicMapCellTypeFactory)
  ())

(defvar EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone)
(defun EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC ()
  (when (eq EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone) (setf EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jnew_0)))
  EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(defun (setf EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC) (value) (setf EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))

    
(defun EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))

    
(defun EmptyRaceRaceTrackGeographicMapCellTypeFactory.jnew_0 ()
  (let ((this (make-instance 'EmptyRaceRaceTrackGeographicMapCellTypeFactory)))
    (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    this))

(defun EmptyRaceRaceTrackGeographicMapCellTypeFactory.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "RaceTrackGeographicMapCellTypeFactory" 0 this)
  (let (_commonStrings)
  (declare (ignorable _commonStrings))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (setf (slot-value this 'f_EMPTY_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 (slot-value _commonStrings 'f_EMPTY) 0 (slot-value (PathFindingNodeCostInfoData.jm_getInstance_0) 'f_MAX_NODE_COST) 1))
        (setf (slot-value this 'f_EASY_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 "Easy" 19 1 0))
        (setf (slot-value this 'f_FINISH_LINE_ROAD_CELL_TYPE) (slot-value this 'f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))))
  this)
(JR.inheritStatics "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "RaceTrackGeographicMapCellTypeFactory")


(JR.classPackage "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.racetrack")

