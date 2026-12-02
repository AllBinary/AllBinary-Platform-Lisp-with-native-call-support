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
;;;; package org.allbinary.game.input.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PrimaryWaypointHelper (JObject)
  ((f_waypointLayer :initform nil)))

(defvar PrimaryWaypointHelper.jcell_instance :jnone)
(defun PrimaryWaypointHelper.jstatic_instance ()
  (when (eq PrimaryWaypointHelper.jcell_instance :jnone) (setf PrimaryWaypointHelper.jcell_instance (PrimaryWaypointHelper.jnew_0)))
  PrimaryWaypointHelper.jcell_instance)
(defun (setf PrimaryWaypointHelper.jstatic_instance) (value) (setf PrimaryWaypointHelper.jcell_instance value))

    
(defun PrimaryWaypointHelper.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (PrimaryWaypointHelper.jstatic_instance)))))

    
(defun PrimaryWaypointHelper.jnew_0 ()
  (let ((this (make-instance 'PrimaryWaypointHelper)))
    (PrimaryWaypointHelper.jinit_0 this)
    this))

(defun PrimaryWaypointHelper.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_waypointLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getWaypointLayer_0) (defgeneric jm_getWaypointLayer_0 (this)))
(defmethod jm_getWaypointLayer_0 ((this PrimaryWaypointHelper))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_waypointLayer)))))

    
(unless (fboundp 'jm_setWaypointLayer_1) (defgeneric jm_setWaypointLayer_1 (this p1)))
(defmethod jm_setWaypointLayer_1 ((this PrimaryWaypointHelper) _waypointLayer)
  (declare (ignorable this _waypointLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_waypointLayer) _waypointLayer))))


(JR.classPackage "PrimaryWaypointHelper" "org.allbinary.game.input.form")

