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
;;;; package org.allbinary.game.input.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AdvancedRTSGameLayerPositionFinder (JObject)
  ())

(defvar AdvancedRTSGameLayerPositionFinder.jcell_instance :jnone)
(defun AdvancedRTSGameLayerPositionFinder.jstatic_instance ()
  (when (eq AdvancedRTSGameLayerPositionFinder.jcell_instance :jnone) (setf AdvancedRTSGameLayerPositionFinder.jcell_instance (AdvancedRTSGameLayerPositionFinder.jnew_0)))
  AdvancedRTSGameLayerPositionFinder.jcell_instance)
(defun (setf AdvancedRTSGameLayerPositionFinder.jstatic_instance) (value) (setf AdvancedRTSGameLayerPositionFinder.jcell_instance value))

    
(defun AdvancedRTSGameLayerPositionFinder.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (AdvancedRTSGameLayerPositionFinder.jstatic_instance)))))

    
(defun AdvancedRTSGameLayerPositionFinder.jnew_0 ()
  (let ((this (make-instance 'AdvancedRTSGameLayerPositionFinder)))
    (AdvancedRTSGameLayerPositionFinder.jinit_0 this)
    this))

(defun AdvancedRTSGameLayerPositionFinder.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getLayerInterface_1) (defgeneric jm_getLayerInterface_1 (this p1)))
(defmethod jm_getLayerInterface_1 ((this AdvancedRTSGameLayerPositionFinder) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_layerInterface)
  (declare (ignorable _layerInterface))
    (block jreturn
        (setf _layerInterface (jm_getLayerInterface_1 (DropCellPositionHistory.jm_getInstance_0) _geographicMapCellPosition))
        (if (eq _layerInterface (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
            (progn
            (setf _layerInterface (jm_getLayerInterface_1 (WaypointCellPositionHistory.jm_getInstance_0) _geographicMapCellPosition))))
        (return-from jreturn _layerInterface))))
(JR.inheritStatics "AdvancedRTSGameLayerPositionFinder" "LayerPositionFinderInterface")


(JR.classPackage "AdvancedRTSGameLayerPositionFinder" "org.allbinary.game.input.form")

