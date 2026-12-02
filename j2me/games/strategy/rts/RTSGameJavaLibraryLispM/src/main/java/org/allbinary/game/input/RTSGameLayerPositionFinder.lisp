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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RTSGameLayerPositionFinder (JObject)
  ())

(defvar RTSGameLayerPositionFinder.jcell_instance :jnone)
(defun RTSGameLayerPositionFinder.jstatic_instance ()
  (when (eq RTSGameLayerPositionFinder.jcell_instance :jnone) (setf RTSGameLayerPositionFinder.jcell_instance (RTSGameLayerPositionFinder.jnew_0)))
  RTSGameLayerPositionFinder.jcell_instance)
(defun (setf RTSGameLayerPositionFinder.jstatic_instance) (value) (setf RTSGameLayerPositionFinder.jcell_instance value))

    
(defun RTSGameLayerPositionFinder.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RTSGameLayerPositionFinder.jstatic_instance)))))

    
(defun RTSGameLayerPositionFinder.jnew_0 ()
  (let ((this (make-instance 'RTSGameLayerPositionFinder)))
    (RTSGameLayerPositionFinder.jinit_0 this)
    this))

(defun RTSGameLayerPositionFinder.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getLayerInterface_1) (defgeneric jm_getLayerInterface_1 (this p1)))
(defmethod jm_getLayerInterface_1 ((this RTSGameLayerPositionFinder) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getLayerInterface_1 (DropCellPositionHistory.jm_getInstance_0) _geographicMapCellPosition)))))
(JR.inheritStatics "RTSGameLayerPositionFinder" "LayerPositionFinderInterface")


(JR.classPackage "RTSGameLayerPositionFinder" "org.allbinary.game.input")

