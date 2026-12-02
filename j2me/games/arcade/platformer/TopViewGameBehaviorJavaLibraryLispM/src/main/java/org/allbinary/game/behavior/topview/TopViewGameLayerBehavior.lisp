;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.behavior.topview

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TopViewGameLayerBehavior (GameLayerBehavior)
  ((f_maxGravityActionIndex :initform 0)
   (f_isJumpAction :initform nil)
   (f_isJumpOver :initform nil)
   (f_isFallingWithoutJumpAttempt :initform nil)
   (f_gravityActionIndex :initform 0)))

    
(defun TopViewGameLayerBehavior.jnew_1 (_maxGravityActionIndex)
  (declare (ignorable _maxGravityActionIndex))
  (let ((this (make-instance 'TopViewGameLayerBehavior)))
    (TopViewGameLayerBehavior.jinit_1 this _maxGravityActionIndex)
    this))

(defun TopViewGameLayerBehavior.jinit_1 (this _maxGravityActionIndex)
  (declare (ignorable this _maxGravityActionIndex))
  (JR.superInit "GameLayerBehavior" 0 this)
    
    (setf (slot-value this 'f_isJumpAction) t)
    (setf (slot-value this 'f_isJumpOver) nil)
    (setf (slot-value this 'f_isFallingWithoutJumpAttempt) nil)
    (setf (slot-value this 'f_gravityActionIndex) 0)
  (let ()
    (block jreturn
        (setf (slot-value this 'f_maxGravityActionIndex) _maxGravityActionIndex)))
  this)

    
(unless (fboundp 'jm_gravity_0) (defgeneric jm_gravity_0 (this)))
(defmethod jm_gravity_0 ((this TopViewGameLayerBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (= (slot-value this 'f_gravityActionIndex) 0)
            (progn
            (setf (slot-value this 'f_gravityActionIndex) (JR.i32 (+ (slot-value this 'f_gravityActionIndex) 1)))
            (setf (slot-value this 'f_isFallingWithoutJumpAttempt) t))))))

    
(unless (fboundp 'jm_land_1) (defgeneric jm_land_1 (this p1)))
(defmethod jm_land_1 ((this TopViewGameLayerBehavior) _velocityProperties)
  (declare (ignorable this _velocityProperties))
  (let ()
    (block jreturn
        (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 _velocityProperties) 0)
        (jm_landReset_0 this))))

    
(unless (fboundp 'jm_landReset_0) (defgeneric jm_landReset_0 (this)))
(defmethod jm_landReset_0 ((this TopViewGameLayerBehavior))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_gravityActionIndex) 0)
        (setf (slot-value this 'f_isFallingWithoutJumpAttempt) nil)
        (setf (slot-value this 'f_isJumpAction) t)
        (setf (slot-value this 'f_isJumpOver) nil))))

    
(unless (fboundp 'jm_up_4) (defgeneric jm_up_4 (this p1 p2 p3 p4)))
(defmethod jm_up_4 ((this TopViewGameLayerBehavior) _velocityProperties _acceleration _jumpBehavior _accelerationMultiplier)
  (declare (ignorable this _velocityProperties _acceleration _jumpBehavior _accelerationMultiplier))
  (let (_acceleration2)
  (declare (ignorable _acceleration2))
    (block jreturn
        (if (not (slot-value this 'f_isJumpOver))
            (progn
            (if (< (slot-value this 'f_gravityActionIndex) (slot-value this 'f_maxGravityActionIndex))
                (progn
                (setf _acceleration2 (JR.i32 (* (JR.i32 (- (jm_getForward_0 _acceleration))) _accelerationMultiplier)))
                (jm_addint_1 (jm_getVelocityYBasicDecimalP_0 _velocityProperties) _acceleration2)
                (jm_limitXYToForwardAndReverseMaxVelocity_0 _velocityProperties)
                (setf (slot-value this 'f_gravityActionIndex) (JR.i32 (+ (slot-value this 'f_gravityActionIndex) 1))))
                (progn
                nil)))
            (progn
            nil))
        (if (slot-value this 'f_isJumpAction)
            (progn
            (jm_process_0 _jumpBehavior)
            (setf (slot-value this 'f_isJumpAction) nil))))))

    
(unless (fboundp 'jm_inputFrames_1) (defgeneric jm_inputFrames_1 (this p1)))
(defmethod jm_inputFrames_1 ((this TopViewGameLayerBehavior) _velocityProperties)
  (declare (ignorable this _velocityProperties))
  (let ()
    (block jreturn
        (if (and (> (slot-value this 'f_gravityActionIndex) 0) (> (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 _velocityProperties)) 0))
            (progn
            (setf (slot-value this 'f_isJumpOver) t))))))
(JR.inheritStatics "TopViewGameLayerBehavior" "GameLayerBehavior")


(JR.classPackage "TopViewGameLayerBehavior" "org.allbinary.game.behavior.topview")

