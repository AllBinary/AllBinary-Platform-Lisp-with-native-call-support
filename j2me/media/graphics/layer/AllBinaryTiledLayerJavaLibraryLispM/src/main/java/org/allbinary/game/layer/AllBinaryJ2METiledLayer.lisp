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

(defclass AllBinaryJ2METiledLayer (AllBinaryTiledLayer)
  ((f_tiledLayerP :initform nil)
   (f_debugColor :initform 0)
   (f_font2 :initform nil)))

    
(defun AllBinaryJ2METiledLayer.jnew_4 (_dataId _tiledLayer _mapTwoDArray _debugColor)
  (declare (ignorable _dataId _tiledLayer _mapTwoDArray _debugColor))
  (let ((this (make-instance 'AllBinaryJ2METiledLayer)))
    (AllBinaryJ2METiledLayer.jinit_4 this _dataId _tiledLayer _mapTwoDArray _debugColor)
    this))

(defun AllBinaryJ2METiledLayer.jinit_4 (this _dataId _tiledLayer _mapTwoDArray _debugColor)
  (declare (ignorable this _dataId _tiledLayer _mapTwoDArray _debugColor))
  (let ()
    (block jreturn
        (progn (JR.superInit "AllBinaryTiledLayer" 5 this _dataId (jm_getWidth_0 _tiledLayer) (jm_getHeight_0 _tiledLayer) (jm_getCellWidth_0 _tiledLayer) (jm_getCellHeight_0 _tiledLayer))
    
    
    (setf (slot-value this 'f_font2) (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) 4)) nil)
        (setf (slot-value this 'f_tiledLayerP) _tiledLayer)
        (setf (slot-value this 'f_debugColor) _debugColor)
        (jm_setCells_1 this _mapTwoDArray)))
  this)

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this AllBinaryJ2METiledLayer) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (jm_paint_1 (slot-value this 'f_tiledLayerP) _graphics))))

    
(unless (fboundp 'jm_paintDebug_1) (defgeneric jm_paintDebug_1 (this p1)))
(defmethod jm_paintDebug_1 ((this AllBinaryJ2METiledLayer) _graphics)
  (declare (ignorable this _graphics))
  (let (_font _x _y _firstColumn _firstRow _totalColumns _totalRows _x0 _tile _tileHeight _tileWidth _commonSeps _stringMaker _columnIndex _rowIndex)
  (declare (ignorable _font _x _y _firstColumn _firstRow _totalColumns _totalRows _x0 _tile _tileHeight _tileWidth _commonSeps _stringMaker _columnIndex _rowIndex))
    (block jreturn
        (setf _font (jm_getFont_0 _graphics))
        (jm_setFont_1 _graphics (slot-value this 'f_font2))
        (jm_setColor_1 _graphics (slot-value this 'f_debugColor))
        (setf _x (jm_getX_0 (slot-value this 'f_tiledLayerP)))
        (setf _y (jm_getY_0 (slot-value this 'f_tiledLayerP)))
        (setf _firstColumn 0)
        (setf _firstRow 0)
        (setf _totalColumns (jm_getColumns_0 (slot-value this 'f_tiledLayerP)))
        (setf _totalRows (jm_getRows_0 (slot-value this 'f_tiledLayerP)))
        (setf _x0 _x)
        (setf _tile 0)
        (setf _tileHeight (jm_getCellHeight_0 (slot-value this 'f_tiledLayerP)))
        (setf _tileWidth (jm_getCellWidth_0 (slot-value this 'f_tiledLayerP)))
        (setf _commonSeps (CommonSeps.jm_getInstance_0))
        (setf _stringMaker (StringMaker.jnew_0))
        (progn
            (setf _rowIndex _firstRow)
            (block jbreak (loop while (< _rowIndex _totalRows) do
                (block jcontinue
            (setf _x _x0)
            (progn
                (setf _columnIndex _firstColumn)
                (block jbreak (loop while (< _columnIndex _totalColumns) do
                    (block jcontinue
                (setf _tile (jm_getCell_2 (slot-value this 'f_tiledLayerP) _columnIndex _rowIndex))
                (if (< _tile 0)
                    (progn
                    (setf _tile (jm_getAnimatedTile_1 (slot-value this 'f_tiledLayerP) _tile))))
                (if (= _tile 0)
                    (progn
                    (return-from jcontinue)))
                (setf _tile (JR.i32 (- _tile 1)))
                (jm_delete_2 _stringMaker 0 (jm_length_0 _stringMaker))
                (jm_drawString_4 _graphics (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 _stringMaker _columnIndex) (slot-value _commonSeps 'f_COMMA)) _rowIndex) (slot-value _commonSeps 'f_COLON)) _tile)) (JR.i32 (+ _x 5)) (JR.i32 (+ _y 10)) 0))
                    (setf _columnIndex (JR.i32 (+ _columnIndex 1)))
                    (setf _x (JR.i32 (+ _x _tileWidth)))))))
                (setf _rowIndex (JR.i32 (+ _rowIndex 1)))
                (setf _y (JR.i32 (+ _y _tileHeight))))))
        (jm_setFont_1 _graphics _font))))

    
(unless (fboundp 'jm_moveDXY_2) (defgeneric jm_moveDXY_2 (this p1 p2)))
(defmethod jm_moveDXY_2 ((this AllBinaryJ2METiledLayer) _dx _dy)
  (declare (ignorable this _dx _dy))
  (let ()
    (block jreturn
        (jm_move_2 (slot-value this 'f_tiledLayerP) _dx _dy)
        (call-next-method this (JR.i32 (- _dx)) (JR.i32 (- _dy))))))

    
(unless (fboundp 'jm_setPosition_3) (defgeneric jm_setPosition_3 (this p1 p2 p3)))
(defmethod jm_setPosition_3 ((this AllBinaryJ2METiledLayer) _x _y _z)
  (declare (ignorable this _x _y _z))
  (let ()
    (block jreturn
        (jm_setPosition_2 (slot-value this 'f_tiledLayerP) _x _y)
        (call-next-method this (JR.i32 (- _x)) (JR.i32 (- _y)) _z))))

    
(unless (fboundp 'jm_getTiledLayer_0) (defgeneric jm_getTiledLayer_0 (this)))
(defmethod jm_getTiledLayer_0 ((this AllBinaryJ2METiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_tiledLayerP)))))

    
(unless (fboundp 'jm_getCellWidth_0) (defgeneric jm_getCellWidth_0 (this)))
(defmethod jm_getCellWidth_0 ((this AllBinaryJ2METiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getCellWidth_0 (slot-value this 'f_tiledLayerP))))))

    
(unless (fboundp 'jm_getCellHeight_0) (defgeneric jm_getCellHeight_0 (this)))
(defmethod jm_getCellHeight_0 ((this AllBinaryJ2METiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getCellHeight_0 (slot-value this 'f_tiledLayerP))))))

    
(unless (fboundp 'jm_getCell_2) (defgeneric jm_getCell_2 (this p1 p2)))
(defmethod jm_getCell_2 ((this AllBinaryJ2METiledLayer) _col _row)
  (declare (ignorable this _col _row))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getCell_2 (slot-value this 'f_tiledLayerP) _col _row)))))

    
(unless (fboundp 'jm_getColumns_0) (defgeneric jm_getColumns_0 (this)))
(defmethod jm_getColumns_0 ((this AllBinaryJ2METiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getColumns_0 (slot-value this 'f_tiledLayerP))))))

    
(unless (fboundp 'jm_getRows_0) (defgeneric jm_getRows_0 (this)))
(defmethod jm_getRows_0 ((this AllBinaryJ2METiledLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getRows_0 (slot-value this 'f_tiledLayerP))))))

    
(unless (fboundp 'jm_setCell_3) (defgeneric jm_setCell_3 (this p1 p2 p3)))
(defmethod jm_setCell_3 ((this AllBinaryJ2METiledLayer) _col _row _index)
  (declare (ignorable this _col _row _index))
  (let ()
    (block jreturn
        (jm_setCell_3 (slot-value this 'f_tiledLayerP) _col _row _index))))

    
(unless (fboundp 'jm_getAnimatedTile_1) (defgeneric jm_getAnimatedTile_1 (this p1)))
(defmethod jm_getAnimatedTile_1 ((this AllBinaryJ2METiledLayer) _animationTileIndex)
  (declare (ignorable this _animationTileIndex))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getAnimatedTile_1 (slot-value this 'f_tiledLayerP) _animationTileIndex)))))
(JR.inheritStatics "AllBinaryJ2METiledLayer" "AllBinaryTiledLayer")


(JR.classPackage "AllBinaryJ2METiledLayer" "org.allbinary.game.layer")

