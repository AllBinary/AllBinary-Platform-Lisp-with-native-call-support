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

(defclass Driver (JObject)
  ((f_turnSpeed :initform nil)
   (f_trackPathSelectionSkill :initform nil)
   (f_aggression :initform nil)))

(defvar Driver.jcell_NULL_DRIVER :jnone)
(defun Driver.jstatic_NULL_DRIVER ()
  (when (eq Driver.jcell_NULL_DRIVER :jnone) (setf Driver.jcell_NULL_DRIVER (Driver.jnew_3 (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0) (Aggression.jnew_3 (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0)))))
  Driver.jcell_NULL_DRIVER)
(defun (setf Driver.jstatic_NULL_DRIVER) (value) (setf Driver.jcell_NULL_DRIVER value))

    
(defun Driver.jnew_3 (_turnSpeed _trackPathSelectionSkill _aggression)
  (declare (ignorable _turnSpeed _trackPathSelectionSkill _aggression))
  (let ((this (make-instance 'Driver)))
    (Driver.jinit_3 this _turnSpeed _trackPathSelectionSkill _aggression)
    this))

(defun Driver.jinit_3 (this _turnSpeed _trackPathSelectionSkill _aggression)
  (declare (ignorable this _turnSpeed _trackPathSelectionSkill _aggression))
    (setf (slot-value this 'f_turnSpeed) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
    (setf (slot-value this 'f_trackPathSelectionSkill) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
    
  (let ()
    (block jreturn
        (jm_setTurnSpeed_1 this _turnSpeed)
        (jm_setTrackPathSelectionSkill_1 this _trackPathSelectionSkill)
        (setf (slot-value this 'f_aggression) _aggression)))
  this)

    
(unless (fboundp 'jm_getTurnSpeed_0) (defgeneric jm_getTurnSpeed_0 (this)))
(defmethod jm_getTurnSpeed_0 ((this Driver))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_turnSpeed)))))

    
(unless (fboundp 'jm_setTurnSpeed_1) (defgeneric jm_setTurnSpeed_1 (this p1)))
(defmethod jm_setTurnSpeed_1 ((this Driver) _turnSpeed)
  (declare (ignorable this _turnSpeed))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_turnSpeed) _turnSpeed))))

    
(unless (fboundp 'jm_getTrackPathSelectionSkill_0) (defgeneric jm_getTrackPathSelectionSkill_0 (this)))
(defmethod jm_getTrackPathSelectionSkill_0 ((this Driver))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_trackPathSelectionSkill)))))

    
(unless (fboundp 'jm_setTrackPathSelectionSkill_1) (defgeneric jm_setTrackPathSelectionSkill_1 (this p1)))
(defmethod jm_setTrackPathSelectionSkill_1 ((this Driver) _trackPathSelectionSkill)
  (declare (ignorable this _trackPathSelectionSkill))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_trackPathSelectionSkill) _trackPathSelectionSkill))))

    
(unless (fboundp 'jm_getAggression_0) (defgeneric jm_getAggression_0 (this)))
(defmethod jm_getAggression_0 ((this Driver))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_aggression)))))

    
(unless (fboundp 'jm_setAggression_1) (defgeneric jm_setAggression_1 (this p1)))
(defmethod jm_setAggression_1 ((this Driver) _aggression)
  (declare (ignorable this _aggression))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_aggression) _aggression))))


(JR.classPackage "Driver" "org.allbinary.game.layer")

