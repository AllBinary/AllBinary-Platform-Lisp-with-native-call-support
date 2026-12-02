;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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

(defclass CustomMapGenerator (CustomMapGeneratorBase)
  ((f_customMapArray :initform nil)
   (f_raceTrackGeographicMap :initform nil)
   (f_geographicMapCellTypeFactory :initform nil)
   (f_dropCellPositionHistory :initform nil)))

    
(defun CustomMapGenerator.jnew_1 (_raceTrackGeographicMap)
  (declare (ignorable _raceTrackGeographicMap))
  (let ((this (make-instance 'CustomMapGenerator)))
    (CustomMapGenerator.jinit_1 this _raceTrackGeographicMap)
    this))

(defun CustomMapGenerator.jinit_1 (this _raceTrackGeographicMap)
  (declare (ignorable this _raceTrackGeographicMap))
  (JR.superInit "CustomMapGeneratorBase" 0 this)
    
    
    
    (setf (slot-value this 'f_dropCellPositionHistory) (DropCellPositionHistory.jm_getInstance_0))
  (let (_mapArray _size2)
  (declare (ignorable _mapArray _size2))
    (block jreturn
        (setf (slot-value this 'f_raceTrackGeographicMap) _raceTrackGeographicMap)
        (setf (slot-value this 'f_geographicMapCellTypeFactory) (jm_getGeographicMapCellTypeFactory_0 (slot-value this 'f_raceTrackGeographicMap)))
        (setf _mapArray (jm_getMapArray_0 (jm_getRaceTrackData_0 _raceTrackGeographicMap)))
        (setf _size2 (length (aref _mapArray 0)))
        (setf (slot-value this 'f_customMapArray) (JR.newArray 0 (length _mapArray) _size2))
        (if (or (/= (length _mapArray) (length (slot-value this 'f_customMapArray))) (/= (length (aref _mapArray 0)) (length (aref (slot-value this 'f_customMapArray) 0))))
            (progn
            (JR.throw (JR.newException "Exception" "Array Incorrect"))))))
  this)

    
(unless (fboundp 'jm_copyMapIntoCustomMap_0) (defgeneric jm_copyMapIntoCustomMap_0 (this)))
(defmethod jm_copyMapIntoCustomMap_0 ((this CustomMapGenerator))
  (declare (ignorable this))
  (let (_mapArray _startIndex2 _index2 _index)
  (declare (ignorable _mapArray _startIndex2 _index2 _index))
    (block jreturn
        (setf _mapArray (jm_getMapArray_0 (jm_getRaceTrackData_0 (slot-value this 'f_raceTrackGeographicMap))))
        (setf _startIndex2 (JR.i32 (- (length (aref _mapArray 0)) 1)))
        (progn
            (setf _index (JR.i32 (- (length _mapArray) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (progn
                (setf _index2 _startIndex2)
                (block jbreak (loop while (>= _index2 0) do
                    (block jcontinue
                (setf (aref (aref (slot-value this 'f_customMapArray) _index) _index2) (jm_getCustomType_3 this _index2 _index (aref (aref _mapArray _index) _index2))))
                    (setf _index2 (JR.i32 (- _index2 1)))))))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_getCustomType_3) (defgeneric jm_getCustomType_3 (this p1 p2 p3)))
(defmethod jm_getCustomType_3 ((this CustomMapGenerator) _column _row _currentType)
  (declare (ignorable this _column _row _currentType))
  (let (_emptyType _geographicMapCellPositionFactory _cellPosition _layer _rtsLayer)
  (declare (ignorable _emptyType _geographicMapCellPositionFactory _cellPosition _layer _rtsLayer))
    (block jreturn
        (setf _emptyType (jm_getEmptyType_0 (slot-value this 'f_geographicMapCellTypeFactory)))
        (setf _geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (slot-value this 'f_raceTrackGeographicMap)))
        (setf _cellPosition (jm_getAt_2 _geographicMapCellPositionFactory _column _row))
        (if (jm_isCellPositionWithDrop_1 (slot-value this 'f_dropCellPositionHistory) _cellPosition)
            (progn
            (setf _layer (jm_getLayerInterface_1 (slot-value this 'f_dropCellPositionHistory) _cellPosition))
            (if (eq _layer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
                (progn
                (return-from jreturn _emptyType)))
            (setf _rtsLayer _layer)
            (if (not (= (jm_getType_0 _rtsLayer) (WaypointLayer.jm_getStaticType_0)))
                (progn
                (return-from jreturn _emptyType)))))
        (return-from jreturn _currentType))))

    
(unless (fboundp 'jm_getCustomMapArray_0) (defgeneric jm_getCustomMapArray_0 (this)))
(defmethod jm_getCustomMapArray_0 ((this CustomMapGenerator))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_customMapArray)))))
(JR.inheritStatics "CustomMapGenerator" "CustomMapGeneratorBase")


(JR.classPackage "CustomMapGenerator" "org.allbinary.media.graphics.geography.map.racetrack")

