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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapCellPositionArea (GeographicMapCellPositionAreaBase)
  ((f_cellPositionsUtil :initform nil)
   (f_layerCoveringCellPositionsUtil :initform nil)
   (f_reusableOccupyingGeographicMapCellPositionList :initform nil)
   (f_reusableSurroundingGeographicMapCellPositionList :initform nil)
   (f_surroundingCircularIndexUtil :initform nil)
   (f_layerInterface :initform nil)
   (f_LIST :initform nil)
   (f_occupyingGeographicMapCellPositionList :initform nil)
   (f_surroundingGeographicMapCellPositionList :initform nil)))

    
(defun GeographicMapCellPositionArea.jnew_1 (_layerInterface)
  (declare (ignorable _layerInterface))
  (let ((this (make-instance 'GeographicMapCellPositionArea)))
    (GeographicMapCellPositionArea.jinit_1 this _layerInterface)
    this))

(defun GeographicMapCellPositionArea.jinit_1 (this _layerInterface)
  (declare (ignorable this _layerInterface))
  (JR.superInit "GeographicMapCellPositionAreaBase" 0 this)
    (setf (slot-value this 'f_cellPositionsUtil) (CellPositionsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_layerCoveringCellPositionsUtil) (LayerCoveringCellPositionsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_reusableOccupyingGeographicMapCellPositionList) (BasicArrayListS.jnew_1 4))
    (setf (slot-value this 'f_reusableSurroundingGeographicMapCellPositionList) (BasicArrayListS.jnew_1 12))
    (setf (slot-value this 'f_surroundingCircularIndexUtil) (CircularIndexUtil.jm_createInstance_1 0))
    
    (setf (slot-value this 'f_LIST) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_occupyingGeographicMapCellPositionList) (slot-value this 'f_LIST))
    (setf (slot-value this 'f_surroundingGeographicMapCellPositionList) (slot-value this 'f_LIST))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_layerInterface) _layerInterface)))
  this)

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this GeographicMapCellPositionArea) _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_occupyingGeographicMapCellPositionList) (jm_getAllXY_5 (slot-value this 'f_layerCoveringCellPositionsUtil) _geographicMapInterface (slot-value this 'f_layerInterface) (jm_getXP_0 (slot-value this 'f_layerInterface)) (jm_getYP_0 (slot-value this 'f_layerInterface)) (slot-value this 'f_reusableOccupyingGeographicMapCellPositionList)))
        (setf (slot-value this 'f_surroundingGeographicMapCellPositionList) (jm_getAllSurrounding_3 (slot-value this 'f_cellPositionsUtil) _geographicMapInterface (slot-value this 'f_occupyingGeographicMapCellPositionList) (slot-value this 'f_reusableSurroundingGeographicMapCellPositionList)))
        (jm_setSize_1 (slot-value this 'f_surroundingCircularIndexUtil) (jm_size_0 (slot-value this 'f_surroundingGeographicMapCellPositionList))))))

    
(unless (fboundp 'jm_getOccupyingGeographicMapCellPositionList_0) (defgeneric jm_getOccupyingGeographicMapCellPositionList_0 (this)))
(defmethod jm_getOccupyingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionArea))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_occupyingGeographicMapCellPositionList)))))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this GeographicMapCellPositionArea))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_surroundingGeographicMapCellPositionList)))))

    
(unless (fboundp 'jm_getNextSurroundingGeographicMapCellPosition_0) (defgeneric jm_getNextSurroundingGeographicMapCellPosition_0 (this)))
(defmethod jm_getNextSurroundingGeographicMapCellPosition_0 ((this GeographicMapCellPositionArea))
  (declare (ignorable this))
  (let (_geographicMapCellPosition)
  (declare (ignorable _geographicMapCellPosition))
    (block jreturn
        (setf _geographicMapCellPosition (jm_get_1 (slot-value this 'f_surroundingGeographicMapCellPositionList) (jm_getIndex_0 (slot-value this 'f_surroundingCircularIndexUtil))))
        (jm_next_0 (slot-value this 'f_surroundingCircularIndexUtil))
        (return-from jreturn _geographicMapCellPosition))))
(JR.inheritStatics "GeographicMapCellPositionArea" "GeographicMapCellPositionAreaBase")


(JR.classPackage "GeographicMapCellPositionArea" "org.allbinary.game.layer")

