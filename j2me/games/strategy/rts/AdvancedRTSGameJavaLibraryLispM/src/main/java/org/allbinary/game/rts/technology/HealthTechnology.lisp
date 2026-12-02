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
;;;; package org.allbinary.game.rts.technology

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass HealthTechnology (JObject)
  ((f_level :initform 0)
   (f_maxLevel :initform 0)))

    
(defun HealthTechnology.jnew_1 (_maxLevel)
  (declare (ignorable _maxLevel))
  (let ((this (make-instance 'HealthTechnology)))
    (HealthTechnology.jinit_1 this _maxLevel)
    this))

(defun HealthTechnology.jinit_1 (this _maxLevel)
  (declare (ignorable this _maxLevel))
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_maxLevel) _maxLevel)))
  this)

    
(unless (fboundp 'jm_isCompleted_0) (defgeneric jm_isCompleted_0 (this)))
(defmethod jm_isCompleted_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getPercentComplete_0) (defgeneric jm_getPercentComplete_0 (this)))
(defmethod jm_getPercentComplete_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_getLevel_0) (defgeneric jm_getLevel_0 (this)))
(defmethod jm_getLevel_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_level)))))

    
(unless (fboundp 'jm_getMaxLevel_0) (defgeneric jm_getMaxLevel_0 (this)))
(defmethod jm_getMaxLevel_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_maxLevel)))))

    
(unless (fboundp 'jm_getCost_0) (defgeneric jm_getCost_0 (this)))
(defmethod jm_getCost_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_downgrade_0) (defgeneric jm_downgrade_0 (this)))
(defmethod jm_downgrade_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getDowngradeCost_0) (defgeneric jm_getDowngradeCost_0 (this)))
(defmethod jm_getDowngradeCost_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_isDowngradeable_0) (defgeneric jm_isDowngradeable_0 (this)))
(defmethod jm_isDowngradeable_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getUpgradeCost_0) (defgeneric jm_getUpgradeCost_0 (this)))
(defmethod jm_getUpgradeCost_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (* (JR.i32 (* (jm_getLevel_0 this) (jm_getLevel_0 this))) 1000))))))

    
(unless (fboundp 'jm_isUpgradeable_0) (defgeneric jm_isUpgradeable_0 (this)))
(defmethod jm_isUpgradeable_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (< (jm_getLevel_0 this) (jm_getMaxLevel_0 this))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_upgrade_0) (defgeneric jm_upgrade_0 (this)))
(defmethod jm_upgrade_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let (_unitTechnologySingletonFactory)
  (declare (ignorable _unitTechnologySingletonFactory))
    (block jreturn
        (setf (slot-value this 'f_level) (JR.i32 (+ (slot-value this 'f_level) 1)))
        (setf _unitTechnologySingletonFactory (UnitTechnologySingletonFactory.jm_getInstance_0))
        (jm_setHealth_1 _unitTechnologySingletonFactory (JR.i32 (+ (jm_getHealth_0 _unitTechnologySingletonFactory) (JR.i32 (* (jm_getLevel_0 this) 100))))))))

    
(unless (fboundp 'jm_isSelfUpgradeable_0) (defgeneric jm_isSelfUpgradeable_0 (this)))
(defmethod jm_isSelfUpgradeable_0 ((this HealthTechnology))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))
(JR.inheritStatics "HealthTechnology" "RTSInterface")


(JR.classPackage "HealthTechnology" "org.allbinary.game.rts.technology")

