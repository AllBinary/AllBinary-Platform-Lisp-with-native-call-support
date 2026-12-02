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
;;;; package org.allbinary.layer.relationship

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass MiddleRelativeLayerRelationship (RelativeLayerRelationship)
  ())

    
(defun MiddleRelativeLayerRelationship.jnew_1 (_layer)
  (declare (ignorable _layer))
  (let ((this (make-instance 'MiddleRelativeLayerRelationship)))
    (MiddleRelativeLayerRelationship.jinit_1 this _layer)
    this))

(defun MiddleRelativeLayerRelationship.jinit_1 (this _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (progn (JR.superInit "RelativeLayerRelationship" 3 this _layer (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getHalfWidth_0 _layer) (jm_getHalfHeight_0 _layer)) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))) nil)))
  this)
(JR.inheritStatics "MiddleRelativeLayerRelationship" "RelativeLayerRelationship")


(JR.classPackage "MiddleRelativeLayerRelationship" "org.allbinary.layer.relationship")

