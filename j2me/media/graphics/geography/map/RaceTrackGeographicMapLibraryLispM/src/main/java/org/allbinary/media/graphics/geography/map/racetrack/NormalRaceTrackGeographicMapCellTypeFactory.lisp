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

(defclass NormalRaceTrackGeographicMapCellTypeFactory (RaceTrackGeographicMapCellTypeFactory)
  ())

(defvar NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone)
(defun NormalRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC ()
  (when (eq NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone) (setf NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC (NormalRaceTrackGeographicMapCellTypeFactory.jnew_0)))
  NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(defun (setf NormalRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC) (value) (setf NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))

    
(defun NormalRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (NormalRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))

    
(defun NormalRaceTrackGeographicMapCellTypeFactory.jnew_0 ()
  (let ((this (make-instance 'NormalRaceTrackGeographicMapCellTypeFactory)))
    (NormalRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    this))

(defun NormalRaceTrackGeographicMapCellTypeFactory.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "RaceTrackGeographicMapCellTypeFactory" 0 this)
  (let ()
    (block jreturn
        (setf (slot-value this 'f_EMPTY_CELL_TYPE) (slot-value (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0) 'f_EMPTY_CELL_TYPE))
        (setf (slot-value this 'f_EASY_CELL_TYPE) (slot-value this 'f_EMPTY_CELL_TYPE))
        (setf (slot-value this 'f_FINISH_LINE_ROAD_CELL_TYPE) (slot-value this 'f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))))
  this)
(JR.inheritStatics "NormalRaceTrackGeographicMapCellTypeFactory" "RaceTrackGeographicMapCellTypeFactory")


(JR.classPackage "NormalRaceTrackGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.racetrack")

