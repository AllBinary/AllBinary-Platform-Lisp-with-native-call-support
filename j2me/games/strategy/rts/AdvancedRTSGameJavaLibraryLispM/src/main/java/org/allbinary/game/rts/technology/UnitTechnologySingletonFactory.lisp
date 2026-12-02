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

(defclass UnitTechnologySingletonFactory (JObject)
  ((f_damage :initform 0)
   (f_health :initform 0)
   (f_reload :initform 0)
   (f_repair :initform 0)
   (f_speed :initform 0)))

(defvar UnitTechnologySingletonFactory.jcell_instance :jnone)
(defun UnitTechnologySingletonFactory.jstatic_instance ()
  (when (eq UnitTechnologySingletonFactory.jcell_instance :jnone) (setf UnitTechnologySingletonFactory.jcell_instance (UnitTechnologySingletonFactory.jnew_0)))
  UnitTechnologySingletonFactory.jcell_instance)
(defun (setf UnitTechnologySingletonFactory.jstatic_instance) (value) (setf UnitTechnologySingletonFactory.jcell_instance value))

    
(defun UnitTechnologySingletonFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (UnitTechnologySingletonFactory.jstatic_instance)))))

    
(defun UnitTechnologySingletonFactory.jnew_0 ()
  (let ((this (make-instance 'UnitTechnologySingletonFactory)))
    (UnitTechnologySingletonFactory.jinit_0 this)
    this))

(defun UnitTechnologySingletonFactory.jinit_0 (this)
  (declare (ignorable this))
    
    
    
    
    
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this UnitTechnologySingletonFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setDamage_1 this 0)
        (jm_setHealth_1 this 0)
        (jm_setReload_1 this 0)
        (jm_setRepair_1 this 0)
        (jm_setSpeed_1 this 0))))

    
(unless (fboundp 'jm_getDamage_0) (defgeneric jm_getDamage_0 (this)))
(defmethod jm_getDamage_0 ((this UnitTechnologySingletonFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_damage)))))

    
(unless (fboundp 'jm_setDamage_1) (defgeneric jm_setDamage_1 (this p1)))
(defmethod jm_setDamage_1 ((this UnitTechnologySingletonFactory) _damage)
  (declare (ignorable this _damage))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_damage) _damage))))

    
(unless (fboundp 'jm_getHealth_0) (defgeneric jm_getHealth_0 (this)))
(defmethod jm_getHealth_0 ((this UnitTechnologySingletonFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_health)))))

    
(unless (fboundp 'jm_setHealth_1) (defgeneric jm_setHealth_1 (this p1)))
(defmethod jm_setHealth_1 ((this UnitTechnologySingletonFactory) _health)
  (declare (ignorable this _health))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_health) _health))))

    
(unless (fboundp 'jm_getReload_0) (defgeneric jm_getReload_0 (this)))
(defmethod jm_getReload_0 ((this UnitTechnologySingletonFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_reload)))))

    
(unless (fboundp 'jm_setReload_1) (defgeneric jm_setReload_1 (this p1)))
(defmethod jm_setReload_1 ((this UnitTechnologySingletonFactory) _reload)
  (declare (ignorable this _reload))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_reload) _reload))))

    
(unless (fboundp 'jm_getRepair_0) (defgeneric jm_getRepair_0 (this)))
(defmethod jm_getRepair_0 ((this UnitTechnologySingletonFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_repair)))))

    
(unless (fboundp 'jm_setRepair_1) (defgeneric jm_setRepair_1 (this p1)))
(defmethod jm_setRepair_1 ((this UnitTechnologySingletonFactory) _repair)
  (declare (ignorable this _repair))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_repair) _repair))))

    
(unless (fboundp 'jm_getSpeed_0) (defgeneric jm_getSpeed_0 (this)))
(defmethod jm_getSpeed_0 ((this UnitTechnologySingletonFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_speed)))))

    
(unless (fboundp 'jm_setSpeed_1) (defgeneric jm_setSpeed_1 (this p1)))
(defmethod jm_setSpeed_1 ((this UnitTechnologySingletonFactory) _speed)
  (declare (ignorable this _speed))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_speed) _speed))))


(JR.classPackage "UnitTechnologySingletonFactory" "org.allbinary.game.rts.technology")

