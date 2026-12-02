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

(defclass BasicGeographicMapUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar BasicGeographicMapUtil.jcell_instance :jnone)
(defun BasicGeographicMapUtil.jstatic_instance ()
  (when (eq BasicGeographicMapUtil.jcell_instance :jnone) (setf BasicGeographicMapUtil.jcell_instance (BasicGeographicMapUtil.jnew_0)))
  BasicGeographicMapUtil.jcell_instance)
(defun (setf BasicGeographicMapUtil.jstatic_instance) (value) (setf BasicGeographicMapUtil.jcell_instance value))

(defun BasicGeographicMapUtil.jnew_0 ()
  (let ((this (make-instance 'BasicGeographicMapUtil)))
    (BasicGeographicMapUtil.jinit_0 this)
    this))

(defun BasicGeographicMapUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun BasicGeographicMapUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (BasicGeographicMapUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getBorderingRow_2) (defgeneric jm_getBorderingRow_2 (this p1 p2)))
(defmethod jm_getBorderingRow_2 ((this BasicGeographicMapUtil) _direction _oldGeographicMapCellPosition)
  (declare (ignorable this _direction _oldGeographicMapCellPosition))
  (let (_LOCATION_CHANGE)
  (declare (ignorable _LOCATION_CHANGE))
    (block jreturn
        (setf _LOCATION_CHANGE 1)
        (let ((jswitch _direction))
            (cond
                ((or (equal jswitch 0))
                (return-from jreturn (jm_getRow_0 _oldGeographicMapCellPosition)))
                ((or (equal jswitch 1))
                (return-from jreturn (jm_getRow_0 _oldGeographicMapCellPosition)))
                ((or (equal jswitch 2))
                (return-from jreturn (JR.i32 (+ (jm_getRow_0 _oldGeographicMapCellPosition) _LOCATION_CHANGE))))
                ((or (equal jswitch 3))
                (return-from jreturn (JR.i32 (- (jm_getRow_0 _oldGeographicMapCellPosition) _LOCATION_CHANGE))))
                (t
                (JR.throw (JR.newException "Exception" "Only Four Directions"))))))))

    
(unless (fboundp 'jm_getBorderingColumn_2) (defgeneric jm_getBorderingColumn_2 (this p1 p2)))
(defmethod jm_getBorderingColumn_2 ((this BasicGeographicMapUtil) _direction _oldGeographicMapCellPosition)
  (declare (ignorable this _direction _oldGeographicMapCellPosition))
  (let (_LOCATION_CHANGE)
  (declare (ignorable _LOCATION_CHANGE))
    (block jreturn
        (setf _LOCATION_CHANGE 1)
        (let ((jswitch _direction))
            (cond
                ((or (equal jswitch 0))
                (return-from jreturn (JR.i32 (- (jm_getColumn_0 _oldGeographicMapCellPosition) _LOCATION_CHANGE))))
                ((or (equal jswitch 1))
                (return-from jreturn (JR.i32 (+ (jm_getColumn_0 _oldGeographicMapCellPosition) _LOCATION_CHANGE))))
                ((or (equal jswitch 2))
                (return-from jreturn (jm_getColumn_0 _oldGeographicMapCellPosition)))
                ((or (equal jswitch 3))
                (return-from jreturn (jm_getColumn_0 _oldGeographicMapCellPosition)))
                (t
                (JR.throw (JR.newException "Exception" "Only Four Directions"))))))))

    
(unless (fboundp 'jm_isSameCellPosition_2) (defgeneric jm_isSameCellPosition_2 (this p1 p2)))
(defmethod jm_isSameCellPosition_2 ((this BasicGeographicMapUtil) _fromGeographicMapCellPosition _toGeographicMapCellPosition)
  (declare (ignorable this _fromGeographicMapCellPosition _toGeographicMapCellPosition))
  (let (_fromColumn _fromRow _goColumn _goRow)
  (declare (ignorable _fromColumn _fromRow _goColumn _goRow))
    (block jreturn
        (setf _fromColumn (jm_getColumn_0 _fromGeographicMapCellPosition))
        (setf _fromRow (jm_getRow_0 _fromGeographicMapCellPosition))
        (setf _goColumn (jm_getColumn_0 _toGeographicMapCellPosition))
        (setf _goRow (jm_getRow_0 _toGeographicMapCellPosition))
        (if (and (= _fromColumn _goColumn) (= _fromRow _goRow))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_createAllBinaryTiledLayerArray_1) (defgeneric jm_createAllBinaryTiledLayerArray_1 (this p1)))
(defmethod jm_createAllBinaryTiledLayerArray_1 ((this BasicGeographicMapUtil) _geographicMapInterfaceArray)
  (declare (ignorable this _geographicMapInterfaceArray))
  (let (_tiledLayerArray)
  (declare (ignorable _tiledLayerArray))
    (block jreturn
        (setf _tiledLayerArray (JR.newArray nil (length _geographicMapInterfaceArray)))
        (return-from jreturn (jm_getAllBinaryTiledLayerArray_3 this _geographicMapInterfaceArray _tiledLayerArray 0)))))

    
(unless (fboundp 'jm_getAllBinaryTiledLayerArray_3) (defgeneric jm_getAllBinaryTiledLayerArray_3 (this p1 p2 p3)))
(defmethod jm_getAllBinaryTiledLayerArray_3 ((this BasicGeographicMapUtil) _geographicMapInterfaceArray _tiledLayerArray _startIndex)
  (declare (ignorable this _geographicMapInterfaceArray _tiledLayerArray _startIndex))
  (let (_geographicMapInterface _size _count _index)
  (declare (ignorable _geographicMapInterface _size _count _index))
    (block jreturn
        (setf _geographicMapInterface nil)
        (setf _size (length _geographicMapInterfaceArray))
        (setf _count 0)
        (progn
            (setf _index (JR.i32 (+ _size _startIndex)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) _startIndex) do
                (block jcontinue
            (setf _geographicMapInterface (aref _geographicMapInterfaceArray _index))
            (setf (aref _tiledLayerArray (prog1 _count (setf _count (JR.i32 (+ _count 1))))) (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))))))
        (return-from jreturn _tiledLayerArray))))

    
(unless (fboundp 'jm_move_3) (defgeneric jm_move_3 (this p1 p2 p3)))
(defmethod jm_move_3 ((this BasicGeographicMapUtil) _geographicMapInterfaceArray _dx _dy)
  (declare (ignorable this _geographicMapInterfaceArray _dx _dy))
  (let (_geographicMapInterface _size _index)
  (declare (ignorable _geographicMapInterface _size _index))
    (block jreturn
        (setf _geographicMapInterface nil)
        (setf _size (length _geographicMapInterfaceArray))
        (progn
            (setf _index _size)
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _geographicMapInterface (aref _geographicMapInterfaceArray _index))
            (jm_moveDXY_2 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface) _dx _dy))))))))

    
(unless (fboundp 'jm_setPosition_3) (defgeneric jm_setPosition_3 (this p1 p2 p3)))
(defmethod jm_setPosition_3 ((this BasicGeographicMapUtil) _geographicMapInterfaceArray _x _y)
  (declare (ignorable this _geographicMapInterfaceArray _x _y))
  (let (_geographicMapInterface _size _index)
  (declare (ignorable _geographicMapInterface _size _index))
    (block jreturn
        (setf _geographicMapInterface nil)
        (setf _size (length _geographicMapInterfaceArray))
        (progn
            (setf _index _size)
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _geographicMapInterface (aref _geographicMapInterfaceArray _index))
            (jm_setPosition_3 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface) _x _y (jm_getZP_0 (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))))))))))


(JR.classPackage "BasicGeographicMapUtil" "org.allbinary.media.graphics.geography.map")

