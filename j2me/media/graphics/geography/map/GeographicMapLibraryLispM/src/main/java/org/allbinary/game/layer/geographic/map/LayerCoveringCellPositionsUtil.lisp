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

(defclass LayerCoveringCellPositionsUtil (JObject)
  ((f_cellPositionsUtil :initform nil)))

(defvar LayerCoveringCellPositionsUtil.jcell_instance :jnone)
(defun LayerCoveringCellPositionsUtil.jstatic_instance ()
  (when (eq LayerCoveringCellPositionsUtil.jcell_instance :jnone) (setf LayerCoveringCellPositionsUtil.jcell_instance (LayerCoveringCellPositionsUtil.jnew_0)))
  LayerCoveringCellPositionsUtil.jcell_instance)
(defun (setf LayerCoveringCellPositionsUtil.jstatic_instance) (value) (setf LayerCoveringCellPositionsUtil.jcell_instance value))

(defun LayerCoveringCellPositionsUtil.jnew_0 ()
  (let ((this (make-instance 'LayerCoveringCellPositionsUtil)))
    (LayerCoveringCellPositionsUtil.jinit_0 this)
    this))

(defun LayerCoveringCellPositionsUtil.jinit_0 (this)
    (setf (slot-value this 'f_cellPositionsUtil) (CellPositionsUtil.jm_getInstance_0))
  this)

    
(defun LayerCoveringCellPositionsUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (LayerCoveringCellPositionsUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getAllXY_5) (defgeneric jm_getAllXY_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_getAllXY_5 ((this LayerCoveringCellPositionsUtil) _geographicMapInterface _layerInterface _x _y _reusableList)
  (declare (ignorable this _geographicMapInterface _layerInterface _x _y _reusableList))
  (let (_topLeftGeographicMapCellPosition)
  (declare (ignorable _topLeftGeographicMapCellPosition))
    (block jreturn
        (setf _topLeftGeographicMapCellPosition (jm_getCellPositionAtXY_2 _geographicMapInterface _x _y))
        (return-from jreturn (jm_getAll_4 this _geographicMapInterface _topLeftGeographicMapCellPosition _layerInterface _reusableList)))))

    
(unless (fboundp 'jm_getAll_4) (defgeneric jm_getAll_4 (this p1 p2 p3 p4)))
(defmethod jm_getAll_4 ((this LayerCoveringCellPositionsUtil) _geographicMapInterface _topLeftGeographicMapCellPosition _layerInterface _reusableList)
  (declare (ignorable this _geographicMapInterface _topLeftGeographicMapCellPosition _layerInterface _reusableList))
  (let (_columns _rows)
  (declare (ignorable _columns _rows))
    (block jreturn
        (jm_clear_0 _reusableList)
        (setf _columns (JR.idiv (jm_getWidth_0 _layerInterface) (jm_getCellWidth_0 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))))
        (setf _rows (JR.idiv (jm_getHeight_0 _layerInterface) (jm_getCellHeight_0 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))))
        (if (= _columns 0)
            (progn
            (setf _columns 1)))
        (if (= _rows 0)
            (progn
            (setf _rows 1)))
        (return-from jreturn (jm_getAll_5 (slot-value this 'f_cellPositionsUtil) _geographicMapInterface _topLeftGeographicMapCellPosition _columns _rows _reusableList)))))


(JR.classPackage "LayerCoveringCellPositionsUtil" "org.allbinary.game.layer.geographic.map")

