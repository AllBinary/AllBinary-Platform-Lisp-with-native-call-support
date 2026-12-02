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

(defclass RaceTrackInfo (JObject)
  ((f_id :initform nil)
   (f_name :initform nil)
   (f_raceTrackFrictionProperties :initform nil)
   (f_foregroundBasicColor :initform nil)
   (f_backgroundBasicColor :initform nil)
   (f_qualifyTime :initform 0)
   (f_worstContinuePosition :initform 0)
   (f_totalLaps :initform 0)))

    
(defun RaceTrackInfo.jnew_8 (_id _name _raceTrackFrictionProperties _foregroundBasicColor _backgroundBasicColor _qualifyTime _worstContinuePosition _totalLaps)
  (declare (ignorable _id _name _raceTrackFrictionProperties _foregroundBasicColor _backgroundBasicColor _qualifyTime _worstContinuePosition _totalLaps))
  (let ((this (make-instance 'RaceTrackInfo)))
    (RaceTrackInfo.jinit_8 this _id _name _raceTrackFrictionProperties _foregroundBasicColor _backgroundBasicColor _qualifyTime _worstContinuePosition _totalLaps)
    this))

(defun RaceTrackInfo.jinit_8 (this _id _name _raceTrackFrictionProperties _foregroundBasicColor _backgroundBasicColor _qualifyTime _worstContinuePosition _totalLaps)
  (declare (ignorable this _id _name _raceTrackFrictionProperties _foregroundBasicColor _backgroundBasicColor _qualifyTime _worstContinuePosition _totalLaps))
    
    
    
    
    
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_id) _id)
        (setf (slot-value this 'f_name) _name)
        (setf (slot-value this 'f_raceTrackFrictionProperties) _raceTrackFrictionProperties)
        (setf (slot-value this 'f_backgroundBasicColor) _backgroundBasicColor)
        (setf (slot-value this 'f_foregroundBasicColor) _foregroundBasicColor)
        (setf (slot-value this 'f_qualifyTime) _qualifyTime)
        (setf (slot-value this 'f_worstContinuePosition) _worstContinuePosition)
        (setf (slot-value this 'f_totalLaps) _totalLaps)))
  this)

    
(unless (fboundp 'jm_getId_0) (defgeneric jm_getId_0 (this)))
(defmethod jm_getId_0 ((this RaceTrackInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_id)))))

    
(unless (fboundp 'jm_setId_1) (defgeneric jm_setId_1 (this p1)))
(defmethod jm_setId_1 ((this RaceTrackInfo) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_id) _id))))

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this RaceTrackInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (defgeneric jm_setName_1 (this p1)))
(defmethod jm_setName_1 ((this RaceTrackInfo) _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_name) _name))))

    
(unless (fboundp 'jm_getQualifyTime_0) (defgeneric jm_getQualifyTime_0 (this)))
(defmethod jm_getQualifyTime_0 ((this RaceTrackInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_qualifyTime)))))

    
(unless (fboundp 'jm_setQualifyTime_1) (defgeneric jm_setQualifyTime_1 (this p1)))
(defmethod jm_setQualifyTime_1 ((this RaceTrackInfo) _qualifyTime)
  (declare (ignorable this _qualifyTime))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_qualifyTime) _qualifyTime))))

    
(unless (fboundp 'jm_getWorstContinuePosition_0) (defgeneric jm_getWorstContinuePosition_0 (this)))
(defmethod jm_getWorstContinuePosition_0 ((this RaceTrackInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_worstContinuePosition)))))

    
(unless (fboundp 'jm_setWorstContinuePosition_1) (defgeneric jm_setWorstContinuePosition_1 (this p1)))
(defmethod jm_setWorstContinuePosition_1 ((this RaceTrackInfo) _worstContinuePosition)
  (declare (ignorable this _worstContinuePosition))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_worstContinuePosition) _worstContinuePosition))))

    
(unless (fboundp 'jm_getTotalLaps_0) (defgeneric jm_getTotalLaps_0 (this)))
(defmethod jm_getTotalLaps_0 ((this RaceTrackInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_totalLaps)))))

    
(unless (fboundp 'jm_setTotalLaps_1) (defgeneric jm_setTotalLaps_1 (this p1)))
(defmethod jm_setTotalLaps_1 ((this RaceTrackInfo) _totalLaps)
  (declare (ignorable this _totalLaps))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_totalLaps) _totalLaps))))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (defgeneric jm_getForegroundBasicColor_0 (this)))
(defmethod jm_getForegroundBasicColor_0 ((this RaceTrackInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_foregroundBasicColor)))))

    
(unless (fboundp 'jm_setForegroundBasicColor_1) (defgeneric jm_setForegroundBasicColor_1 (this p1)))
(defmethod jm_setForegroundBasicColor_1 ((this RaceTrackInfo) _foregroundBasicColor)
  (declare (ignorable this _foregroundBasicColor))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_foregroundBasicColor) _foregroundBasicColor))))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (defgeneric jm_getBackgroundBasicColor_0 (this)))
(defmethod jm_getBackgroundBasicColor_0 ((this RaceTrackInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_backgroundBasicColor)))))

    
(unless (fboundp 'jm_setBackgroundBasicColor_1) (defgeneric jm_setBackgroundBasicColor_1 (this p1)))
(defmethod jm_setBackgroundBasicColor_1 ((this RaceTrackInfo) _backgroundBasicColor)
  (declare (ignorable this _backgroundBasicColor))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_backgroundBasicColor) _backgroundBasicColor))))

    
(unless (fboundp 'jm_getRaceTrackFrictionProperties_0) (defgeneric jm_getRaceTrackFrictionProperties_0 (this)))
(defmethod jm_getRaceTrackFrictionProperties_0 ((this RaceTrackInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_raceTrackFrictionProperties)))))

    
(unless (fboundp 'jm_setRaceTrackFrictionProperties_1) (defgeneric jm_setRaceTrackFrictionProperties_1 (this p1)))
(defmethod jm_setRaceTrackFrictionProperties_1 ((this RaceTrackInfo) _raceTrackFrictionProperties)
  (declare (ignorable this _raceTrackFrictionProperties))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_raceTrackFrictionProperties) _raceTrackFrictionProperties))))


(JR.classPackage "RaceTrackInfo" "org.allbinary.media.graphics.geography.map.racetrack")

