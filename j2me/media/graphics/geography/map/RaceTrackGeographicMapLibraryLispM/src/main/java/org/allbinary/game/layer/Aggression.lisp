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

(defclass Aggression (JObject)
  ((f_ram :initform nil)
   (f_projectile :initform nil)
   (f_drops :initform nil)))

    
(defun Aggression.jnew_3 (_ram _projectile _drops)
  (declare (ignorable _ram _projectile _drops))
  (let ((this (make-instance 'Aggression)))
    (Aggression.jinit_3 this _ram _projectile _drops)
    this))

(defun Aggression.jinit_3 (this _ram _projectile _drops)
  (declare (ignorable this _ram _projectile _drops))
    (setf (slot-value this 'f_ram) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
    (setf (slot-value this 'f_projectile) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
    (setf (slot-value this 'f_drops) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0))
  (let ()
    (block jreturn
        (jm_setRam_1 this _ram)
        (jm_setProjectile_1 this _projectile)
        (jm_setDrops_1 this _drops)))
  this)

    
(unless (fboundp 'jm_getRam_0) (defgeneric jm_getRam_0 (this)))
(defmethod jm_getRam_0 ((this Aggression))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_ram)))))

    
(unless (fboundp 'jm_setRam_1) (defgeneric jm_setRam_1 (this p1)))
(defmethod jm_setRam_1 ((this Aggression) _ram)
  (declare (ignorable this _ram))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_ram) _ram))))

    
(unless (fboundp 'jm_getProjectile_0) (defgeneric jm_getProjectile_0 (this)))
(defmethod jm_getProjectile_0 ((this Aggression))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_projectile)))))

    
(unless (fboundp 'jm_setProjectile_1) (defgeneric jm_setProjectile_1 (this p1)))
(defmethod jm_setProjectile_1 ((this Aggression) _projectile)
  (declare (ignorable this _projectile))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_projectile) _projectile))))

    
(unless (fboundp 'jm_getDrops_0) (defgeneric jm_getDrops_0 (this)))
(defmethod jm_getDrops_0 ((this Aggression))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_drops)))))

    
(unless (fboundp 'jm_setDrops_1) (defgeneric jm_setDrops_1 (this p1)))
(defmethod jm_setDrops_1 ((this Aggression) _drops)
  (declare (ignorable this _drops))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_drops) _drops))))


(JR.classPackage "Aggression" "org.allbinary.game.layer")

