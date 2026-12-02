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
;;;; package org.allbinary.media.graphics.geography.map.drop

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass DropCellPositionGeneratorInterface (JObject)
  ())

(defun DropCellPositionGeneratorInterface.jnew_0 ()
  (let ((this (make-instance 'DropCellPositionGeneratorInterface)))
    (DropCellPositionGeneratorInterface.jinit_0 this)
    this))

(defun DropCellPositionGeneratorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this DropCellPositionGeneratorInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_update_2) (defgeneric jm_update_2 (this p1 p2)))
(defmethod jm_update_2 ((this DropCellPositionGeneratorInterface) _allBinaryGameLayerManager _geographicMapInterface)
  (declare (ignorable this _allBinaryGameLayerManager _geographicMapInterface))
  (error (JR.newException "AbstractMethodError" "update")))

    
(unless (fboundp 'jm_processTick_1) (defgeneric jm_processTick_1 (this p1)))
(defmethod jm_processTick_1 ((this DropCellPositionGeneratorInterface) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (error (JR.newException "AbstractMethodError" "processTick")))

    
(unless (fboundp 'jm_isDropAllowedAt_1) (defgeneric jm_isDropAllowedAt_1 (this p1)))
(defmethod jm_isDropAllowedAt_1 ((this DropCellPositionGeneratorInterface) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (error (JR.newException "AbstractMethodError" "isDropAllowedAt")))


(JR.classPackage "DropCellPositionGeneratorInterface" "org.allbinary.media.graphics.geography.map.drop")

