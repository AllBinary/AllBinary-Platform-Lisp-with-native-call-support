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

(defclass CollidableVehicleBehavior (CollidableDestroyableDamageableBehavior)
  ((f_totalImpactVelocity :initform 0)
   (f_halfImpactVelocityX :initform 0)
   (f_halfImpactVelocityY :initform 0)))

    
(defun CollidableVehicleBehavior.jnew_1 (_collidable)
  (declare (ignorable _collidable))
  (let ((this (make-instance 'CollidableVehicleBehavior)))
    (CollidableVehicleBehavior.jinit_1 this _collidable)
    this))

(defun CollidableVehicleBehavior.jinit_1 (this _collidable)
  (declare (ignorable this _collidable))
  (let ()
    (block jreturn
        (progn (JR.superInit "CollidableDestroyableDamageableBehavior" 1 this _collidable)
    (setf (slot-value this 'f_totalImpactVelocity) 0)
    
     nil)))
  this)

    
(unless (fboundp 'jm_collide_2) (defgeneric jm_collide_2 (this p1 p2)))
(defmethod jm_collide_2 ((this CollidableVehicleBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (let (_collisionTypeFactory _collisionType _collidableDestroyableDamageableLayer)
  (declare (ignorable _collisionTypeFactory _collisionType _collidableDestroyableDamageableLayer))
    (block jreturn
        (setf _collisionTypeFactory (CollisionTypeFactory.jm_getInstance_0))
        (setf _collisionType (jm_getCollisionTypeWith_1 (jm_getCollidableInferface_0 _collidableInterfaceCompositeInterface) _ownerLayer))
        (if (eq _collisionType (slot-value _collisionTypeFactory 'f_PICKUP))
            (progn
            (setf _collidableDestroyableDamageableLayer _ownerLayer)
            (jm_doPickupLayer_1 (jm_getPickupBehavior_0 _collidableDestroyableDamageableLayer) _collidableInterfaceCompositeInterface))
            (if (eq _collisionType (slot-value _collisionTypeFactory 'f_COLLISION))
            (progn
            (call-next-method this _ownerLayer _collidableInterfaceCompositeInterface))
            (progn
            (jm_collideVehicle_2 this _ownerLayer _collidableInterfaceCompositeInterface)))))))

    
(unless (fboundp 'jm_collideInterface_2) (defgeneric jm_collideInterface_2 (this p1 p2)))
(defmethod jm_collideInterface_2 ((this CollidableVehicleBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (let ()
    (block jreturn
        (ForcedLogUtil.jm_log_2 "Don't Use Interface Version It Is Slower" this))))

    
(unless (fboundp 'jm_collideVehicle_2) (defgeneric jm_collideVehicle_2 (this p1 p2)))
(defmethod jm_collideVehicle_2 ((this CollidableVehicleBehavior) _ownerLayer _vehiclePropertiesCompositeInterface)
  (declare (ignorable this _ownerLayer _vehiclePropertiesCompositeInterface))
  (let (_ownerVehicleLayerInterface _ownerVehicleProperties _vehicleProperties _impactVelocityX _impactVelocityY)
  (declare (ignorable _ownerVehicleLayerInterface _ownerVehicleProperties _vehicleProperties _impactVelocityX _impactVelocityY))
    (block jreturn
        (setf _ownerVehicleLayerInterface _ownerLayer)
        (setf _ownerVehicleProperties (jm_getVehicleProperties_0 _ownerVehicleLayerInterface))
        (setf _vehicleProperties (jm_getVehicleProperties_0 _vehiclePropertiesCompositeInterface))
        (setf _impactVelocityX (JR.i32 (- (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _ownerVehicleProperties))) (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _vehicleProperties))))))
        (setf _impactVelocityY (JR.i32 (- (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 _ownerVehicleProperties))) (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 _vehicleProperties))))))
        (if (/= _impactVelocityX 0)
            (progn
            (setf (slot-value this 'f_halfImpactVelocityX) (ash _impactVelocityX (- (logand 1 63))))
            (jm_addlong_1 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _ownerVehicleProperties)) (slot-value this 'f_halfImpactVelocityX))
            (jm_addlong_1 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _vehicleProperties)) (slot-value this 'f_halfImpactVelocityX)))
            (progn
            nil))
        (if (/= _impactVelocityY 0)
            (progn
            (setf (slot-value this 'f_halfImpactVelocityY) (ash _impactVelocityY (- (logand 1 63))))
            (jm_addlong_1 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 _ownerVehicleProperties)) (slot-value this 'f_halfImpactVelocityY))
            (jm_addlong_1 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 _vehicleProperties)) (slot-value this 'f_halfImpactVelocityY)))
            (progn
            nil))
        (jm_collideFriction_1 this _ownerVehicleLayerInterface)
        (jm_collideFriction_1 this _vehiclePropertiesCompositeInterface)
        (setf (slot-value this 'f_totalImpactVelocity) (JR.i64 (+ _impactVelocityX _impactVelocityY))))))

    
(unless (fboundp 'jm_collideFriction_1) (defgeneric jm_collideFriction_1 (this p1)))
(defmethod jm_collideFriction_1 ((this CollidableVehicleBehavior) _vehiclePropertiesCompositeInterface)
  (declare (ignorable this _vehiclePropertiesCompositeInterface))
  (let (_vehicleFrictionProperties)
  (declare (ignorable _vehicleFrictionProperties))
    (block jreturn
        (setf _vehicleFrictionProperties (jm_getVehicleFrictionProperties_0 (jm_getVehicleProperties_0 _vehiclePropertiesCompositeInterface)))
        (jm_friction_2 (jm_getVehicleFrictionProperties_0 (jm_getVehicleProperties_0 _vehiclePropertiesCompositeInterface)) (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 _vehiclePropertiesCompositeInterface)) (jm_getCrashFrictionNominator_0 _vehicleFrictionProperties)))))
(JR.inheritStatics "CollidableVehicleBehavior" "CollidableDestroyableDamageableBehavior")


(JR.classPackage "CollidableVehicleBehavior" "org.allbinary.game.layer")

