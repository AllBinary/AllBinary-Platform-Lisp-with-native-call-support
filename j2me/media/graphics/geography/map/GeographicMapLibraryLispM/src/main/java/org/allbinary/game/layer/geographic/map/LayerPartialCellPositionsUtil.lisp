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
;;;; package org.allbinary.game.layer.geographic.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass LayerPartialCellPositionsUtil (JObject)
  ())

(defvar LayerPartialCellPositionsUtil.jcell_instance :jnone)
(defun LayerPartialCellPositionsUtil.jstatic_instance ()
  (when (eq LayerPartialCellPositionsUtil.jcell_instance :jnone) (setf LayerPartialCellPositionsUtil.jcell_instance (LayerPartialCellPositionsUtil.jnew_0)))
  LayerPartialCellPositionsUtil.jcell_instance)
(defun (setf LayerPartialCellPositionsUtil.jstatic_instance) (value) (setf LayerPartialCellPositionsUtil.jcell_instance value))

(defun LayerPartialCellPositionsUtil.jnew_0 ()
  (let ((this (make-instance 'LayerPartialCellPositionsUtil)))
    (LayerPartialCellPositionsUtil.jinit_0 this)
    this))

(defun LayerPartialCellPositionsUtil.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getAll_3) (defgeneric jm_getAll_3 (this p1 p2 p3)))
(defmethod jm_getAll_3 ((this LayerPartialCellPositionsUtil) _geographicMapInterface _layerInterface _reusableList)
  (declare (ignorable this _geographicMapInterface _layerInterface _reusableList))
  (let (_topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition _bottomLeftGeographicMapCellPosition _bottomRightGeographicMapCellPosition)
  (declare (ignorable _topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition _bottomLeftGeographicMapCellPosition _bottomRightGeographicMapCellPosition))
    (block jreturn
        (jm_clear_0 _reusableList)
        (setf _topLeftGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 _geographicMapInterface (jm_getXP_0 _layerInterface) (jm_getYP_0 _layerInterface)))
        (setf _topRightGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 _geographicMapInterface (JR.i32 (+ (jm_getXP_0 _layerInterface) (jm_getWidth_0 _layerInterface))) (jm_getYP_0 _layerInterface)))
        (setf _bottomLeftGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 _geographicMapInterface (jm_getXP_0 _layerInterface) (JR.i32 (+ (jm_getYP_0 _layerInterface) (jm_getHeight_0 _layerInterface)))))
        (setf _bottomRightGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 _geographicMapInterface (JR.i32 (+ (jm_getXP_0 _layerInterface) (jm_getWidth_0 _layerInterface))) (JR.i32 (+ (jm_getYP_0 _layerInterface) (jm_getHeight_0 _layerInterface)))))
        (if (not (eq _topLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (jm_add_1 _reusableList _topLeftGeographicMapCellPosition)))
        (if (and (not (eq _topRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (eq _topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition)))
            (progn
            (jm_add_1 _reusableList _topRightGeographicMapCellPosition)))
        (if (and (not (eq _bottomLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (jm_contains_1 _reusableList _bottomLeftGeographicMapCellPosition)))
            (progn
            (jm_add_1 _reusableList _bottomLeftGeographicMapCellPosition)))
        (if (and (not (eq _bottomRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (jm_contains_1 _reusableList _bottomRightGeographicMapCellPosition)))
            (progn
            (jm_add_1 _reusableList _bottomRightGeographicMapCellPosition)))
        (return-from jreturn _reusableList))))

    
(unless (fboundp 'jm_getAllDXY_5) (defgeneric jm_getAllDXY_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_getAllDXY_5 ((this LayerPartialCellPositionsUtil) _geographicMapInterface _layerInterface _dx _dy _reusableList)
  (declare (ignorable this _geographicMapInterface _layerInterface _dx _dy _reusableList))
  (let (_topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition _bottomLeftGeographicMapCellPosition _bottomRightGeographicMapCellPosition)
  (declare (ignorable _topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition _bottomLeftGeographicMapCellPosition _bottomRightGeographicMapCellPosition))
    (block jreturn
        (jm_clear_0 _reusableList)
        (setf _topLeftGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 _geographicMapInterface (JR.i32 (+ (jm_getXP_0 _layerInterface) _dx)) (JR.i32 (+ (jm_getYP_0 _layerInterface) _dy))))
        (setf _topRightGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 _geographicMapInterface (JR.i32 (+ (JR.i32 (+ (jm_getXP_0 _layerInterface) (jm_getWidth_0 _layerInterface))) _dx)) (JR.i32 (+ (jm_getYP_0 _layerInterface) _dy))))
        (setf _bottomLeftGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 _geographicMapInterface (JR.i32 (+ (jm_getXP_0 _layerInterface) _dx)) (JR.i32 (+ (JR.i32 (+ (jm_getYP_0 _layerInterface) (jm_getHeight_0 _layerInterface))) _dy))))
        (setf _bottomRightGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 _geographicMapInterface (JR.i32 (+ (JR.i32 (+ (jm_getXP_0 _layerInterface) (jm_getWidth_0 _layerInterface))) _dx)) (JR.i32 (+ (JR.i32 (+ (jm_getYP_0 _layerInterface) (jm_getHeight_0 _layerInterface))) _dy))))
        (if (not (eq _topLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (jm_add_1 _reusableList _topLeftGeographicMapCellPosition)))
        (if (and (not (eq _topRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (eq _topLeftGeographicMapCellPosition _topRightGeographicMapCellPosition)))
            (progn
            (jm_add_1 _reusableList _topRightGeographicMapCellPosition)))
        (if (and (not (eq _bottomLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (jm_contains_1 _reusableList _bottomLeftGeographicMapCellPosition)))
            (progn
            (jm_add_1 _reusableList _bottomLeftGeographicMapCellPosition)))
        (if (and (not (eq _bottomRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (jm_contains_1 _reusableList _bottomRightGeographicMapCellPosition)))
            (progn
            (jm_add_1 _reusableList _bottomRightGeographicMapCellPosition)))
        (return-from jreturn _reusableList))))

    
(defun LayerPartialCellPositionsUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (LayerPartialCellPositionsUtil.jstatic_instance)))))


(JR.classPackage "LayerPartialCellPositionsUtil" "org.allbinary.game.layer.geographic.map")

