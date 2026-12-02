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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AllBinaryTiledLayer (Layer)
  ((f_cellWidth :initform 0)
   (f_cellHeight :initform 0)
   (f_halfWidth :initform 0)
   (f_halfHeight :initform 0)
   (f_halfCellWidth :initform 0)
   (f_halfCellHeight :initform 0)
   (f_dataId :initform nil)))

    
(defun AllBinaryTiledLayer.jnew_5 (_dataId _width _height _cellWidth _cellHeight)
  (declare (ignorable _dataId _width _height _cellWidth _cellHeight))
  (let ((this (make-instance 'AllBinaryTiledLayer)))
    (AllBinaryTiledLayer.jinit_5 this _dataId _width _height _cellWidth _cellHeight)
    this))

(defun AllBinaryTiledLayer.jinit_5 (this _dataId _width _height _cellWidth _cellHeight)
  (declare (ignorable this _dataId _width _height _cellWidth _cellHeight))
  (let ()
    (block jreturn
        (progn (JR.superInit "Layer" 2 this 0 0)
    
    
    
    
    
    
     nil)
        (setf (slot-value this 'f_dataId) _dataId)
        (jm_setLayerWidth_1 this _width)
        (jm_setLayerHeight_1 this _height)
        (jm_setPosition_3 this 0 0 0)
        (setf (slot-value this 'f_cellWidth) _cellWidth)
        (setf (slot-value this 'f_cellHeight) _cellHeight)
        (setf (slot-value this 'f_halfWidth) (ash (jm_getWidth_0 this) (- (logand 1 31))))
        (setf (slot-value this 'f_halfHeight) (ash (jm_getHeight_0 this) (- (logand 1 31))))
        (setf (slot-value this 'f_halfCellWidth) (ash _cellWidth (- (logand 1 31))))
        (setf (slot-value this 'f_halfCellHeight) (ash _cellHeight (- (logand 1 31))))))
  this)

    
(unless (fboundp 'jm_setCells_1) (defgeneric jm_setCells_1 (this p1)))
(defmethod jm_setCells_1 ((this AllBinaryTiledLayer) _mapTwoDArray)
  (declare (ignorable this _mapTwoDArray))
  (let (_stringBuffer _rows _columns _row _col)
  (declare (ignorable _stringBuffer _rows _columns _row _col))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "Start: r: ")
        (jm_appendint_1 _stringBuffer (length _mapTwoDArray))
        (jm_append_1 _stringBuffer " c: ")
        (jm_appendint_1 _stringBuffer (length (aref _mapTwoDArray 0)))
        (jm_append_1 _stringBuffer " rows: ")
        (jm_appendint_1 _stringBuffer (jm_getRows_0 this))
        (jm_append_1 _stringBuffer " columns: ")
        (jm_appendint_1 _stringBuffer (jm_getColumns_0 this))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "setCells")
        (setf _rows (jm_getRows_0 this))
        (setf _columns (jm_getColumns_0 this))
        (progn
            (setf _col 0)
            (block jbreak (loop while (< _col _columns) do
                (block jcontinue
            (progn
                (setf _row 0)
                (block jbreak (loop while (< _row _rows) do
                    (block jcontinue
                (jm_setCell_3 this _col _row (aref (aref _mapTwoDArray _row) _col)))
                    (setf _row (JR.i32 (+ _row 1)))))))
                (setf _col (JR.i32 (+ _col 1)))))))))

    
(unless (fboundp 'jm_updateCells_3) (defgeneric jm_updateCells_3 (this p1 p2 p3)))
(defmethod jm_updateCells_3 ((this AllBinaryTiledLayer) _mapTwoDArray _fromTileId _toTileId)
  (declare (ignorable this _mapTwoDArray _fromTileId _toTileId))
  (let (_rows _columns _row _col)
  (declare (ignorable _rows _columns _row _col))
    (block jreturn
        (setf _rows (jm_getRows_0 this))
        (setf _columns (jm_getColumns_0 this))
        (progn
            (setf _col 0)
            (block jbreak (loop while (< _col _columns) do
                (block jcontinue
            (progn
                (setf _row 0)
                (block jbreak (loop while (< _row _rows) do
                    (block jcontinue
                (if (= _fromTileId (aref (aref _mapTwoDArray _row) _col))
                    (progn
                    (setf (aref (aref _mapTwoDArray _row) _col) _toTileId)
                    (jm_setCell_3 this _col _row (aref (aref _mapTwoDArray _row) _col)))))
                    (setf _row (JR.i32 (+ _row 1)))))))
                (setf _col (JR.i32 (+ _col 1)))))))))

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.className this)))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this AllBinaryTiledLayer) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_paintThreed_1) (defgeneric jm_paintThreed_1 (this p1)))
(defmethod jm_paintThreed_1 ((this AllBinaryTiledLayer) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getX2_0) (defgeneric jm_getX2_0 (this)))
(defmethod jm_getX2_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (slot-value this 'f_x) (jm_getWidth_0 this)))))))

    
(unless (fboundp 'jm_getY2_0) (defgeneric jm_getY2_0 (this)))
(defmethod jm_getY2_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (slot-value this 'f_y) (jm_getHeight_0 this)))))))

    
(unless (fboundp 'jm_getZ2_0) (defgeneric jm_getZ2_0 (this)))
(defmethod jm_getZ2_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ (slot-value this 'f_z) (jm_getDepth_0 this)))))))

    
(unless (fboundp 'jm_getCellWidth_0) (defgeneric jm_getCellWidth_0 (this)))
(defmethod jm_getCellWidth_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_cellWidth)))))

    
(unless (fboundp 'jm_getCellHeight_0) (defgeneric jm_getCellHeight_0 (this)))
(defmethod jm_getCellHeight_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_cellHeight)))))

    
(unless (fboundp 'jm_getCell_2) (defgeneric jm_getCell_2 (this p1 p2)))
(defmethod jm_getCell_2 ((this AllBinaryTiledLayer) _col _row)
  (declare (ignorable this _col _row))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getColumns_0) (defgeneric jm_getColumns_0 (this)))
(defmethod jm_getColumns_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getRows_0) (defgeneric jm_getRows_0 (this)))
(defmethod jm_getRows_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_setCell_3) (defgeneric jm_setCell_3 (this p1 p2 p3)))
(defmethod jm_setCell_3 ((this AllBinaryTiledLayer) _col _row _tileIndex)
  (declare (ignorable this _col _row _tileIndex))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getHalfWidth_0) (defgeneric jm_getHalfWidth_0 (this)))
(defmethod jm_getHalfWidth_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_halfWidth)))))

    
(unless (fboundp 'jm_getHalfHeight_0) (defgeneric jm_getHalfHeight_0 (this)))
(defmethod jm_getHalfHeight_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_halfHeight)))))

    
(unless (fboundp 'jm_getDataId_0) (defgeneric jm_getDataId_0 (this)))
(defmethod jm_getDataId_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_dataId)))))

    
(unless (fboundp 'jm_getHalfCellWidth_0) (defgeneric jm_getHalfCellWidth_0 (this)))
(defmethod jm_getHalfCellWidth_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_halfCellWidth)))))

    
(unless (fboundp 'jm_getHalfCellHeight_0) (defgeneric jm_getHalfCellHeight_0 (this)))
(defmethod jm_getHalfCellHeight_0 ((this AllBinaryTiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_halfCellHeight)))))

    
(unless (fboundp 'jm_isOnTileLayer_2) (defgeneric jm_isOnTileLayer_2 (this p1 p2)))
(defmethod jm_isOnTileLayer_2 ((this AllBinaryTiledLayer) _column _row)
  (declare (ignorable this _column _row))
  (let ()
    (block jreturn
        (if (and (and (and (> (jm_getColumns_0 this) _column) (> (jm_getRows_0 this) _row)) (>= _row 0)) (>= _column 0))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_getAnimatedTile_1) (defgeneric jm_getAnimatedTile_1 (this p1)))
(defmethod jm_getAnimatedTile_1 ((this AllBinaryTiledLayer) _animationTileIndex)
  (declare (ignorable this _animationTileIndex))
  (let ()
    (block jreturn
        (return-from jreturn _animationTileIndex))))
(JR.inheritStatics "AllBinaryTiledLayer" "Layer")
(JR.inheritStatics "AllBinaryTiledLayer" "NamedInterface")
(JR.inheritStatics "AllBinaryTiledLayer" "PaintableInterface")


(JR.classPackage "AllBinaryTiledLayer" "org.allbinary.game.layer")

