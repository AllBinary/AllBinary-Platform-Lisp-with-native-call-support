;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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

(defclass CollidableRTSBehavior (CollidableDestroyableDamageableBehavior)
  ())

    
(defun CollidableRTSBehavior.jnew_1 (_collidable)
  (declare (ignorable _collidable))
  (let ((this (make-instance 'CollidableRTSBehavior)))
    (CollidableRTSBehavior.jinit_1 this _collidable)
    this))

(defun CollidableRTSBehavior.jinit_1 (this _collidable)
  (declare (ignorable this _collidable))
  (let ()
    (block jreturn
        (progn (JR.superInit "CollidableDestroyableDamageableBehavior" 1 this _collidable) nil)))
  this)

    
(unless (fboundp 'jm_isCollision_2) (defgeneric jm_isCollision_2 (this p1 p2)))
(defmethod jm_isCollision_2 ((this CollidableRTSBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (let (_collisionTypeFactory _collisionType)
  (declare (ignorable _collisionTypeFactory _collisionType))
    (block jreturn
        (setf _collisionTypeFactory (CollisionTypeFactory.jm_getInstance_0))
        (setf _collisionType (jm_getCollisionTypeWith_1 (jm_getCollidableInferface_0 _collidableInterfaceCompositeInterface) _ownerLayer))
        (if (eq _collisionType (slot-value _collisionTypeFactory 'f_PICKUP))
            (progn
            nil)
            (if (eq _collisionType (slot-value _collisionTypeFactory 'f_COLLISION))
            (progn
            (return-from jreturn (call-next-method this _ownerLayer _collidableInterfaceCompositeInterface)))
            (progn
            (if (or (or (or (<= (jm_getX2_0 _collidableInterfaceCompositeInterface) (jm_getXP_0 _ownerLayer)) (<= (jm_getY2_0 _collidableInterfaceCompositeInterface) (jm_getYP_0 _ownerLayer))) (>= (jm_getYP_0 _collidableInterfaceCompositeInterface) (jm_getY2_0 _ownerLayer))) (>= (jm_getXP_0 _collidableInterfaceCompositeInterface) (jm_getX2_0 _ownerLayer)))
                (progn
                (return-from jreturn nil))
                (progn
                (return-from jreturn t))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_collide_2) (defgeneric jm_collide_2 (this p1 p2)))
(defmethod jm_collide_2 ((this CollidableRTSBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (let (_collisionTypeFactory _collisionType)
  (declare (ignorable _collisionTypeFactory _collisionType))
    (block jreturn
        (setf _collisionTypeFactory (CollisionTypeFactory.jm_getInstance_0))
        (setf _collisionType (jm_getCollisionTypeWith_1 (jm_getCollidableInferface_0 _collidableInterfaceCompositeInterface) _ownerLayer))
        (if (eq _collisionType (slot-value _collisionTypeFactory 'f_PICKUP))
            (progn
            nil)
            (if (eq _collisionType (slot-value _collisionTypeFactory 'f_COLLISION))
            (progn
            (call-next-method this _ownerLayer _collidableInterfaceCompositeInterface))
            (progn
            (jm_collideNone_2 this _ownerLayer _collidableInterfaceCompositeInterface)))))))

    
(unless (fboundp 'jm_collideNone_2) (defgeneric jm_collideNone_2 (this p1 p2)))
(defmethod jm_collideNone_2 ((this CollidableRTSBehavior) _ownerLayer _collidableInterface)
  (declare (ignorable this _ownerLayer _collidableInterface))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "CollidableRTSBehavior" "CollidableDestroyableDamageableBehavior")


(JR.classPackage "CollidableRTSBehavior" "org.allbinary.game.layer")

