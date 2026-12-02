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
;;;; package org.allbinary.game.collision

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass CollidableAlwaysPickupNeverCollideBehavior (CollidableNeverCollideBehavior)
  ())

    
(defun CollidableAlwaysPickupNeverCollideBehavior.jnew_0 ()
  (let ((this (make-instance 'CollidableAlwaysPickupNeverCollideBehavior)))
    (CollidableAlwaysPickupNeverCollideBehavior.jinit_0 this)
    this))

(defun CollidableAlwaysPickupNeverCollideBehavior.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "CollidableNeverCollideBehavior" 1 this t) nil)))
  this)

    
(unless (fboundp 'jm_getCollisionTypeWith_1) (defgeneric jm_getCollisionTypeWith_1 (this p1)))
(defmethod jm_getCollisionTypeWith_1 ((this CollidableAlwaysPickupNeverCollideBehavior) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (CollisionTypeFactory.jm_getInstance_0) 'f_PICKUP)))))
(JR.inheritStatics "CollidableAlwaysPickupNeverCollideBehavior" "CollidableNeverCollideBehavior")


(JR.classPackage "CollidableAlwaysPickupNeverCollideBehavior" "org.allbinary.game.collision")

