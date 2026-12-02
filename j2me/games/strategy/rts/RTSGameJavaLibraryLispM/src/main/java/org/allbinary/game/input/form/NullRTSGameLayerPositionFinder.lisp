;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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

(defclass NullRTSGameLayerPositionFinder (JObject)
  ())

(defvar NullRTSGameLayerPositionFinder.jcell_instance :jnone)
(defun NullRTSGameLayerPositionFinder.jstatic_instance ()
  (when (eq NullRTSGameLayerPositionFinder.jcell_instance :jnone) (setf NullRTSGameLayerPositionFinder.jcell_instance (NullRTSGameLayerPositionFinder.jnew_0)))
  NullRTSGameLayerPositionFinder.jcell_instance)
(defun (setf NullRTSGameLayerPositionFinder.jstatic_instance) (value) (setf NullRTSGameLayerPositionFinder.jcell_instance value))

    
(defun NullRTSGameLayerPositionFinder.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (NullRTSGameLayerPositionFinder.jstatic_instance)))))

    
(defun NullRTSGameLayerPositionFinder.jnew_0 ()
  (let ((this (make-instance 'NullRTSGameLayerPositionFinder)))
    (NullRTSGameLayerPositionFinder.jinit_0 this)
    this))

(defun NullRTSGameLayerPositionFinder.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getLayerInterface_1) (defgeneric jm_getLayerInterface_1 (this p1)))
(defmethod jm_getLayerInterface_1 ((this NullRTSGameLayerPositionFinder) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_layerInterface)
  (declare (ignorable _layerInterface))
    (block jreturn
        (setf _layerInterface (jm_getLayerInterface_1 (DropCellPositionHistory.jm_getInstance_0) _geographicMapCellPosition))
        (return-from jreturn _layerInterface))))
(JR.inheritStatics "NullRTSGameLayerPositionFinder" "LayerPositionFinderInterface")


(JR.classPackage "NullRTSGameLayerPositionFinder" "org.allbinary.game.input.form")

