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
;;;; package org.allbinary.game.behavior.topview

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass CharacterFrictionProperties (FrictionProperties)
  ((f_WATER_FRICTION_NOMINATOR :initform 0)
   (f_AIR_FRICTION_NOMINATOR :initform 0)
   (f_COLLISION_FRICTION_NOMINATOR :initform 0)))

    
(defun CharacterFrictionProperties.jnew_3 (_airFriction _waterFriction _collisionFriction)
  (declare (ignorable _airFriction _waterFriction _collisionFriction))
  (let ((this (make-instance 'CharacterFrictionProperties)))
    (CharacterFrictionProperties.jinit_3 this _airFriction _waterFriction _collisionFriction)
    this))

(defun CharacterFrictionProperties.jinit_3 (this _airFriction _waterFriction _collisionFriction)
  (declare (ignorable this _airFriction _waterFriction _collisionFriction))
  (JR.superInit "FrictionProperties" 0 this)
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_AIR_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _airFriction)))
        (setf (slot-value this 'f_COLLISION_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _collisionFriction)))
        (setf (slot-value this 'f_WATER_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) _waterFriction)))))
  this)

    
(unless (fboundp 'jm_getWATER_FRICTION_NOMINATOR_0) (defgeneric jm_getWATER_FRICTION_NOMINATOR_0 (this)))
(defmethod jm_getWATER_FRICTION_NOMINATOR_0 ((this CharacterFrictionProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_WATER_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getAIR_FRICTION_NOMINATOR_0) (defgeneric jm_getAIR_FRICTION_NOMINATOR_0 (this)))
(defmethod jm_getAIR_FRICTION_NOMINATOR_0 ((this CharacterFrictionProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_AIR_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getCOLLISION_FRICTION_NOMINATOR_0) (defgeneric jm_getCOLLISION_FRICTION_NOMINATOR_0 (this)))
(defmethod jm_getCOLLISION_FRICTION_NOMINATOR_0 ((this CharacterFrictionProperties))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_COLLISION_FRICTION_NOMINATOR)))))
(JR.inheritStatics "CharacterFrictionProperties" "FrictionProperties")


(JR.classPackage "CharacterFrictionProperties" "org.allbinary.game.behavior.topview")

