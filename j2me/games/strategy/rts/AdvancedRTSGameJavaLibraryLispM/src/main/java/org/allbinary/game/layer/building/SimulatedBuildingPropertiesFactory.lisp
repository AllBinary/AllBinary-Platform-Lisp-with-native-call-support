;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer.building

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SimulatedBuildingPropertiesFactory (BuildingPropertiesFactory)
  ())

(defvar SimulatedBuildingPropertiesFactory.jcell_instanceC :jnone)
(defun SimulatedBuildingPropertiesFactory.jstatic_instanceC ()
  (when (eq SimulatedBuildingPropertiesFactory.jcell_instanceC :jnone) (setf SimulatedBuildingPropertiesFactory.jcell_instanceC (SimulatedBuildingPropertiesFactory.jnew_0)))
  SimulatedBuildingPropertiesFactory.jcell_instanceC)
(defun (setf SimulatedBuildingPropertiesFactory.jstatic_instanceC) (value) (setf SimulatedBuildingPropertiesFactory.jcell_instanceC value))

(defun SimulatedBuildingPropertiesFactory.jnew_0 ()
  (let ((this (make-instance 'SimulatedBuildingPropertiesFactory)))
    (SimulatedBuildingPropertiesFactory.jinit_0 this)
    this))

(defun SimulatedBuildingPropertiesFactory.jinit_0 (this)
  (JR.superInit "BuildingPropertiesFactory" 0 this)
  this)

    
(defun SimulatedBuildingPropertiesFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (SimulatedBuildingPropertiesFactory.jstatic_instanceC)))))

    
(unless (fboundp 'jm_getEfficiencyPerLevel_1) (defgeneric jm_getEfficiencyPerLevel_1 (this p1)))
(defmethod jm_getEfficiencyPerLevel_1 ((this SimulatedBuildingPropertiesFactory) _buildingLayer)
  (declare (ignorable this _buildingLayer))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_getDamageFloaters_1) (defgeneric jm_getDamageFloaters_1 (this p1)))
(defmethod jm_getDamageFloaters_1 ((this SimulatedBuildingPropertiesFactory) _buildingLayer)
  (declare (ignorable this _buildingLayer))
  (let (_damageFloaters)
  (declare (ignorable _damageFloaters))
    (block jreturn
        (setf _damageFloaters (DamageFloaters.jm_getInstance_0))
        (setf (slot-value this 'f_damageFloatersPaintableInterface) _damageFloaters)
        (return-from jreturn _damageFloaters))))

    
(unless (fboundp 'jm_getHealthBar_1) (defgeneric jm_getHealthBar_1 (this p1)))
(defmethod jm_getHealthBar_1 ((this SimulatedBuildingPropertiesFactory) _buildingLayer)
  (declare (ignorable this _buildingLayer))
  (let ()
    (block jreturn
        (return-from jreturn (NullPaintable.jm_getInstance_0)))))

    
(unless (fboundp 'jm_getHashtable_0) (defgeneric jm_getHashtable_0 (this)))
(defmethod jm_getHashtable_0 ((this SimulatedBuildingPropertiesFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))))

    
(unless (fboundp 'jm_getTrackingEvent_1) (defgeneric jm_getTrackingEvent_1 (this p1)))
(defmethod jm_getTrackingEvent_1 ((this SimulatedBuildingPropertiesFactory) _buildingLayer)
  (declare (ignorable this _buildingLayer))
  (let ()
    (block jreturn
        (return-from jreturn (TrackingEvent.jnew_1 (TrackingEventHandler.jm_getInstance_0))))))
(JR.inheritStatics "SimulatedBuildingPropertiesFactory" "BuildingPropertiesFactory")


(JR.classPackage "SimulatedBuildingPropertiesFactory" "org.allbinary.game.layer.building")

