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

(defclass RaceTrackData (JObject)
  ((f_tileSetImage :initform nil)
   (f_miniTileSetImage :initform nil)
   (f_cellWidth :initform 0)
   (f_cellHeight :initform 0)
   (f_miniCellWidth :initform 0)
   (f_miniCellHeight :initform 0)
   (f_mapArray :initform nil)
   (f_cellTypeIdToGeographicMapCellTypeArray :initform nil)
   (f_NO_OVER_PASSES_ARRAY :initform nil)
   (f_overPassGeographicMapCellPositionArray :initform nil)
   (f_id :initform nil)))

    
(defun RaceTrackData.jnew_7 (_id _cellWidth _cellHeight _miniCellWidth _miniCellHeight _cellTypeIdToGeographicMapCellTypeArray _mapArray)
  (declare (ignorable _id _cellWidth _cellHeight _miniCellWidth _miniCellHeight _cellTypeIdToGeographicMapCellTypeArray _mapArray))
  (let ((this (make-instance 'RaceTrackData)))
    (RaceTrackData.jinit_7 this _id _cellWidth _cellHeight _miniCellWidth _miniCellHeight _cellTypeIdToGeographicMapCellTypeArray _mapArray)
    this))

(defun RaceTrackData.jinit_7 (this _id _cellWidth _cellHeight _miniCellWidth _miniCellHeight _cellTypeIdToGeographicMapCellTypeArray _mapArray)
  (declare (ignorable this _id _cellWidth _cellHeight _miniCellWidth _miniCellHeight _cellTypeIdToGeographicMapCellTypeArray _mapArray))
    (setf (slot-value this 'f_tileSetImage) (NullImage.jstatic_NULL_IMAGE))
    (setf (slot-value this 'f_miniTileSetImage) (NullImage.jstatic_NULL_IMAGE))
    (setf (slot-value this 'f_cellWidth) 0)
    (setf (slot-value this 'f_cellHeight) 0)
    (setf (slot-value this 'f_miniCellWidth) 0)
    (setf (slot-value this 'f_miniCellHeight) 0)
    (setf (slot-value this 'f_mapArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY_ARRAY))
    (setf (slot-value this 'f_cellTypeIdToGeographicMapCellTypeArray) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY))
    (setf (slot-value this 'f_NO_OVER_PASSES_ARRAY) (JR.newArray nil 0))
    (setf (slot-value this 'f_overPassGeographicMapCellPositionArray) (slot-value this 'f_NO_OVER_PASSES_ARRAY))
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_id) _id)
        (setf (slot-value this 'f_cellWidth) _cellWidth)
        (setf (slot-value this 'f_cellHeight) _cellHeight)
        (setf (slot-value this 'f_miniCellWidth) _miniCellWidth)
        (setf (slot-value this 'f_miniCellHeight) _miniCellHeight)
        (setf (slot-value this 'f_mapArray) _mapArray)
        (setf (slot-value this 'f_cellTypeIdToGeographicMapCellTypeArray) _cellTypeIdToGeographicMapCellTypeArray)))
  this)

    
(unless (fboundp 'jm_setMapArray_1) (defgeneric jm_setMapArray_1 (this p1)))
(defmethod jm_setMapArray_1 ((this RaceTrackData) _mapArray)
  (declare (ignorable this _mapArray))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_mapArray) _mapArray))))

    
(unless (fboundp 'jm_getMapArray_0) (defgeneric jm_getMapArray_0 (this)))
(defmethod jm_getMapArray_0 ((this RaceTrackData))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_mapArray)))))

    
(unless (fboundp 'jm_setCellTypeIdToGeographicMapCellTypeArray_1) (defgeneric jm_setCellTypeIdToGeographicMapCellTypeArray_1 (this p1)))
(defmethod jm_setCellTypeIdToGeographicMapCellTypeArray_1 ((this RaceTrackData) _cellTypeIdToGeographicMapCellTypeArray)
  (declare (ignorable this _cellTypeIdToGeographicMapCellTypeArray))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_cellTypeIdToGeographicMapCellTypeArray) _cellTypeIdToGeographicMapCellTypeArray))))

    
(unless (fboundp 'jm_getCellTypeIdToGeographicMapCellTypeArray_0) (defgeneric jm_getCellTypeIdToGeographicMapCellTypeArray_0 (this)))
(defmethod jm_getCellTypeIdToGeographicMapCellTypeArray_0 ((this RaceTrackData))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_cellTypeIdToGeographicMapCellTypeArray)))))

    
(unless (fboundp 'jm_setCellWidth_1) (defgeneric jm_setCellWidth_1 (this p1)))
(defmethod jm_setCellWidth_1 ((this RaceTrackData) _cellWidth)
  (declare (ignorable this _cellWidth))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_cellWidth) _cellWidth))))

    
(unless (fboundp 'jm_getCellWidth_0) (defgeneric jm_getCellWidth_0 (this)))
(defmethod jm_getCellWidth_0 ((this RaceTrackData))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_cellWidth)))))

    
(unless (fboundp 'jm_setCellHeight_1) (defgeneric jm_setCellHeight_1 (this p1)))
(defmethod jm_setCellHeight_1 ((this RaceTrackData) _cellHeight)
  (declare (ignorable this _cellHeight))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_cellHeight) _cellHeight))))

    
(unless (fboundp 'jm_getCellHeight_0) (defgeneric jm_getCellHeight_0 (this)))
(defmethod jm_getCellHeight_0 ((this RaceTrackData))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_cellHeight)))))

    
(unless (fboundp 'jm_getOverPassGeographicMapCellPositionArray_0) (defgeneric jm_getOverPassGeographicMapCellPositionArray_0 (this)))
(defmethod jm_getOverPassGeographicMapCellPositionArray_0 ((this RaceTrackData))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_overPassGeographicMapCellPositionArray)))))

    
(unless (fboundp 'jm_setOverPassGeographicMapCellPositionArray_1) (defgeneric jm_setOverPassGeographicMapCellPositionArray_1 (this p1)))
(defmethod jm_setOverPassGeographicMapCellPositionArray_1 ((this RaceTrackData) _overPassGeographicMapCellPositionArray)
  (declare (ignorable this _overPassGeographicMapCellPositionArray))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_overPassGeographicMapCellPositionArray) _overPassGeographicMapCellPositionArray))))

    
(unless (fboundp 'jm_getTileSetImage_0) (defgeneric jm_getTileSetImage_0 (this)))
(defmethod jm_getTileSetImage_0 ((this RaceTrackData))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_tileSetImage)))))

    
(unless (fboundp 'jm_setTileSetImage_1) (defgeneric jm_setTileSetImage_1 (this p1)))
(defmethod jm_setTileSetImage_1 ((this RaceTrackData) _tileSetImage)
  (declare (ignorable this _tileSetImage))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_tileSetImage) _tileSetImage))))

    
(unless (fboundp 'jm_getMiniTileSetImage_0) (defgeneric jm_getMiniTileSetImage_0 (this)))
(defmethod jm_getMiniTileSetImage_0 ((this RaceTrackData))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_miniTileSetImage)))))

    
(unless (fboundp 'jm_setMiniTileSetImage_1) (defgeneric jm_setMiniTileSetImage_1 (this p1)))
(defmethod jm_setMiniTileSetImage_1 ((this RaceTrackData) _miniTileSetImage)
  (declare (ignorable this _miniTileSetImage))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_miniTileSetImage) _miniTileSetImage))))

    
(unless (fboundp 'jm_getMiniCellWidth_0) (defgeneric jm_getMiniCellWidth_0 (this)))
(defmethod jm_getMiniCellWidth_0 ((this RaceTrackData))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_miniCellWidth)))))

    
(unless (fboundp 'jm_setMiniCellWidth_1) (defgeneric jm_setMiniCellWidth_1 (this p1)))
(defmethod jm_setMiniCellWidth_1 ((this RaceTrackData) _miniCellWidth)
  (declare (ignorable this _miniCellWidth))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_miniCellWidth) _miniCellWidth))))

    
(unless (fboundp 'jm_getMiniCellHeight_0) (defgeneric jm_getMiniCellHeight_0 (this)))
(defmethod jm_getMiniCellHeight_0 ((this RaceTrackData))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_miniCellHeight)))))

    
(unless (fboundp 'jm_setMiniCellHeight_1) (defgeneric jm_setMiniCellHeight_1 (this p1)))
(defmethod jm_setMiniCellHeight_1 ((this RaceTrackData) _miniCellHeight)
  (declare (ignorable this _miniCellHeight))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_miniCellHeight) _miniCellHeight))))

    
(unless (fboundp 'jm_setId_1) (defgeneric jm_setId_1 (this p1)))
(defmethod jm_setId_1 ((this RaceTrackData) _id)
  (declare (ignorable this _id))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_id) _id))))

    
(unless (fboundp 'jm_getId_0) (defgeneric jm_getId_0 (this)))
(defmethod jm_getId_0 ((this RaceTrackData))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_id)))))


(JR.classPackage "RaceTrackData" "org.allbinary.media.graphics.geography.map.racetrack")

