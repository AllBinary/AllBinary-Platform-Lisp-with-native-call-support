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

(defclass RaceTrackRoadsGeographicMapCellHistoryFactory (JObject)
  ())

(defvar RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory :jnone)
(defun RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory ()
  (when (eq RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory :jnone) (setf RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory (GeographicMapCellHistory.jnew_0)))
  RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory)
(defun (setf RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory) (value) (setf RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory value))

    
(defun RaceTrackRoadsGeographicMapCellHistoryFactory.jnew_0 ()
  (let ((this (make-instance 'RaceTrackRoadsGeographicMapCellHistoryFactory)))
    (RaceTrackRoadsGeographicMapCellHistoryFactory.jinit_0 this)
    this))

(defun RaceTrackRoadsGeographicMapCellHistoryFactory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(defun RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory)))))


(JR.classPackage "RaceTrackRoadsGeographicMapCellHistoryFactory" "org.allbinary.media.graphics.geography.map.racetrack")

