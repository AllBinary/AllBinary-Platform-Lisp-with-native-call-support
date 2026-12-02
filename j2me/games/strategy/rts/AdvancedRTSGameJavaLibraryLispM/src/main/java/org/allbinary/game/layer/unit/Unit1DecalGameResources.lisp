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
;;;; package org.allbinary.game.layer.unit

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass Unit1DecalGameResources (BasicGameResources)
  ())

(defvar Unit1DecalGameResources.jcell_instance :jnone)
(defun Unit1DecalGameResources.jstatic_instance ()
  (when (eq Unit1DecalGameResources.jcell_instance :jnone) (setf Unit1DecalGameResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  Unit1DecalGameResources.jcell_instance)
(defun (setf Unit1DecalGameResources.jstatic_instance) (value) (setf Unit1DecalGameResources.jcell_instance value))

    
(defun Unit1DecalGameResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (Unit1DecalGameResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (Unit1DecalGameResources.jstatic_instance) (Unit1DecalGameResources.jnew_0))))
        (return-from jreturn (Unit1DecalGameResources.jstatic_instance)))))

    
(defun Unit1DecalGameResources.jnew_0 ()
  (let ((this (make-instance 'Unit1DecalGameResources)))
    (Unit1DecalGameResources.jinit_0 this)
    this))

(defun Unit1DecalGameResources.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicGameResources" 0 this)
  (let (_ROOT _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX _SIZE)
  (declare (ignorable _ROOT _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX _SIZE))
    (block jreturn
        (setf _ROOT "/unit_decal")
        (setf _SMALL "_20_by_20.png")
        (setf _MEDIUM _SMALL)
        (setf _SIZE_FOUR _SMALL)
        (setf _SIZE_FIVE _SMALL)
        (setf _SIZE_SIX _SMALL)
        (setf _SIZE (vector _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX))
        (jm_init_2 this _ROOT _SIZE)))
  this)

    
(unless (fboundp 'jm_append_2) (defgeneric jm_append_2 (this p1 p2)))
(defmethod jm_append_2 ((this Unit1DecalGameResources) _ROOT _sizeString)
  (declare (ignorable this _ROOT _sizeString))
  (let ()
    (block jreturn
        (call-next-method this _ROOT _sizeString))))

    
(unless (fboundp 'jm_getString_0) (defgeneric jm_getString_0 (this)))
(defmethod jm_getString_0 ((this Unit1DecalGameResources))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (return-from jreturn (jm_getStringForFeature_1 (GameGraphicsResourceUtil.jm_getInstance_0) (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_SPRITE_QUARTER_ROTATION_GRAPHICS))))
            (progn
            (return-from jreturn (call-next-method this)))))))
(JR.inheritStatics "Unit1DecalGameResources" "BasicGameResources")


(JR.classPackage "Unit1DecalGameResources" "org.allbinary.game.layer.unit")

