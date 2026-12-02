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

(defclass RaceTrackFrictionProperties (JObject)
  ((f_ROAD_FRICTION_NOMINATOR :initform 0)
   (f_GROUND_FRICTION_NOMINATOR :initform 0)))

    
(defun RaceTrackFrictionProperties.jnew_2 (_roadFriction _groundFriction)
  (declare (ignorable _roadFriction _groundFriction))
  (let ((this (make-instance 'RaceTrackFrictionProperties)))
    (RaceTrackFrictionProperties.jinit_2 this _roadFriction _groundFriction)
    this))

(defun RaceTrackFrictionProperties.jinit_2 (this _roadFriction _groundFriction)
  (declare (ignorable this _roadFriction _groundFriction))
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_ROAD_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _roadFriction)))
        (setf (slot-value this 'f_GROUND_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _groundFriction)))))
  this)

    
(unless (fboundp 'jm_getRoadFrictionNominator_0) (defgeneric jm_getRoadFrictionNominator_0 (this)))
(defmethod jm_getRoadFrictionNominator_0 ((this RaceTrackFrictionProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_ROAD_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getGroundFrictionNominator_0) (defgeneric jm_getGroundFrictionNominator_0 (this)))
(defmethod jm_getGroundFrictionNominator_0 ((this RaceTrackFrictionProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_GROUND_FRICTION_NOMINATOR)))))


(JR.classPackage "RaceTrackFrictionProperties" "org.allbinary.media.graphics.geography.map.racetrack")

