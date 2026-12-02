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

(defclass SimpleGeographicMap (JObject)
  ((f_commonStrings :initform nil)
   (f_id :initform nil)
   (f_name :initform nil)
   (f_cellTypeIdToGeographicMapCellType :initform nil)
   (f_tiledLayer :initform nil)
   (f_foregroundBasicColor :initform nil)
   (f_backgroundBasicColor :initform nil)
   (f_geographicMapCellTypeFactory :initform nil)))

    
(defun SimpleGeographicMap.jnew_6 (_id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor)
  (declare (ignorable _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor))
  (let ((this (make-instance 'SimpleGeographicMap)))
    (SimpleGeographicMap.jinit_6 this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor)
    this))

(defun SimpleGeographicMap.jinit_6 (this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor)
  (declare (ignorable this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    (setf (slot-value this 'f_foregroundBasicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_NULL_COLOR))
    (setf (slot-value this 'f_backgroundBasicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_NULL_COLOR))
    (setf (slot-value this 'f_geographicMapCellTypeFactory) (GeographicMapCellTypeFactory.jm_getInstance_0))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_id) _id)
        (setf (slot-value this 'f_name) _name)
        (setf (slot-value this 'f_cellTypeIdToGeographicMapCellType) _cellTypeIdToGeographicMapCellType)
        (setf (slot-value this 'f_tiledLayer) _tiledLayer)
        (jm_setBackgroundBasicColor_1 this _backgroundBasicColor)
        (jm_setForegroundBasicColor_1 this _foregroundBasicColor)))
  this)

    
(unless (fboundp 'jm_getId_0) (defgeneric jm_getId_0 (this)))
(defmethod jm_getId_0 ((this SimpleGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_id)))))

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this SimpleGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_name)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this SimpleGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getAllBinaryTiledLayer_0) (defgeneric jm_getAllBinaryTiledLayer_0 (this)))
(defmethod jm_getAllBinaryTiledLayer_0 ((this SimpleGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_tiledLayer)))))

    
(unless (fboundp 'jm_getCellTypeAt_1) (defgeneric jm_getCellTypeAt_1 (this p1)))
(defmethod jm_getCellTypeAt_1 ((this SimpleGeographicMap) _cellPosition)
  (declare (ignorable this _cellPosition))
  (let (_i_column _i_row _cellTypeId)
  (declare (ignorable _i_column _i_row _cellTypeId))
    (block jreturn
        (setf _i_column (jm_getColumn_0 _cellPosition))
        (setf _i_row (jm_getRow_0 _cellPosition))
        (setf _cellTypeId (jm_getCell_2 (slot-value this 'f_tiledLayer) _i_column _i_row))
        (if (< _cellTypeId 0)
            (progn
            (setf _cellTypeId (jm_getAnimatedTile_1 (slot-value this 'f_tiledLayer) _cellTypeId))))
        (return-from jreturn (jm_get_1 (slot-value this 'f_geographicMapCellTypeFactory) (aref (slot-value this 'f_cellTypeIdToGeographicMapCellType) _cellTypeId))))))

    
(unless (fboundp 'jm_getCellTypeFromMapCellTypeInt_1) (defgeneric jm_getCellTypeFromMapCellTypeInt_1 (this p1)))
(defmethod jm_getCellTypeFromMapCellTypeInt_1 ((this SimpleGeographicMap) _cellTypeId)
  (declare (ignorable this _cellTypeId))
  (let ()
    (block jreturn
        (return-from jreturn (aref (slot-value this 'f_cellTypeIdToGeographicMapCellType) _cellTypeId)))))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (defgeneric jm_getForegroundBasicColor_0 (this)))
(defmethod jm_getForegroundBasicColor_0 ((this SimpleGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_foregroundBasicColor)))))

    
(unless (fboundp 'jm_setForegroundBasicColor_1) (defgeneric jm_setForegroundBasicColor_1 (this p1)))
(defmethod jm_setForegroundBasicColor_1 ((this SimpleGeographicMap) _foregroundBasicColor)
  (declare (ignorable this _foregroundBasicColor))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_foregroundBasicColor) _foregroundBasicColor))))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (defgeneric jm_getBackgroundBasicColor_0 (this)))
(defmethod jm_getBackgroundBasicColor_0 ((this SimpleGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_backgroundBasicColor)))))

    
(unless (fboundp 'jm_setBackgroundBasicColor_1) (defgeneric jm_setBackgroundBasicColor_1 (this p1)))
(defmethod jm_setBackgroundBasicColor_1 ((this SimpleGeographicMap) _backgroundBasicColor)
  (declare (ignorable this _backgroundBasicColor))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_backgroundBasicColor) _backgroundBasicColor))))


(JR.classPackage "SimpleGeographicMap" "org.allbinary.media.graphics.geography.map")

