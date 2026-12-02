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

(defclass BuildingPropertiesFactory (JObject)
  ((f_damageFloatersPaintableInterface :initform nil)))

(defvar BuildingPropertiesFactory.jcell_instance :jnone)
(defun BuildingPropertiesFactory.jstatic_instance ()
  (when (eq BuildingPropertiesFactory.jcell_instance :jnone) (setf BuildingPropertiesFactory.jcell_instance (BuildingPropertiesFactory.jnew_0)))
  BuildingPropertiesFactory.jcell_instance)
(defun (setf BuildingPropertiesFactory.jstatic_instance) (value) (setf BuildingPropertiesFactory.jcell_instance value))

(defun BuildingPropertiesFactory.jnew_0 ()
  (let ((this (make-instance 'BuildingPropertiesFactory)))
    (BuildingPropertiesFactory.jinit_0 this)
    this))

(defun BuildingPropertiesFactory.jinit_0 (this)
    (setf (slot-value this 'f_damageFloatersPaintableInterface) (NullPaintable.jm_getInstance_0))
  this)

    
(defun BuildingPropertiesFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (BuildingPropertiesFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getEfficiencyPerLevel_1) (defgeneric jm_getEfficiencyPerLevel_1 (this p1)))
(defmethod jm_getEfficiencyPerLevel_1 ((this BuildingPropertiesFactory) _buildingLayer)
  (declare (ignorable this _buildingLayer))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (JR.idiv 10000 (jm_getMaxLevel_0 _buildingLayer)) (rem 10000 (jm_getMaxLevel_0 _buildingLayer))))))))

    
(unless (fboundp 'jm_getDamageFloaters_1) (defgeneric jm_getDamageFloaters_1 (this p1)))
(defmethod jm_getDamageFloaters_1 ((this BuildingPropertiesFactory) _buildingLayer)
  (declare (ignorable this _buildingLayer))
  (let (_damageFloaters)
  (declare (ignorable _damageFloaters))
    (block jreturn
        (setf _damageFloaters (DamageFloaters.jm_getInstance_0))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_DAMAGE_FLOATERS))
            (progn
            (setf _damageFloaters (PtsDamageFloaters.jnew_1 _buildingLayer))
            (setf (slot-value this 'f_damageFloatersPaintableInterface) _damageFloaters))
            (progn
            (setf _damageFloaters (DamageFloaters.jnew_0))))
        (return-from jreturn _damageFloaters))))

    
(unless (fboundp 'jm_getHealthBar_1) (defgeneric jm_getHealthBar_1 (this p1)))
(defmethod jm_getHealthBar_1 ((this BuildingPropertiesFactory) _buildingLayer)
  (declare (ignorable this _buildingLayer))
  (let (_healthBar)
  (declare (ignorable _healthBar))
    (block jreturn
        (setf _healthBar (NullPaintable.jm_getInstance_0))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_HEALTH_BARS))
            (progn
            (setf _healthBar (HealthBar.jnew_4 _buildingLayer (jm_getHealthInterface_0 _buildingLayer) (HealthBarTwodAnimation.jnew_2 _buildingLayer (slot-value (BasicHudFactory.jm_getInstance_0) 'f_BOTTOMLEFT)) (JR.i32 (- 1))))))
        (return-from jreturn _healthBar))))

    
(unless (fboundp 'jm_getHashtable_0) (defgeneric jm_getHashtable_0 (this)))
(defmethod jm_getHashtable_0 ((this BuildingPropertiesFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_createHashtable_0 (StdUtil.jm_getInstance_0))))))

    
(unless (fboundp 'jm_getTrackingEvent_1) (defgeneric jm_getTrackingEvent_1 (this p1)))
(defmethod jm_getTrackingEvent_1 ((this BuildingPropertiesFactory) _buildingLayer)
  (declare (ignorable this _buildingLayer))
  (let ()
    (block jreturn
        (return-from jreturn (TrackingEvent.jnew_1 _buildingLayer)))))


(JR.classPackage "BuildingPropertiesFactory" "org.allbinary.game.layer.building")

