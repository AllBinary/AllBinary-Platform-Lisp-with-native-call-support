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

(defclass RaceTrackGeographicMapInterface (JObject)
  ())

(defun RaceTrackGeographicMapInterface.jnew_0 ()
  (let ((this (make-instance 'RaceTrackGeographicMapInterface)))
    (RaceTrackGeographicMapInterface.jinit_0 this)
    this))

(defun RaceTrackGeographicMapInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getRaceTrackInfo_0) (defgeneric jm_getRaceTrackInfo_0 (this)))
(defmethod jm_getRaceTrackInfo_0 ((this RaceTrackGeographicMapInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getRaceTrackInfo")))

    
(unless (fboundp 'jm_setRaceTrackInfo_1) (defgeneric jm_setRaceTrackInfo_1 (this p1)))
(defmethod jm_setRaceTrackInfo_1 ((this RaceTrackGeographicMapInterface) _aRaceTrackInfo)
  (declare (ignorable this _aRaceTrackInfo))
  (error (JR.newException "AbstractMethodError" "setRaceTrackInfo")))

    
(unless (fboundp 'jm_getRaceTrackData_0) (defgeneric jm_getRaceTrackData_0 (this)))
(defmethod jm_getRaceTrackData_0 ((this RaceTrackGeographicMapInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getRaceTrackData")))

    
(unless (fboundp 'jm_setRaceTrackData_1) (defgeneric jm_setRaceTrackData_1 (this p1)))
(defmethod jm_setRaceTrackData_1 ((this RaceTrackGeographicMapInterface) _raceTrackData)
  (declare (ignorable this _raceTrackData))
  (error (JR.newException "AbstractMethodError" "setRaceTrackData")))
(JR.inheritStatics "RaceTrackGeographicMapInterface" "GeographicMapInterface")


(JR.classPackage "RaceTrackGeographicMapInterface" "org.allbinary.media.graphics.geography.map.racetrack")

