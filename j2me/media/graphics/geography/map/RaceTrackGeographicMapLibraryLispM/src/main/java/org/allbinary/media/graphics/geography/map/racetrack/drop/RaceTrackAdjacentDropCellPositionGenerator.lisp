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

(defclass RaceTrackAdjacentDropCellPositionGenerator (RaceTrackDropCellPositionGenerator)
  ((f_layerCoveringCellPositionsUtil :initform nil)
   (f_groupCommonFactory :initform nil)
   (f_surroundingCellPositions :initform nil)
   (f_hashtable :initform nil)
   (f_geographicMapDirectionUtil :initform nil)))

(defvar RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON :jnone)
(defun RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON ()
  (when (eq RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON :jnone) (setf RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON (RaceTrackAdjacentDropCellPositionGenerator.jnew_0)))
  RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON)
(defun (setf RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON) (value) (setf RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON value))

    
(defun RaceTrackAdjacentDropCellPositionGenerator.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON)))))

    
(defun RaceTrackAdjacentDropCellPositionGenerator.jnew_0 ()
  (let ((this (make-instance 'RaceTrackAdjacentDropCellPositionGenerator)))
    (RaceTrackAdjacentDropCellPositionGenerator.jinit_0 this)
    this))

(defun RaceTrackAdjacentDropCellPositionGenerator.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "RaceTrackDropCellPositionGenerator" 0 this)
    (setf (slot-value this 'f_layerCoveringCellPositionsUtil) (LayerCoveringCellPositionsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_groupCommonFactory) (GroupCommonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_surroundingCellPositions) (JR.newArray nil 4))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_geographicMapDirectionUtil) (GeographicMapDirectionUtil.jm_getInstance_0))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getFirstNonRoadAdjacentCellPosition_2) (defgeneric jm_getFirstNonRoadAdjacentCellPosition_2 (this p1 p2)))
(defmethod jm_getFirstNonRoadAdjacentCellPosition_2 ((this RaceTrackAdjacentDropCellPositionGenerator) _column _row)
  (declare (ignorable this _column _row))
  (let (_nonRoadGeographicMapCellPosition _geographicMapCellPositionFactory _baseRaceTrackGeographicMap _raceTrackGeographicMapCellTypeFactory _geographicMapCellPosition _raceTrackGeographicMapCellType _index)
  (declare (ignorable _nonRoadGeographicMapCellPosition _geographicMapCellPositionFactory _baseRaceTrackGeographicMap _raceTrackGeographicMapCellTypeFactory _geographicMapCellPosition _raceTrackGeographicMapCellType _index))
    (block jreturn
        (setf _nonRoadGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (slot-value this 'f_raceTrackGeographicMap)))
        (setf (aref (slot-value this 'f_surroundingCellPositions) 0) (jm_getAt_2 _geographicMapCellPositionFactory _column (JR.i32 (- _row 1))))
        (setf (aref (slot-value this 'f_surroundingCellPositions) 1) (jm_getAt_2 _geographicMapCellPositionFactory _column (JR.i32 (+ _row 1))))
        (setf (aref (slot-value this 'f_surroundingCellPositions) 2) (jm_getAt_2 _geographicMapCellPositionFactory (JR.i32 (- _column 1)) _row))
        (setf (aref (slot-value this 'f_surroundingCellPositions) 3) (jm_getAt_2 _geographicMapCellPositionFactory (JR.i32 (+ _column 1)) _row))
        (setf _baseRaceTrackGeographicMap (slot-value this 'f_raceTrackGeographicMap))
        (setf _raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 _baseRaceTrackGeographicMap))
        (setf _geographicMapCellPosition nil)
        (setf _raceTrackGeographicMapCellType nil)
        (progn
            (setf _index (length (slot-value this 'f_surroundingCellPositions)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _geographicMapCellPosition (aref (slot-value this 'f_surroundingCellPositions) _index))
            (setf _raceTrackGeographicMapCellType (jm_getCellTypeAt_1 (slot-value this 'f_raceTrackGeographicMap) _geographicMapCellPosition))
            (if (not (jm_isPath_1 _raceTrackGeographicMapCellTypeFactory _raceTrackGeographicMapCellType))
                (progn
                (setf _nonRoadGeographicMapCellPosition _geographicMapCellPosition)
                (return-from jbreak)))))))
        (return-from jreturn _nonRoadGeographicMapCellPosition))))

    
(unless (fboundp 'jm_update_2) (defgeneric jm_update_2 (this p1 p2)))
(defmethod jm_update_2 ((this RaceTrackAdjacentDropCellPositionGenerator) _allBinaryGameLayerManager _geographicMapInterface)
  (declare (ignorable this _allBinaryGameLayerManager _geographicMapInterface))
  (let ()
    (block jreturn
        (jm_put_2 (slot-value this 'f_hashtable) (AllBinaryGameLayerManager.jstatic_ID) _allBinaryGameLayerManager)
        (call-next-method this _allBinaryGameLayerManager _geographicMapInterface))))

    
(unless (fboundp 'jm_drop_2) (defgeneric jm_drop_2 (this p1 p2)))
(defmethod jm_drop_2 ((this RaceTrackAdjacentDropCellPositionGenerator) _allBinaryLayerManager _index)
  (declare (ignorable this _allBinaryLayerManager _index))
  (let (_geographicMapCellPosition _randomGeographicMapCellPosition _dropCellPositionHistory _direction _objectCanBeNull _point _x _y _z _layerInterface _baseRaceTrackGeographicMap _list _geographicMapCellType _index2)
  (declare (ignorable _geographicMapCellPosition _randomGeographicMapCellPosition _dropCellPositionHistory _direction _objectCanBeNull _point _x _y _z _layerInterface _baseRaceTrackGeographicMap _list _geographicMapCellType _index2))
    (block jreturn
        (setf _geographicMapCellPosition (jm_get_1 (slot-value this 'f_list) _index))
        (setf _randomGeographicMapCellPosition (jm_getFirstNonRoadAdjacentCellPosition_2 this (jm_getColumn_0 _geographicMapCellPosition) (jm_getRow_0 _geographicMapCellPosition)))
        (if (null _randomGeographicMapCellPosition)
            (progn
            (return-from jreturn)))
        (setf _dropCellPositionHistory (DropCellPositionHistory.jm_getInstance_0))
        (if (not (jm_isCellPositionWithDrop_1 _dropCellPositionHistory _geographicMapCellPosition))
            (progn
            (setf _direction (jm_getDirectionFromCellPositionToAdjacentCellPosition_2 (slot-value this 'f_geographicMapDirectionUtil) _randomGeographicMapCellPosition _geographicMapCellPosition))
            (setf _objectCanBeNull (jm_get_1 (slot-value this 'f_hashtable) (slot-value (slot-value this 'f_groupCommonFactory) 'f_ID)))
            (if (not (null _objectCanBeNull))
                (progn
                nil)
                (progn
                (jm_put_2 (slot-value this 'f_hashtable) (slot-value (slot-value this 'f_groupCommonFactory) 'f_ID) (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_NONE_ARRAY))))
            (jm_put_2 (slot-value this 'f_hashtable) (slot-value (DirectionFactory.jm_getInstance_0) 'f_NAME) _direction)
            (setf _point (jm_getPoint_0 _randomGeographicMapCellPosition))
            (setf _x (jm_getX_0 _point))
            (setf _y (jm_getY_0 _point))
            (setf _z (jm_getZ_0 _point))
            (setf _layerInterface (jm_getNextInstance_4 (jm_getRandomInstance_0 (RaceTrackAdjacentDropLayerFactory.jm_getInstance_0)) (slot-value this 'f_hashtable) _x _y _z))
            (setf _baseRaceTrackGeographicMap (slot-value this 'f_raceTrackGeographicMap))
            (setf _list (jm_getAll_4 (slot-value this 'f_layerCoveringCellPositionsUtil) _baseRaceTrackGeographicMap _randomGeographicMapCellPosition _layerInterface (BasicArrayListD.jnew_0)))
            (if (jm_anyCellPositionWithDrop_1 _dropCellPositionHistory _list)
                (progn
                (return-from jreturn)))
            (setf _geographicMapCellType nil)
            (progn
                (setf _index2 (jm_size_0 _list))
                (block jbreak (loop while (>= (setf _index2 (JR.i32 (- _index2 1))) 0) do
                    (block jcontinue
                (setf _geographicMapCellType (jm_getCellTypeAt_1 (slot-value this 'f_raceTrackGeographicMap) (jm_get_1 _list _index2)))
                (if (jm_isPath_1 (slot-value this 'f_raceTrackGeographicMapCellTypeFactory) _geographicMapCellType)
                    (progn
                    (return-from jreturn)))))))
            (jm_addAll_2 _dropCellPositionHistory _list _layerInterface)
            (jm_append_1 _allBinaryLayerManager _layerInterface))))))
(JR.inheritStatics "RaceTrackAdjacentDropCellPositionGenerator" "RaceTrackDropCellPositionGenerator")


(JR.classPackage "RaceTrackAdjacentDropCellPositionGenerator" "org.allbinary.media.graphics.geography.map.racetrack.drop")

