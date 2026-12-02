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
;;;; package org.allbinary.media.graphics.geography.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass CellPositionsUtil (JObject)
  ((f_reusableSingleThreadedSurroundingList :initform nil)
   (f_surroundArray :initform nil)))

(defvar CellPositionsUtil.jcell_instance :jnone)
(defun CellPositionsUtil.jstatic_instance ()
  (when (eq CellPositionsUtil.jcell_instance :jnone) (setf CellPositionsUtil.jcell_instance (CellPositionsUtil.jnew_0)))
  CellPositionsUtil.jcell_instance)
(defun (setf CellPositionsUtil.jstatic_instance) (value) (setf CellPositionsUtil.jcell_instance value))

(defun CellPositionsUtil.jnew_0 ()
  (let ((this (make-instance 'CellPositionsUtil)))
    (CellPositionsUtil.jinit_0 this)
    this))

(defun CellPositionsUtil.jinit_0 (this)
    (setf (slot-value this 'f_reusableSingleThreadedSurroundingList) (BasicArrayListS.jnew_1 8))
    (setf (slot-value this 'f_surroundArray) (vector (vector (JR.i32 (- 1)) (JR.i32 (- 1))) (vector 0 (JR.i32 (- 1))) (vector 1 (JR.i32 (- 1))) (vector (JR.i32 (- 1)) 1) (vector 0 1) (vector 1 1) (vector 1 0) (vector (JR.i32 (- 1)) 0)))
  this)

    
(defun CellPositionsUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (CellPositionsUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getAll_5) (defgeneric jm_getAll_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_getAll_5 ((this CellPositionsUtil) _geographicMapInterface _topRightGeographicMapCellPosition _columns _rows _reusableList)
  (declare (ignorable this _geographicMapInterface _topRightGeographicMapCellPosition _columns _rows _reusableList))
  (let (_geographicMapCellPositionFactory _lastColumn _lastRow _geographicMapCellPosition _columnIndex _rowIndex)
  (declare (ignorable _geographicMapCellPositionFactory _lastColumn _lastRow _geographicMapCellPosition _columnIndex _rowIndex))
    (block jreturn
        (jm_clear_0 _reusableList)
        (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
        (setf _lastColumn (JR.i32 (+ (jm_getColumn_0 _topRightGeographicMapCellPosition) _columns)))
        (setf _lastRow (JR.i32 (+ (jm_getRow_0 _topRightGeographicMapCellPosition) _rows)))
        (if (or (and (> _columns 1) (> _lastColumn (jm_getColumns_0 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface)))) (and (> _rows 1) (> _lastRow (jm_getRows_0 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface)))))
            (progn
            (return-from jreturn _reusableList)))
        (progn
            (setf _rowIndex 0)
            (block jbreak (loop while (< _rowIndex _rows) do
                (block jcontinue
            (progn
                (setf _columnIndex 0)
                (block jbreak (loop while (< _columnIndex _columns) do
                    (block jcontinue
                (setf _geographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory (JR.i32 (+ (jm_getColumn_0 _topRightGeographicMapCellPosition) _columnIndex)) (JR.i32 (+ (jm_getRow_0 _topRightGeographicMapCellPosition) _rowIndex))))
                (jm_add_1 _reusableList _geographicMapCellPosition))
                    (setf _columnIndex (JR.i32 (+ _columnIndex 1)))))))
                (setf _rowIndex (JR.i32 (+ _rowIndex 1))))))
        (return-from jreturn _reusableList))))

    
(unless (fboundp 'jm_getAllSurrounding_3) (defgeneric jm_getAllSurrounding_3 (this p1 p2 p3)))
(defmethod jm_getAllSurrounding_3 ((this CellPositionsUtil) _geographicMapInterface _occupyList _reusableList)
  (declare (ignorable this _geographicMapInterface _occupyList _reusableList))
  (let (_layerGeographicMapCellPosition _surroundingGeographicMapCellPositionList _geographicMapCellPosition _index2 _index)
  (declare (ignorable _layerGeographicMapCellPosition _surroundingGeographicMapCellPositionList _geographicMapCellPosition _index2 _index))
    (block jreturn
        (jm_clear_0 _reusableList)
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _occupyList) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _layerGeographicMapCellPosition (jm_get_1 _occupyList _index))
            (setf _surroundingGeographicMapCellPositionList (jm_getAllSurroundingAt_3 this _geographicMapInterface _layerGeographicMapCellPosition (slot-value this 'f_reusableSingleThreadedSurroundingList)))
            (progn
                (setf _index2 (JR.i32 (- (jm_size_0 _surroundingGeographicMapCellPositionList) 1)))
                (block jbreak (loop while (>= _index2 0) do
                    (block jcontinue
                (setf _geographicMapCellPosition (jm_get_1 _surroundingGeographicMapCellPositionList _index2))
                (if (and (not (jm_contains_1 _reusableList _geographicMapCellPosition)) (not (jm_contains_1 _occupyList _geographicMapCellPosition)))
                    (progn
                    (jm_add_1 _reusableList _geographicMapCellPosition))))
                    (setf _index2 (JR.i32 (- _index2 1)))))))
                (setf _index (JR.i32 (- _index 1))))))
        (return-from jreturn _reusableList))))

    
(unless (fboundp 'jm_getAllSurroundingAt_3) (defgeneric jm_getAllSurroundingAt_3 (this p1 p2 p3)))
(defmethod jm_getAllSurroundingAt_3 ((this CellPositionsUtil) _geographicMapInterface _layerGeographicMapCellPosition _reusableSurroundingList)
  (declare (ignorable this _geographicMapInterface _layerGeographicMapCellPosition _reusableSurroundingList))
  (let (_geographicMapCellPositionFactory _tiledLayer _row _column _geographicMapCellPosition _index)
  (declare (ignorable _geographicMapCellPositionFactory _tiledLayer _row _column _geographicMapCellPosition _index))
    (block jreturn
        (jm_clear_0 _reusableSurroundingList)
        (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 _geographicMapInterface))
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf _row 0)
        (setf _column 0)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index 8) do
                (block jcontinue
            (setf _column (JR.i32 (+ (jm_getColumn_0 _layerGeographicMapCellPosition) (aref (aref (slot-value this 'f_surroundArray) _index) 0))))
            (setf _row (JR.i32 (+ (jm_getRow_0 _layerGeographicMapCellPosition) (aref (aref (slot-value this 'f_surroundArray) _index) 1))))
            (if (jm_isOnTileLayer_2 _tiledLayer _column _row)
                (progn
                (setf _geographicMapCellPosition (jm_getAt_2 _geographicMapCellPositionFactory _column _row))
                (jm_add_1 _reusableSurroundingList _geographicMapCellPosition))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _reusableSurroundingList))))


(JR.classPackage "CellPositionsUtil" "org.allbinary.media.graphics.geography.map")

