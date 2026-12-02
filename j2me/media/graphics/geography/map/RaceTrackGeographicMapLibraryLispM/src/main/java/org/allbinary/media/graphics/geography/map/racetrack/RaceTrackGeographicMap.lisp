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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RaceTrackGeographicMap (BaseRaceTrackGeographicMap)
  ((f_customMapGenerator :initform nil)))

    
(defun RaceTrackGeographicMap.jnew_7 (_raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
  (declare (ignorable _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory))
  (let ((this (make-instance 'RaceTrackGeographicMap)))
    (RaceTrackGeographicMap.jinit_7 this _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
    this))

(defun RaceTrackGeographicMap.jinit_7 (this _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory)
  (declare (ignorable this _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory _customMapGeneratorBaseFactory))
  (let ()
    (block jreturn
        (progn (JR.superInit "BaseRaceTrackGeographicMap" 7 this _raceTrackInfo _raceTrackData (jm_getInstance_2 _tiledLayerFactoryInterface _raceTrackInfo _raceTrackData) (jm_getInstance_5 (BasicGeographicMapFactory.jnew_0) _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellTypeFactory) _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
     nil)
        (setf (slot-value this 'f_customMapGenerator) (jm_create_1 _customMapGeneratorBaseFactory this))))
  this)

    
(unless (fboundp 'jm_getCustomMapGenerator_0) (defgeneric jm_getCustomMapGenerator_0 (this)))
(defmethod jm_getCustomMapGenerator_0 ((this RaceTrackGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_customMapGenerator)))))

    
(unless (fboundp 'jm_isValid_1) (defgeneric jm_isValid_1 (this p1)))
(defmethod jm_isValid_1 ((this RaceTrackGeographicMap) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_customMapArray _stringBuffer)
  (declare (ignorable _customMapArray _stringBuffer))
    (block jreturn
        (setf _customMapArray (jm_getCustomMapArray_0 (slot-value this 'f_customMapGenerator)))
        (if (>= (jm_getColumn_0 _geographicMapCellPosition) (length (aref _customMapArray 0)))
            (progn
            (setf _stringBuffer (StringMaker.jnew_0))
            (jm_append_1 _stringBuffer "Column: ")
            (jm_appendint_1 _stringBuffer (jm_getColumn_0 _geographicMapCellPosition))
            (jm_append_1 _stringBuffer " not in: ")
            (jm_appendint_1 _stringBuffer (length (aref _customMapArray 0)))
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this (slot-value (slot-value this 'f_commonStrings) 'f_IS_VALID))
            (if (eq (jm_getColumn_0 _geographicMapCellPosition) (length (aref _customMapArray 0)))
                (progn
                (return-from jreturn t))
                (progn
                (return-from jreturn nil))))
            (if (> (jm_getRow_0 _geographicMapCellPosition) (length _customMapArray))
            (progn
            (setf _stringBuffer (StringMaker.jnew_0))
            (jm_append_1 _stringBuffer "Row: ")
            (jm_appendint_1 _stringBuffer (jm_getRow_0 _geographicMapCellPosition))
            (jm_append_1 _stringBuffer " not in: ")
            (jm_appendint_1 _stringBuffer (length _customMapArray))
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this (slot-value (slot-value this 'f_commonStrings) 'f_IS_VALID))
            (if (eq (jm_getRow_0 _geographicMapCellPosition) (length _customMapArray))
                (progn
                (return-from jreturn t))
                (progn
                (return-from jreturn nil))))))
        (return-from jreturn t))))
(JR.inheritStatics "RaceTrackGeographicMap" "BaseRaceTrackGeographicMap")


(JR.classPackage "RaceTrackGeographicMap" "org.allbinary.media.graphics.geography.map.racetrack")

