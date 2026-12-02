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
;;;; package org.allbinary.media.graphics.geography.map.platform

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BasicPlatormGeographicMapCellTypeFactory (GeographicMapCellTypeFactory)
  ((f_enumerationUtil :initform nil)
   (f_BLOCK_CELL_TYPE :initform nil)
   (f_JUMP_THRU_CELL_TYPE :initform nil)
   (f_LADDER_CELL_TYPE :initform nil)
   (f_maxTileId :initform 0)))

    
(defun BasicPlatormGeographicMapCellTypeFactory.jnew_2 (_tileTypeToTileIdsMap _maxTileId)
  (declare (ignorable _tileTypeToTileIdsMap _maxTileId))
  (let ((this (make-instance 'BasicPlatormGeographicMapCellTypeFactory)))
    (BasicPlatormGeographicMapCellTypeFactory.jinit_2 this _tileTypeToTileIdsMap _maxTileId)
    this))

(defun BasicPlatormGeographicMapCellTypeFactory.jinit_2 (this _tileTypeToTileIdsMap _maxTileId)
  (declare (ignorable this _tileTypeToTileIdsMap _maxTileId))
  (JR.superInit "GeographicMapCellTypeFactory" 0 this)
    (setf (slot-value this 'f_enumerationUtil) (EnumerationUtil.jm_getInstance_0))
    
    
    
    
  (let (_commonStrings _BLOCK_CELL_TYPE _JUMP_THRU_CELL_TYPE _LADDER_CELL_TYPE _PLATFORM _JUMP_TRHU _LADDER _enumeration _idsWithTypeList _key _basicPlatormGeographicMapCellType)
  (declare (ignorable _commonStrings _BLOCK_CELL_TYPE _JUMP_THRU_CELL_TYPE _LADDER_CELL_TYPE _PLATFORM _JUMP_TRHU _LADDER _enumeration _idsWithTypeList _key _basicPlatormGeographicMapCellType))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_START) this (slot-value _commonStrings 'f_INIT))
        (setf (slot-value this 'f_maxTileId) _maxTileId)
        (GeographicMapCellType.jnew_2 0 0)
        (setf _BLOCK_CELL_TYPE (BasicPlatormGeographicMapCellType.jm_createType_1 1))
        (setf _JUMP_THRU_CELL_TYPE _BLOCK_CELL_TYPE)
        (setf _LADDER_CELL_TYPE _BLOCK_CELL_TYPE)
        (setf _PLATFORM "Platform")
        (setf _JUMP_TRHU "JumpThru")
        (setf _LADDER "Ladder")
        (setf _enumeration (jm_keys_0 _tileTypeToTileIdsMap))
        (setf _idsWithTypeList nil)
        (setf _key nil)
        (setf _basicPlatormGeographicMapCellType nil)
        (block jbreak (loop while (jm_hasMoreElements_1 (slot-value this 'f_enumerationUtil) _enumeration) do
                (block jcontinue
            (setf _key (jm_nextElement_1 (slot-value this 'f_enumerationUtil) _enumeration))
            (jm_putF_3 (slot-value this 'f_logUtil) _key this (slot-value _commonStrings 'f_INIT))
            (setf _idsWithTypeList (jm_get_1 _tileTypeToTileIdsMap _key))
            (setf _basicPlatormGeographicMapCellType (BasicPlatormGeographicMapCellType.jnew_1 _idsWithTypeList))
            (if (equal _key _PLATFORM)
                (progn
                (setf _BLOCK_CELL_TYPE _basicPlatormGeographicMapCellType)))
            (if (equal _key _JUMP_TRHU)
                (progn
                (setf _JUMP_THRU_CELL_TYPE _basicPlatormGeographicMapCellType)))
            (if (equal _key _LADDER)
                (progn
                (setf _LADDER_CELL_TYPE _basicPlatormGeographicMapCellType))))))
        (setf (slot-value this 'f_BLOCK_CELL_TYPE) _BLOCK_CELL_TYPE)
        (setf (slot-value this 'f_JUMP_THRU_CELL_TYPE) _JUMP_THRU_CELL_TYPE)
        (setf (slot-value this 'f_LADDER_CELL_TYPE) _LADDER_CELL_TYPE)
        (GeographicMapCellType.jnew_2 (JR.i32 (- (slot-value this 'f_maxTileId) 1)) 0)
        (GeographicMapCellType.jnew_2 (JR.i32 (- (slot-value this 'f_maxTileId) 2)) 0)))
  this)

    
(unless (fboundp 'jm_getStartType_0) (defgeneric jm_getStartType_0 (this)))
(defmethod jm_getStartType_0 ((this BasicPlatormGeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (slot-value this 'f_maxTileId) 1))))))

    
(unless (fboundp 'jm_getEndType_0) (defgeneric jm_getEndType_0 (this)))
(defmethod jm_getEndType_0 ((this BasicPlatormGeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (slot-value this 'f_maxTileId) 2))))))

    
(unless (fboundp 'jm_getEmptyType_0) (defgeneric jm_getEmptyType_0 (this)))
(defmethod jm_getEmptyType_0 ((this BasicPlatormGeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_isPath_1) (defgeneric jm_isPath_1 (this p1)))
(defmethod jm_isPath_1 ((this BasicPlatormGeographicMapCellTypeFactory) _cellType)
  (declare (ignorable this _cellType))
  (let ()
    (block jreturn
        (if (= (jm_getType_0 _cellType) 0)
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))
(JR.inheritStatics "BasicPlatormGeographicMapCellTypeFactory" "GeographicMapCellTypeFactory")


(JR.classPackage "BasicPlatormGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.platform")

