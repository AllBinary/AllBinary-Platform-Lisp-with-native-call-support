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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass VehicleFrictionProperties (FrictionProperties)
  ((f_TIRE_FRICTION_NOMINATOR :initform 0)
   (f_BRAKE_FRICTION_NOMINATOR :initform 0)
   (f_AIR_FRICTION_NOMINATOR :initform 0)
   (f_CRASH_FRICTION_NOMINATOR :initform 0)))

    
(defun VehicleFrictionProperties.jnew_4 (_tireFriction _brakeFriction _airFriction _crashFriction)
  (declare (ignorable _tireFriction _brakeFriction _airFriction _crashFriction))
  (let ((this (make-instance 'VehicleFrictionProperties)))
    (VehicleFrictionProperties.jinit_4 this _tireFriction _brakeFriction _airFriction _crashFriction)
    this))

(defun VehicleFrictionProperties.jinit_4 (this _tireFriction _brakeFriction _airFriction _crashFriction)
  (declare (ignorable this _tireFriction _brakeFriction _airFriction _crashFriction))
  (JR.superInit "FrictionProperties" 0 this)
    
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_TIRE_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _tireFriction)))
        (setf (slot-value this 'f_BRAKE_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _brakeFriction)))
        (setf (slot-value this 'f_AIR_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _airFriction)))
        (setf (slot-value this 'f_CRASH_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _crashFriction)))))
  this)

    
(unless (fboundp 'jm_getTireFrictionNominator_0) (defgeneric jm_getTireFrictionNominator_0 (this)))
(defmethod jm_getTireFrictionNominator_0 ((this VehicleFrictionProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_TIRE_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getBrakeFrictionNominator_0) (defgeneric jm_getBrakeFrictionNominator_0 (this)))
(defmethod jm_getBrakeFrictionNominator_0 ((this VehicleFrictionProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_BRAKE_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getAirFrictionNominator_0) (defgeneric jm_getAirFrictionNominator_0 (this)))
(defmethod jm_getAirFrictionNominator_0 ((this VehicleFrictionProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_AIR_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getCrashFrictionNominator_0) (defgeneric jm_getCrashFrictionNominator_0 (this)))
(defmethod jm_getCrashFrictionNominator_0 ((this VehicleFrictionProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_CRASH_FRICTION_NOMINATOR)))))
(JR.inheritStatics "VehicleFrictionProperties" "FrictionProperties")


(JR.classPackage "VehicleFrictionProperties" "org.allbinary.game.layer")

