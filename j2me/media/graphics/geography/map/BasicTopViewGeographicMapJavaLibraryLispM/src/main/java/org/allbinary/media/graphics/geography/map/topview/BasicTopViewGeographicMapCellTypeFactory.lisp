;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.graphics.geography.map.topview

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BasicTopViewGeographicMapCellTypeFactory (GeographicMapCellTypeFactory)
  ((f_BLOCK_CELL_TYPE :initform nil)
   (f_OFF_MAP_CELL_TYPE :initform nil)
   (f_FLOOR_CELL_TYPE :initform nil)
   (f_DOOR_CELL_TYPE :initform nil)
   (f_STAIRS_UP_CELL_TYPE :initform nil)
   (f_STAIRS_DOWN_CELL_TYPE :initform nil)
   (f_OTHER_CELL_TYPE :initform nil)
   (f_maxTileId :initform 0)))

    
(defun BasicTopViewGeographicMapCellTypeFactory.jnew_2 (_tileTypeToTileIdsMap _maxTileId)
  (declare (ignorable _tileTypeToTileIdsMap _maxTileId))
  (let ((this (make-instance 'BasicTopViewGeographicMapCellTypeFactory)))
    (BasicTopViewGeographicMapCellTypeFactory.jinit_2 this _tileTypeToTileIdsMap _maxTileId)
    this))

(defun BasicTopViewGeographicMapCellTypeFactory.jinit_2 (this _tileTypeToTileIdsMap _maxTileId)
  (declare (ignorable this _tileTypeToTileIdsMap _maxTileId))
  (JR.superInit "GeographicMapCellTypeFactory" 0 this)
    
    
    
    
    
    
    
    
  (let (_commonStrings _basicTopViewGeographicMapStrings _geographicMapCellTypeFactory _geographicMapCellTypeArray _type _BLOCK_CELL_TYPE _OFF_MAP_CELL_TYPE _FLOOR_CELL_TYPE _DOOR_CELL_TYPE _STAIRS_UP_CELL_TYPE _STAIRS_DOWN_CELL_TYPE _OTHER_CELL_TYPE _keyArray _size _idsWithTypeList _key _basicPlatormGeographicMapCellType _index)
  (declare (ignorable _commonStrings _basicTopViewGeographicMapStrings _geographicMapCellTypeFactory _geographicMapCellTypeArray _type _BLOCK_CELL_TYPE _OFF_MAP_CELL_TYPE _FLOOR_CELL_TYPE _DOOR_CELL_TYPE _STAIRS_UP_CELL_TYPE _STAIRS_DOWN_CELL_TYPE _OTHER_CELL_TYPE _keyArray _size _idsWithTypeList _key _basicPlatormGeographicMapCellType _index))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_START) this (slot-value _commonStrings 'f_CONSTRUCTOR))
        (setf (slot-value this 'f_maxTileId) _maxTileId)
        (setf _basicTopViewGeographicMapStrings (BasicTopViewGeographicMapStrings.jm_getInstance_0))
        (setf _geographicMapCellTypeFactory (GeographicMapCellTypeFactory.jm_getInstance_0))
        (setf _geographicMapCellTypeArray (jm_getGeographicMapCellTypeArray_0 _geographicMapCellTypeFactory))
        (setf _type 0)
        (if (null (aref _geographicMapCellTypeArray _type))
            (progn
            (RaceTrackGeographicMapCellType.jnew_4 (slot-value (CommonStrings.jm_getInstance_0) 'f_UNKNOWN) _type 999 0))
            (progn
            nil))
        (setf _BLOCK_CELL_TYPE (BasicTopViewGeographicMapCellType.jm_createType_3 (slot-value _basicTopViewGeographicMapStrings 'f_DEFAULT) 1 1))
        (setf _OFF_MAP_CELL_TYPE _BLOCK_CELL_TYPE)
        (setf _FLOOR_CELL_TYPE _BLOCK_CELL_TYPE)
        (setf _DOOR_CELL_TYPE _BLOCK_CELL_TYPE)
        (setf _STAIRS_UP_CELL_TYPE _BLOCK_CELL_TYPE)
        (setf _STAIRS_DOWN_CELL_TYPE _BLOCK_CELL_TYPE)
        (setf _OTHER_CELL_TYPE _BLOCK_CELL_TYPE)
        (setf _keyArray (jm_getKeysAsArray_1 (HashtableUtil.jm_getInstance_0) _tileTypeToTileIdsMap))
        (setf _size (length _keyArray))
        (setf _idsWithTypeList nil)
        (setf _key nil)
        (setf _basicPlatormGeographicMapCellType nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _key (aref _keyArray _index))
            (setf _idsWithTypeList (jm_get_1 _tileTypeToTileIdsMap _key))
            (if (equal _key (slot-value _basicTopViewGeographicMapStrings 'f_WALL))
                (progn
                (setf _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value _basicTopViewGeographicMapStrings 'f_WALL) _idsWithTypeList 1000))
                (setf _BLOCK_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal _key (slot-value _basicTopViewGeographicMapStrings 'f_OFF_MAP))
                (progn
                (setf _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value _basicTopViewGeographicMapStrings 'f_OFF_MAP) _idsWithTypeList 1001))
                (setf _OFF_MAP_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal _key (slot-value _basicTopViewGeographicMapStrings 'f_FLOOR))
                (progn
                (setf _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value _basicTopViewGeographicMapStrings 'f_FLOOR) _idsWithTypeList 1))
                (setf _FLOOR_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal _key (slot-value _basicTopViewGeographicMapStrings 'f_DOOR))
                (progn
                (setf _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value _basicTopViewGeographicMapStrings 'f_DOOR) _idsWithTypeList 1))
                (setf _DOOR_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal _key (slot-value _basicTopViewGeographicMapStrings 'f_STAIRS_UP))
                (progn
                (setf _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value _basicTopViewGeographicMapStrings 'f_STAIRS_UP) _idsWithTypeList 1))
                (setf _STAIRS_UP_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal _key (slot-value _basicTopViewGeographicMapStrings 'f_STAIRS_DOWN))
                (progn
                (setf _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value _basicTopViewGeographicMapStrings 'f_STAIRS_DOWN) _idsWithTypeList 1))
                (setf _STAIRS_DOWN_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (equal _key (slot-value _basicTopViewGeographicMapStrings 'f_OTHER))
                (progn
                (setf _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType.jnew_3 (slot-value _basicTopViewGeographicMapStrings 'f_OTHER) _idsWithTypeList 1))
                (setf _OTHER_CELL_TYPE _basicPlatormGeographicMapCellType))))))))))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (slot-value this 'f_BLOCK_CELL_TYPE) _BLOCK_CELL_TYPE)
        (setf (slot-value this 'f_OFF_MAP_CELL_TYPE) _OFF_MAP_CELL_TYPE)
        (setf (slot-value this 'f_FLOOR_CELL_TYPE) _FLOOR_CELL_TYPE)
        (setf (slot-value this 'f_DOOR_CELL_TYPE) _DOOR_CELL_TYPE)
        (setf (slot-value this 'f_STAIRS_UP_CELL_TYPE) _STAIRS_UP_CELL_TYPE)
        (setf (slot-value this 'f_STAIRS_DOWN_CELL_TYPE) _STAIRS_DOWN_CELL_TYPE)
        (setf (slot-value this 'f_OTHER_CELL_TYPE) _OTHER_CELL_TYPE)
        (setf _type (JR.i32 (- (slot-value this 'f_maxTileId) 1)))
        (if (null (aref _geographicMapCellTypeArray _type))
            (progn
            (RaceTrackGeographicMapCellType.jnew_4 (slot-value _commonStrings 'f_START) _type 1 0))
            (progn
            nil))
        (setf _type (JR.i32 (- (slot-value this 'f_maxTileId) 2)))
        (if (null (aref _geographicMapCellTypeArray _type))
            (progn
            (RaceTrackGeographicMapCellType.jnew_4 (slot-value _commonStrings 'f_START) _type 1 0))
            (progn
            nil))))
  this)

    
(unless (fboundp 'jm_getStartType_0) (defgeneric jm_getStartType_0 (this)))
(defmethod jm_getStartType_0 ((this BasicTopViewGeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (slot-value this 'f_maxTileId) 1))))))

    
(unless (fboundp 'jm_getEndType_0) (defgeneric jm_getEndType_0 (this)))
(defmethod jm_getEndType_0 ((this BasicTopViewGeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (slot-value this 'f_maxTileId) 2))))))

    
(unless (fboundp 'jm_getEmptyType_0) (defgeneric jm_getEmptyType_0 (this)))
(defmethod jm_getEmptyType_0 ((this BasicTopViewGeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (aref (jm_getTypes_0 (slot-value this 'f_FLOOR_CELL_TYPE)) 0)))))

    
(unless (fboundp 'jm_isPath_1) (defgeneric jm_isPath_1 (this p1)))
(defmethod jm_isPath_1 ((this BasicTopViewGeographicMapCellTypeFactory) _cellType)
  (declare (ignorable this _cellType))
  (let ()
    (block jreturn
        (if (jm_isType_1 (slot-value this 'f_FLOOR_CELL_TYPE) _cellType)
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this BasicTopViewGeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "key: WALL/BLOCK_CELL_TYPE: ") (jm_toString_0 (slot-value this 'f_BLOCK_CELL_TYPE))) "key: FLOOR_CELL_TYPE: ") (jm_toString_0 (slot-value this 'f_FLOOR_CELL_TYPE))) "key: OTHER_CELL_TYPE: ") (jm_toString_0 (slot-value this 'f_OTHER_CELL_TYPE))) "key: OFF_MAP_CELL_TYPE: ") (jm_toString_0 (slot-value this 'f_OFF_MAP_CELL_TYPE))) "key: DOOR_CELL_TYPE: ") (jm_toString_0 (slot-value this 'f_DOOR_CELL_TYPE))) "key: STAIRS_DOWN_CELL_TYPE: ") (jm_toString_0 (slot-value this 'f_STAIRS_DOWN_CELL_TYPE))) "key: STAIRS_UP_CELL_TYPE: ") (jm_toString_0 (slot-value this 'f_STAIRS_UP_CELL_TYPE))))))))
(JR.inheritStatics "BasicTopViewGeographicMapCellTypeFactory" "GeographicMapCellTypeFactory")


(JR.classPackage "BasicTopViewGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.topview")

