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

(defclass Unit3DecalGameResources (BasicGameResources)
  ())

(defvar Unit3DecalGameResources.jcell_instance :jnone)
(defun Unit3DecalGameResources.jstatic_instance ()
  (when (eq Unit3DecalGameResources.jcell_instance :jnone) (setf Unit3DecalGameResources.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  Unit3DecalGameResources.jcell_instance)
(defun (setf Unit3DecalGameResources.jstatic_instance) (value) (setf Unit3DecalGameResources.jcell_instance value))

    
(defun Unit3DecalGameResources.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (Unit3DecalGameResources.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (Unit3DecalGameResources.jstatic_instance) (Unit3DecalGameResources.jnew_0))))
        (return-from jreturn (Unit3DecalGameResources.jstatic_instance)))))

    
(defun Unit3DecalGameResources.jnew_0 ()
  (let ((this (make-instance 'Unit3DecalGameResources)))
    (Unit3DecalGameResources.jinit_0 this)
    this))

(defun Unit3DecalGameResources.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BasicGameResources" 0 this)
  (let (_ROOT _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX _SIZE)
  (declare (ignorable _ROOT _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX _SIZE))
    (block jreturn
        (setf _ROOT "/unit_decal")
        (setf _SMALL "_40_by_40.png")
        (setf _MEDIUM _SMALL)
        (setf _SIZE_FOUR _SMALL)
        (setf _SIZE_FIVE _SMALL)
        (setf _SIZE_SIX _SMALL)
        (setf _SIZE (vector _SMALL _MEDIUM _SIZE_FOUR _SIZE_FIVE _SIZE_SIX))
        (jm_init_2 this _ROOT _SIZE)))
  this)

    
(unless (fboundp 'jm_append_2) (defgeneric jm_append_2 (this p1 p2)))
(defmethod jm_append_2 ((this Unit3DecalGameResources) _ROOT _sizeString)
  (declare (ignorable this _ROOT _sizeString))
  (let ()
    (block jreturn
        (call-next-method this _ROOT _sizeString))))

    
(unless (fboundp 'jm_getString_0) (defgeneric jm_getString_0 (this)))
(defmethod jm_getString_0 ((this Unit3DecalGameResources))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (return-from jreturn (jm_getStringForFeature_1 (GameGraphicsResourceUtil.jm_getInstance_0) (slot-value (GraphicsFeatureFactory.jm_getInstance_0) 'f_SPRITE_QUARTER_ROTATION_GRAPHICS))))
            (progn
            (return-from jreturn (call-next-method this)))))))
(JR.inheritStatics "Unit3DecalGameResources" "BasicGameResources")


(JR.classPackage "Unit3DecalGameResources" "org.allbinary.game.layer.unit")

