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

(defclass DropCellPositionHistory (JObject)
  ((f_cellPositionFactory :initform nil)
   (f_positionList :initform nil)
   (f_layerList :initform nil)))

(defvar DropCellPositionHistory.jcell_SINGLETON :jnone)
(defun DropCellPositionHistory.jstatic_SINGLETON ()
  (when (eq DropCellPositionHistory.jcell_SINGLETON :jnone) (setf DropCellPositionHistory.jcell_SINGLETON (DropCellPositionHistory.jnew_0)))
  DropCellPositionHistory.jcell_SINGLETON)
(defun (setf DropCellPositionHistory.jstatic_SINGLETON) (value) (setf DropCellPositionHistory.jcell_SINGLETON value))

(defun DropCellPositionHistory.jnew_0 ()
  (let ((this (make-instance 'DropCellPositionHistory)))
    (DropCellPositionHistory.jinit_0 this)
    this))

(defun DropCellPositionHistory.jinit_0 (this)
    (setf (slot-value this 'f_cellPositionFactory) (CellPositionFactory.jm_getInstance_0))
    (setf (slot-value this 'f_positionList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_layerList) (BasicArrayListD.jnew_0))
  this)

    
(defun DropCellPositionHistory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (DropCellPositionHistory.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_add_2) (defgeneric jm_add_2 (this p1 p2)))
(defmethod jm_add_2 ((this DropCellPositionHistory) _cellPosition _layerInterface)
  (declare (ignorable this _cellPosition _layerInterface))
  (let ()
    (block jreturn
        (jm_add_1 (slot-value this 'f_positionList) _cellPosition)
        (jm_add_1 (slot-value this 'f_layerList) _layerInterface))))

    
(unless (fboundp 'jm_addAll_2) (defgeneric jm_addAll_2 (this p1 p2)))
(defmethod jm_addAll_2 ((this DropCellPositionHistory) _list _layerInterface)
  (declare (ignorable this _list _layerInterface))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (jm_add_2 this (jm_get_1 _list _index) _layerInterface))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_remove_1) (defgeneric jm_remove_1 (this p1)))
(defmethod jm_remove_1 ((this DropCellPositionHistory) _cellPosition)
  (declare (ignorable this _cellPosition))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (setf _index (jm_indexOf_1 (slot-value this 'f_positionList) _cellPosition))
        (if (>= _index 0)
            (progn
            (jm_removeAt_1 (slot-value this 'f_positionList) _index)
            (jm_removeAt_1 (slot-value this 'f_layerList) _index))))))

    
(unless (fboundp 'jm_removeAll_1) (defgeneric jm_removeAll_1 (this p1)))
(defmethod jm_removeAll_1 ((this DropCellPositionHistory) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (setf _index 0)
        (block jbreak (loop while (/= _index (JR.i32 (- 1))) do
                (block jcontinue
            (setf _index (jm_indexOf_1 (slot-value this 'f_layerList) _layerInterface))
            (if (>= _index 0)
                (progn
                (jm_removeAt_1 (slot-value this 'f_positionList) _index)
                (jm_removeAt_1 (slot-value this 'f_layerList) _index)))))))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this DropCellPositionHistory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (slot-value this 'f_positionList))
        (jm_clear_0 (slot-value this 'f_layerList)))))

    
(unless (fboundp 'jm_isCellPositionWithDrop_1) (defgeneric jm_isCellPositionWithDrop_1 (this p1)))
(defmethod jm_isCellPositionWithDrop_1 ((this DropCellPositionHistory) _cellPosition)
  (declare (ignorable this _cellPosition))
  (let ()
    (block jreturn
        (return-from jreturn (jm_contains_1 (slot-value this 'f_positionList) _cellPosition)))))

    
(unless (fboundp 'jm_anyCellPositionWithDrop_1) (defgeneric jm_anyCellPositionWithDrop_1 (this p1)))
(defmethod jm_anyCellPositionWithDrop_1 ((this DropCellPositionHistory) _list)
  (declare (ignorable this _list))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (if (jm_isCellPositionWithDrop_1 this (jm_get_1 _list _index))
                (progn
                (return-from jreturn t))))
                (setf _index (JR.i32 (- _index 1))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getCellPositionWithDrop_1) (defgeneric jm_getCellPositionWithDrop_1 (this p1)))
(defmethod jm_getCellPositionWithDrop_1 ((this DropCellPositionHistory) _list)
  (declare (ignorable this _list))
  (let (_cellPosition _index)
  (declare (ignorable _cellPosition _index))
    (block jreturn
        (setf _cellPosition nil)
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _cellPosition (jm_get_1 _list _index))
            (if (jm_isCellPositionWithDrop_1 this _cellPosition)
                (progn
                (return-from jreturn _cellPosition))))
                (setf _index (JR.i32 (- _index 1))))))
        (return-from jreturn (slot-value (slot-value this 'f_cellPositionFactory) 'f_NONE)))))

    
(unless (fboundp 'jm_getLayerInterface_1) (defgeneric jm_getLayerInterface_1 (this p1)))
(defmethod jm_getLayerInterface_1 ((this DropCellPositionHistory) _cellPosition)
  (declare (ignorable this _cellPosition))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (setf _index (jm_indexOf_1 (slot-value this 'f_positionList) _cellPosition))
        (if (>= _index 0)
            (progn
            (return-from jreturn (jm_get_1 (slot-value this 'f_layerList) _index)))
            (progn
            (return-from jreturn (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)))))))


(JR.classPackage "DropCellPositionHistory" "org.allbinary.media.graphics.geography.map.drop")

