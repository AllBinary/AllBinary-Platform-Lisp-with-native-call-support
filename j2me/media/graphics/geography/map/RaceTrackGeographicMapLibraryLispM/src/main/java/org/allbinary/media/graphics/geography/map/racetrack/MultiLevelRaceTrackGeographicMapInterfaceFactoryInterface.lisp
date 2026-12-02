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

(defclass MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface (JObject)
  ())

(defun MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface)))
    (MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 this)
    this))

(defun MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getFirstWaveWithTrack_1) (defgeneric jm_getFirstWaveWithTrack_1 (this p1)))
(defmethod jm_getFirstWaveWithTrack_1 ((this MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface) _track)
  (declare (ignorable this _track))
  (error (JR.newException "AbstractMethodError" "getFirstWaveWithTrack")))

    
(unless (fboundp 'jm_getTotalTracks_0) (defgeneric jm_getTotalTracks_0 (this)))
(defmethod jm_getTotalTracks_0 ((this MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getTotalTracks")))

    
(unless (fboundp 'jm_getTotalLevels_0) (defgeneric jm_getTotalLevels_0 (this)))
(defmethod jm_getTotalLevels_0 ((this MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getTotalLevels")))
(JR.inheritStatics "MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface" "RaceTrackGeographicMapInterfaceFactoryInterface")


(JR.classPackage "MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface" "org.allbinary.media.graphics.geography.map.racetrack")

