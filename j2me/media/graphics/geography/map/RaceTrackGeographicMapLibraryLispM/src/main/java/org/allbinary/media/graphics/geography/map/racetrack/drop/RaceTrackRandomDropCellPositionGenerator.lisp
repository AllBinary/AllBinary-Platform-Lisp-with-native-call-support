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
;;;; package org.allbinary.media.graphics.geography.map.racetrack.drop

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RaceTrackRandomDropCellPositionGenerator (RaceTrackDropCellPositionGenerator)
  ((f_myRandomFactory :initform nil)
   (f_cellsPerRowOrColumn :initform 0)
   (f_totalCells :initform 0)
   (f_rowArray :initform nil)
   (f_columnArray :initform nil)
   (f_cellWidth :initform 0)
   (f_cellHeight :initform 0)))

(defvar RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON :jnone)
(defun RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON ()
  (when (eq RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON :jnone) (setf RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON (RaceTrackRandomDropCellPositionGenerator.jnew_0)))
  RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON)
(defun (setf RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON) (value) (setf RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON value))

    
(defun RaceTrackRandomDropCellPositionGenerator.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON)))))

    
(defun RaceTrackRandomDropCellPositionGenerator.jnew_0 ()
  (let ((this (make-instance 'RaceTrackRandomDropCellPositionGenerator)))
    (RaceTrackRandomDropCellPositionGenerator.jinit_0 this)
    this))

(defun RaceTrackRandomDropCellPositionGenerator.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "RaceTrackDropCellPositionGenerator" 0 this)
    (setf (slot-value this 'f_myRandomFactory) (MyRandomFactory.jm_getInstance_0))
    (setf (slot-value this 'f_cellsPerRowOrColumn) 3)
    (setf (slot-value this 'f_totalCells) (JR.i32 (* (slot-value this 'f_cellsPerRowOrColumn) (slot-value this 'f_cellsPerRowOrColumn))))
    (setf (slot-value this 'f_rowArray) (vector 0 1 2 0 1 2 0 1 2))
    (setf (slot-value this 'f_columnArray) (vector 0 0 0 1 1 1 2 2 2))
    
    
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_update_2) (defgeneric jm_update_2 (this p1 p2)))
(defmethod jm_update_2 ((this RaceTrackRandomDropCellPositionGenerator) _allBinaryGameLayerManager _geographicMapInterface)
  (declare (ignorable this _allBinaryGameLayerManager _geographicMapInterface))
  (let (_tiledLayer)
  (declare (ignorable _tiledLayer))
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager _geographicMapInterface)
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf (slot-value this 'f_cellWidth) (JR.idiv (jm_getCellWidth_0 _tiledLayer) (slot-value this 'f_cellsPerRowOrColumn)))
        (setf (slot-value this 'f_cellHeight) (JR.idiv (jm_getCellHeight_0 _tiledLayer) (slot-value this 'f_cellsPerRowOrColumn))))))

    
(unless (fboundp 'jm_drop_2) (defgeneric jm_drop_2 (this p1 p2)))
(defmethod jm_drop_2 ((this RaceTrackRandomDropCellPositionGenerator) _allBinaryLayerManager _index)
  (declare (ignorable this _allBinaryLayerManager _index))
  (let (_geographicMapCellPosition _point _randomCell _row _column _x _y _pickedUpLayerInterfaceFactory _tiledLayer _pickupLayer)
  (declare (ignorable _geographicMapCellPosition _point _randomCell _row _column _x _y _pickedUpLayerInterfaceFactory _tiledLayer _pickupLayer))
    (block jreturn
        (setf _geographicMapCellPosition (jm_get_1 (slot-value this 'f_list) _index))
        (setf _point (jm_getPoint_0 _geographicMapCellPosition))
        (setf _randomCell (jm_getAbsoluteNextInt_1 (slot-value this 'f_myRandomFactory) (slot-value this 'f_totalCells)))
        (setf _row (aref (slot-value this 'f_rowArray) _randomCell))
        (setf _column (aref (slot-value this 'f_columnArray) _randomCell))
        (setf _x (JR.i32 (+ (jm_getX_0 _point) (JR.i32 (* _row (slot-value this 'f_cellWidth))))))
        (setf _y (JR.i32 (+ (jm_getY_0 _point) (JR.i32 (* _column (slot-value this 'f_cellHeight))))))
        (setf _pickedUpLayerInterfaceFactory (jm_getRandomInstance_0 (DropLayerFactory.jm_getInstance_0)))
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_raceTrackGeographicMap)))
        (setf _pickupLayer (jm_getInstanceXYZ_4 (PickupLayerCircularStaticPool.jm_getInstance_0) _pickedUpLayerInterfaceFactory _x _y (JR.i32 (+ (jm_getZP_0 _tiledLayer) 3))))
        (jm_setTiledLayer_1 _pickupLayer _tiledLayer)
        (jm_append_1 _allBinaryLayerManager _pickupLayer))))
(JR.inheritStatics "RaceTrackRandomDropCellPositionGenerator" "RaceTrackDropCellPositionGenerator")


(JR.classPackage "RaceTrackRandomDropCellPositionGenerator" "org.allbinary.media.graphics.geography.map.racetrack.drop")

