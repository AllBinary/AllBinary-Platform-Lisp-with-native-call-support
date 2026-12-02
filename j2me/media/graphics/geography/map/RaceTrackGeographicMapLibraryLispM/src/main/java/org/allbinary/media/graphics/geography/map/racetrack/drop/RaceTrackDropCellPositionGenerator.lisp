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

(defclass RaceTrackDropCellPositionGenerator (BaseDropCellPositionGenerator)
  ((f_list :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_STRAIGHTAWAY :initform 0)
   (f_raceTrackGeographicMap :initform nil)
   (f_raceTrackGeographicMapCellTypeFactory :initform nil)
   (f_basicArrayListUtil :initform nil)))

    
(defun RaceTrackDropCellPositionGenerator.jnew_0 ()
  (let ((this (make-instance 'RaceTrackDropCellPositionGenerator)))
    (RaceTrackDropCellPositionGenerator.jinit_0 this)
    this))

(defun RaceTrackDropCellPositionGenerator.jinit_0 (this)
  (declare (ignorable this))
  (JR.superInit "BaseDropCellPositionGenerator" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    
    (setf (slot-value this 'f_STRAIGHTAWAY) 4)
    (setf (slot-value this 'f_raceTrackGeographicMap) (NullRaceTrackGeographicMap.jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP))
    (setf (slot-value this 'f_raceTrackGeographicMapCellTypeFactory) (GeographicMapCellTypeFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 10000))))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this RaceTrackDropCellPositionGenerator))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (slot-value this 'f_list)))))

    
(unless (fboundp 'jm_isDropAllowedAt_1) (defgeneric jm_isDropAllowedAt_1 (this p1)))
(defmethod jm_isDropAllowedAt_1 ((this RaceTrackDropCellPositionGenerator) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_raceTrackGeographicMapCellType _raceTrackGeographicMapCellTypeFactory)
  (declare (ignorable _raceTrackGeographicMapCellType _raceTrackGeographicMapCellTypeFactory))
    (block jreturn
        (setf _raceTrackGeographicMapCellType (jm_getCellTypeAt_1 (slot-value this 'f_raceTrackGeographicMap) _geographicMapCellPosition))
        (setf _raceTrackGeographicMapCellTypeFactory (slot-value this 'f_raceTrackGeographicMapCellTypeFactory))
        (if (or (eq _raceTrackGeographicMapCellType (slot-value _raceTrackGeographicMapCellTypeFactory 'f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) (eq _raceTrackGeographicMapCellType (slot-value _raceTrackGeographicMapCellTypeFactory 'f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE)))
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_update_2) (defgeneric jm_update_2 (this p1 p2)))
(defmethod jm_update_2 ((this RaceTrackDropCellPositionGenerator) _allBinaryGameLayerManager _geographicMapInterface)
  (declare (ignorable this _allBinaryGameLayerManager _geographicMapInterface))
  (let (_baseRaceTrackGeographicMap _roadGeographicMapCellHistory _trackedList _geographicMapCellPosition _lastIndex _total _ahead _index _size)
  (declare (ignorable _baseRaceTrackGeographicMap _roadGeographicMapCellHistory _trackedList _geographicMapCellPosition _lastIndex _total _ahead _index _size))
    (block jreturn
        (jm_init_0 this)
        (setf _baseRaceTrackGeographicMap _geographicMapInterface)
        (setf (slot-value this 'f_raceTrackGeographicMap) _baseRaceTrackGeographicMap)
        (setf (slot-value this 'f_raceTrackGeographicMapCellTypeFactory) (jm_getGeographicMapCellTypeFactory_0 _baseRaceTrackGeographicMap))
        (setf _roadGeographicMapCellHistory (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0))
        (setf _trackedList (jm_getTracked_0 _roadGeographicMapCellHistory))
        (setf _geographicMapCellPosition nil)
        (setf _lastIndex (JR.i32 (- (jm_size_0 _trackedList) 1)))
        (setf _total 0)
        (setf _ahead 0)
        (progn
            (setf _index _lastIndex)
            (block jbreak (loop while (> _index 0) do
                (block jcontinue
            (setf _geographicMapCellPosition (jm_get_1 _trackedList _index))
            (setf _total 0)
            (setf _ahead _index)
            (block jbreak (loop while (jm_isDropAllowedAt_1 this (jm_get_1 _trackedList _ahead)) do
                    (block jcontinue
                (setf _total (JR.i32 (+ _total 1)))
                (if (> _total (slot-value this 'f_STRAIGHTAWAY))
                    (progn
                    (jm_add_1 (slot-value this 'f_list) _geographicMapCellPosition)
                    (return-from jbreak)))
                (setf _ahead (JR.i32 (+ _ahead 1)))
                (if (> _ahead _lastIndex)
                    (progn
                    (return-from jbreak)))))))
                (setf _index (JR.i32 (- _index 1))))))
        (setf _size (jm_size_0 (slot-value this 'f_list)))
        (progn
            (setf _index (JR.i32 (- _size 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (jm_drop_2 this _allBinaryGameLayerManager _index))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_processTick_1) (defgeneric jm_processTick_1 (this p1)))
(defmethod jm_processTick_1 ((this RaceTrackDropCellPositionGenerator) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (if (jm_isTime_1 (slot-value this 'f_timeDelayHelper) (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime))
            (progn
            (setf _index (jm_getRandomIndex_1 (slot-value this 'f_basicArrayListUtil) (slot-value this 'f_list)))
            (jm_drop_2 this _allBinaryLayerManager _index))))))

    
(unless (fboundp 'jm_drop_2) (defgeneric jm_drop_2 (this p1 p2)))
(defmethod jm_drop_2 ((this RaceTrackDropCellPositionGenerator) _allBinaryLayerManager _index)
  (declare (ignorable this _allBinaryLayerManager _index))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED))))))
(JR.inheritStatics "RaceTrackDropCellPositionGenerator" "BaseDropCellPositionGenerator")


(JR.classPackage "RaceTrackDropCellPositionGenerator" "org.allbinary.media.graphics.geography.map.racetrack.drop")

