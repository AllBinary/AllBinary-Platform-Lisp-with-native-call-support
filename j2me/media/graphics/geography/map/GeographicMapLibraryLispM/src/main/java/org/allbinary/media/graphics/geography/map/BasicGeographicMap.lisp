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

(defclass BasicGeographicMap (SimpleGeographicMap)
  ((f_mathUtil :initform nil)
   (f_geographicMapCellPositionFactory :initform nil)
   (f_geographicMapCellPositionFactoryInterface :initform nil)
   (f_geographicMapCellTypeFactory :initform nil)))

(defvar BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY :jnone)
(defun BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY ()
  (when (eq BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY :jnone) (setf BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY (JR.newArray nil 0)))
  BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY)
(defun (setf BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY) (value) (setf BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY value))

    
(defun BasicGeographicMap.jnew_9 (_id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
  (declare (ignorable _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory))
  (let ((this (make-instance 'BasicGeographicMap)))
    (BasicGeographicMap.jinit_9 this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
    this))

(defun BasicGeographicMap.jinit_9 (this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory)
  (declare (ignorable this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory))
  (let ()
    (block jreturn
        (progn (JR.superInit "SimpleGeographicMap" 6 this _id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor)
    (setf (slot-value this 'f_mathUtil) (MathUtil.jm_getInstance_0))
    
    
     nil)
        (setf (slot-value this 'f_geographicMapCellPositionFactoryInterface) _geographicMapCellPositionFactoryInterface)
        (setf (slot-value this 'f_geographicMapCellPositionFactory) (jm_getInstance_1 _geographicMapCellPositionBaseFactory this))
        (setf (slot-value this 'f_geographicMapCellTypeFactory) _geographicMapCellTypeFactory)))
  this)

    
(unless (fboundp 'jm_getCellPosition_2) (defgeneric jm_getCellPosition_2 (this p1 p2)))
(defmethod jm_getCellPosition_2 ((this BasicGeographicMap) _direction _oldGeographicMapCellPosition)
  (declare (ignorable this _direction _oldGeographicMapCellPosition))
  (let ()
    (block jreturn
        (let ((jswitch _direction))
            (cond
                ((or (equal jswitch 0))
                (return-from jreturn (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) (JR.i32 (- (jm_getColumn_0 _oldGeographicMapCellPosition) 1)) (jm_getRow_0 _oldGeographicMapCellPosition))))
                ((or (equal jswitch 1))
                (return-from jreturn (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) (JR.i32 (+ (jm_getColumn_0 _oldGeographicMapCellPosition) 1)) (jm_getRow_0 _oldGeographicMapCellPosition))))
                ((or (equal jswitch 2))
                (return-from jreturn (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) (jm_getColumn_0 _oldGeographicMapCellPosition) (JR.i32 (- (jm_getRow_0 _oldGeographicMapCellPosition) 1)))))
                ((or (equal jswitch 3))
                (return-from jreturn (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) (jm_getColumn_0 _oldGeographicMapCellPosition) (JR.i32 (+ (jm_getRow_0 _oldGeographicMapCellPosition) 1)))))
                (t
                (JR.throw (JR.newException "Exception" "Only Four Directions"))))))))

    
(unless (fboundp 'jm_getCellPositionNoThrow_2) (defgeneric jm_getCellPositionNoThrow_2 (this p1 p2)))
(defmethod jm_getCellPositionNoThrow_2 ((this BasicGeographicMap) _direction _oldGeographicMapCellPosition)
  (declare (ignorable this _direction _oldGeographicMapCellPosition))
  (let ()
    (block jreturn
        (let ((jswitch _direction))
            (cond
                ((or (equal jswitch 0))
                (if (>= (JR.i32 (- (jm_getColumn_0 _oldGeographicMapCellPosition) 1)) 0)
                    (progn
                    (return-from jreturn (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) (JR.i32 (- (jm_getColumn_0 _oldGeographicMapCellPosition) 1)) (jm_getRow_0 _oldGeographicMapCellPosition))))
                    (progn
                    (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                ((or (equal jswitch 1))
                (if (< (JR.i32 (+ (jm_getColumn_0 _oldGeographicMapCellPosition) 1)) (jm_getColumns_0 (jm_getAllBinaryTiledLayer_0 this)))
                    (progn
                    (return-from jreturn (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) (JR.i32 (+ (jm_getColumn_0 _oldGeographicMapCellPosition) 1)) (jm_getRow_0 _oldGeographicMapCellPosition))))
                    (progn
                    (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                ((or (equal jswitch 2))
                (if (>= (JR.i32 (- (jm_getRow_0 _oldGeographicMapCellPosition) 1)) 0)
                    (progn
                    (return-from jreturn (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) (jm_getColumn_0 _oldGeographicMapCellPosition) (JR.i32 (- (jm_getRow_0 _oldGeographicMapCellPosition) 1)))))
                    (progn
                    (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                ((or (equal jswitch 3))
                (if (< (JR.i32 (+ (jm_getRow_0 _oldGeographicMapCellPosition) 1)) (jm_getRows_0 (jm_getAllBinaryTiledLayer_0 this)))
                    (progn
                    (return-from jreturn (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) (jm_getColumn_0 _oldGeographicMapCellPosition) (JR.i32 (+ (jm_getRow_0 _oldGeographicMapCellPosition) 1)))))
                    (progn
                    (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                (t
                (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))))))

    
(unless (fboundp 'jm_isOfFourDirections_2) (defgeneric jm_isOfFourDirections_2 (this p1 p2)))
(defmethod jm_isOfFourDirections_2 ((this BasicGeographicMap) _oldGeographicMapCellPosition _newGeographicMapCellPosition)
  (declare (ignorable this _oldGeographicMapCellPosition _newGeographicMapCellPosition))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index 4) do
                (block jcontinue
            (if (eq _newGeographicMapCellPosition (jm_getCellPositionNoThrow_2 this _index _oldGeographicMapCellPosition))
                (progn
                (return-from jreturn t))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getCellPositionAtXY_2) (defgeneric jm_getCellPositionAtXY_2 (this p1 p2)))
(defmethod jm_getCellPositionAtXY_2 ((this BasicGeographicMap) _x _y)
  (declare (ignorable this _x _y))
  (let (_allBinaryTiledLayer _i_column _i_row)
  (declare (ignorable _allBinaryTiledLayer _i_column _i_row))
    (block jreturn
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (setf _i_column (jm_abs_1 (slot-value this 'f_mathUtil) (JR.idiv _x (jm_getCellHeight_0 _allBinaryTiledLayer))))
        (setf _i_row (jm_abs_1 (slot-value this 'f_mathUtil) (JR.idiv _y (jm_getCellWidth_0 _allBinaryTiledLayer))))
        (return-from jreturn (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) _i_column _i_row)))))

    
(unless (fboundp 'jm_getCellPositionAtXYNoThrow_2) (defgeneric jm_getCellPositionAtXYNoThrow_2 (this p1 p2)))
(defmethod jm_getCellPositionAtXYNoThrow_2 ((this BasicGeographicMap) _x _y)
  (declare (ignorable this _x _y))
  (let (_allBinaryTiledLayer _i_column _i_row)
  (declare (ignorable _allBinaryTiledLayer _i_column _i_row))
    (block jreturn
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (setf _i_column (jm_abs_1 (slot-value this 'f_mathUtil) (JR.idiv _x (jm_getCellHeight_0 _allBinaryTiledLayer))))
        (setf _i_row (jm_abs_1 (slot-value this 'f_mathUtil) (JR.idiv _y (jm_getCellWidth_0 _allBinaryTiledLayer))))
        (if (and (> (jm_getColumns_0 _allBinaryTiledLayer) _i_column) (> (jm_getRows_0 _allBinaryTiledLayer) _i_row))
            (progn
            (handler-case (progn
                (return-from jreturn (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) _i_column _i_row)))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))))
            (progn
            (return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))))

    
(unless (fboundp 'jm_isOnMap_1) (defgeneric jm_isOnMap_1 (this p1)))
(defmethod jm_isOnMap_1 ((this BasicGeographicMap) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let (_allBinaryTiledLayer _i_column _i_row)
  (declare (ignorable _allBinaryTiledLayer _i_column _i_row))
    (block jreturn
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (setf _i_column (jm_getColumn_0 _geographicMapCellPosition))
        (setf _i_row (jm_getRow_0 _geographicMapCellPosition))
        (if (and (> (jm_getColumns_0 _allBinaryTiledLayer) _i_column) (> (jm_getRows_0 _allBinaryTiledLayer) _i_row))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_getCellPositionAtNoThrow_5) (defgeneric jm_getCellPositionAtNoThrow_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_getCellPositionAtNoThrow_5 ((this BasicGeographicMap) _x _y _x2 _y2 _geographicMapCellPositionList)
  (declare (ignorable this _x _y _x2 _y2 _geographicMapCellPositionList))
  (let (_allBinaryTiledLayer _i_columnMin _i_rowMin _i_columnMax _i_rowMax _rowIndex _columnIndex)
  (declare (ignorable _allBinaryTiledLayer _i_columnMin _i_rowMin _i_columnMax _i_rowMax _rowIndex _columnIndex))
    (block jreturn
        (jm_clear_0 _geographicMapCellPositionList)
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (setf _i_columnMin (jm_abs_1 (slot-value this 'f_mathUtil) (JR.idiv _x (jm_getCellHeight_0 _allBinaryTiledLayer))))
        (setf _i_rowMin (jm_abs_1 (slot-value this 'f_mathUtil) (JR.idiv _y (jm_getCellWidth_0 _allBinaryTiledLayer))))
        (setf _i_columnMax (JR.i32 (+ (jm_abs_1 (slot-value this 'f_mathUtil) (JR.idiv _x2 (jm_getCellHeight_0 _allBinaryTiledLayer))) 1)))
        (setf _i_rowMax (JR.i32 (+ (jm_abs_1 (slot-value this 'f_mathUtil) (JR.idiv _y2 (jm_getCellWidth_0 _allBinaryTiledLayer))) 1)))
        (progn
            (setf _columnIndex _i_columnMin)
            (block jbreak (loop while (< _columnIndex _i_columnMax) do
                (block jcontinue
            (progn
                (setf _rowIndex _i_rowMin)
                (block jbreak (loop while (< _rowIndex _i_rowMax) do
                    (block jcontinue
                (if (and (> (jm_getColumns_0 _allBinaryTiledLayer) _columnIndex) (> (jm_getRows_0 _allBinaryTiledLayer) _rowIndex))
                    (progn
                    (jm_add_1 _geographicMapCellPositionList (jm_getAt_2 (slot-value this 'f_geographicMapCellPositionFactory) _columnIndex _rowIndex)))))
                    (setf _rowIndex (JR.i32 (+ _rowIndex 1)))))))
                (setf _columnIndex (JR.i32 (+ _columnIndex 1))))))
        (return-from jreturn _geographicMapCellPositionList))))

    
(unless (fboundp 'jm_getCellPositionsAt_3) (defgeneric jm_getCellPositionsAt_3 (this p1 p2 p3)))
(defmethod jm_getCellPositionsAt_3 ((this BasicGeographicMap) _layer _currentCellPositionArray _cellPositionArray)
  (declare (ignorable this _layer _currentCellPositionArray _cellPositionArray))
  (let (_hasChanged _size _size2 _xPortion _yPortion _x _y _index2 _index)
  (declare (ignorable _hasChanged _size _size2 _xPortion _yPortion _x _y _index2 _index))
    (block jreturn
        (setf _hasChanged nil)
        (setf _size (length _cellPositionArray))
        (setf _size2 (length (aref _cellPositionArray 0)))
        (setf _xPortion (JR.idiv (jm_getXP_0 _layer) (JR.i32 (- _size 1))))
        (setf _yPortion (JR.idiv (jm_getYP_0 _layer) (JR.i32 (- _size 1))))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (progn
                (setf _index2 0)
                (block jbreak (loop while (< _index2 _size2) do
                    (block jcontinue
                (setf _x (JR.i32 (* _xPortion _index)))
                (setf _y (JR.i32 (* _yPortion _index)))
                (setf (aref (aref _cellPositionArray _index) _index2) (jm_getCellPositionAtXY_2 this _x _y))
                (if (not (eq (aref (aref _currentCellPositionArray _index) _index2) (aref (aref _cellPositionArray _index) _index2)))
                    (progn
                    (setf _hasChanged t))))
                    (setf _index2 (JR.i32 (+ _index2 1)))))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _hasChanged))))

    
(unless (fboundp 'jm_getCellTypeAtXY_2) (defgeneric jm_getCellTypeAtXY_2 (this p1 p2)))
(defmethod jm_getCellTypeAtXY_2 ((this BasicGeographicMap) _x _y)
  (declare (ignorable this _x _y))
  (let (_cellPosition)
  (declare (ignorable _cellPosition))
    (block jreturn
        (setf _cellPosition (jm_getCellPositionAtXY_2 this _x _y))
        (return-from jreturn (jm_getCellTypeAt_1 this _cellPosition)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFactory_0) (defgeneric jm_getGeographicMapCellPositionFactory_0 (this)))
(defmethod jm_getGeographicMapCellPositionFactory_0 ((this BasicGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_geographicMapCellPositionFactory)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFactoryInterface_0) (defgeneric jm_getGeographicMapCellPositionFactoryInterface_0 (this)))
(defmethod jm_getGeographicMapCellPositionFactoryInterface_0 ((this BasicGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_geographicMapCellPositionFactoryInterface)))))

    
(unless (fboundp 'jm_getGeographicMapCellTypeFactory_0) (defgeneric jm_getGeographicMapCellTypeFactory_0 (this)))
(defmethod jm_getGeographicMapCellTypeFactory_0 ((this BasicGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_geographicMapCellTypeFactory)))))

    
(unless (fboundp 'jm_getId_0) (defgeneric jm_getId_0 (this)))
(defmethod jm_getId_0 ((this BasicGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this BasicGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this BasicGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (call-next-method this))))

    
(unless (fboundp 'jm_getAllBinaryTiledLayer_0) (defgeneric jm_getAllBinaryTiledLayer_0 (this)))
(defmethod jm_getAllBinaryTiledLayer_0 ((this BasicGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))

    
(unless (fboundp 'jm_getCellTypeFromMapCellTypeInt_1) (defgeneric jm_getCellTypeFromMapCellTypeInt_1 (this p1)))
(defmethod jm_getCellTypeFromMapCellTypeInt_1 ((this BasicGeographicMap) _cellTypeId)
  (declare (ignorable this _cellTypeId))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this _cellTypeId)))))

    
(unless (fboundp 'jm_getCellTypeAt_1) (defgeneric jm_getCellTypeAt_1 (this p1)))
(defmethod jm_getCellTypeAt_1 ((this BasicGeographicMap) _cellPosition)
  (declare (ignorable this _cellPosition))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this _cellPosition)))))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (defgeneric jm_getForegroundBasicColor_0 (this)))
(defmethod jm_getForegroundBasicColor_0 ((this BasicGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (defgeneric jm_getBackgroundBasicColor_0 (this)))
(defmethod jm_getBackgroundBasicColor_0 ((this BasicGeographicMap))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (call-next-method this)))))
(JR.inheritStatics "BasicGeographicMap" "SimpleGeographicMap")
(JR.inheritStatics "BasicGeographicMap" "GeographicMapInterface")


(JR.classPackage "BasicGeographicMap" "org.allbinary.media.graphics.geography.map")

