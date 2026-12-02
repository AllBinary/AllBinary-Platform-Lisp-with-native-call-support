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

(defclass VehicleProperties (JObject)
  ((f_velocityProperties :initform nil)
   (f_vehicleFrictionProperties :initform nil)))

    
(defun VehicleProperties.jnew_2 (_velocityProperties _vehicleFrictionProperties)
  (declare (ignorable _velocityProperties _vehicleFrictionProperties))
  (let ((this (make-instance 'VehicleProperties)))
    (VehicleProperties.jinit_2 this _velocityProperties _vehicleFrictionProperties)
    this))

(defun VehicleProperties.jinit_2 (this _velocityProperties _vehicleFrictionProperties)
  (declare (ignorable this _velocityProperties _vehicleFrictionProperties))
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_velocityProperties) _velocityProperties)
        (setf (slot-value this 'f_vehicleFrictionProperties) _vehicleFrictionProperties)))
  this)

    
(unless (fboundp 'jm_getVehicleFrictionProperties_0) (defgeneric jm_getVehicleFrictionProperties_0 (this)))
(defmethod jm_getVehicleFrictionProperties_0 ((this VehicleProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_vehicleFrictionProperties)))))

    
(unless (fboundp 'jm_setVehicleFrictionProperties_1) (defgeneric jm_setVehicleFrictionProperties_1 (this p1)))
(defmethod jm_setVehicleFrictionProperties_1 ((this VehicleProperties) _vehicleFrictionProperties)
  (declare (ignorable this _vehicleFrictionProperties))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_vehicleFrictionProperties) _vehicleFrictionProperties))))

    
(unless (fboundp 'jm_getVelocityProperties_0) (defgeneric jm_getVelocityProperties_0 (this)))
(defmethod jm_getVelocityProperties_0 ((this VehicleProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_velocityProperties)))))


(JR.classPackage "VehicleProperties" "org.allbinary.game.layer")

