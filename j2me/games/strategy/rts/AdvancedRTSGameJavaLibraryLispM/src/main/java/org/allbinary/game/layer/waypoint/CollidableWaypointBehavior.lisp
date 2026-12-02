;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass CollidableWaypointBehavior (CollidableRTSBehavior)
  ())

    
(defun CollidableWaypointBehavior.jnew_1 (_collidable)
  (declare (ignorable _collidable))
  (let ((this (make-instance 'CollidableWaypointBehavior)))
    (CollidableWaypointBehavior.jinit_1 this _collidable)
    this))

(defun CollidableWaypointBehavior.jinit_1 (this _collidable)
  (declare (ignorable this _collidable))
  (let ()
    (block jreturn
        (progn (JR.superInit "CollidableRTSBehavior" 1 this _collidable) nil)))
  this)

    
(unless (fboundp 'jm_isCollision_2) (defgeneric jm_isCollision_2 (this p1 p2)))
(defmethod jm_isCollision_2 ((this CollidableWaypointBehavior) _ownerLayer _collisionLayer)
  (declare (ignorable this _ownerLayer _collisionLayer))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_collide_2) (defgeneric jm_collide_2 (this p1 p2)))
(defmethod jm_collide_2 ((this CollidableWaypointBehavior) _ownerLayer _collisionLayer)
  (declare (ignorable this _ownerLayer _collisionLayer))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_isCollisionInterface_2) (defgeneric jm_isCollisionInterface_2 (this p1 p2)))
(defmethod jm_isCollisionInterface_2 ((this CollidableWaypointBehavior) _ownerLayer _collidableInterface)
  (declare (ignorable this _ownerLayer _collidableInterface))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_collideInterface_2) (defgeneric jm_collideInterface_2 (this p1 p2)))
(defmethod jm_collideInterface_2 ((this CollidableWaypointBehavior) _ownerLayer _collidableInterface)
  (declare (ignorable this _ownerLayer _collidableInterface))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "CollidableWaypointBehavior" "CollidableRTSBehavior")


(JR.classPackage "CollidableWaypointBehavior" "org.allbinary.game.layer.waypoint")

