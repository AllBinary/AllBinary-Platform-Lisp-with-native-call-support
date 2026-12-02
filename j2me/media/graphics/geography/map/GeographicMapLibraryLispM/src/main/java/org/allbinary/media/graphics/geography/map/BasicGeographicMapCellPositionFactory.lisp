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

(defclass BasicGeographicMapCellPositionFactory (JObject)
  ((f_logUtil :initform nil)
   (f_geographicMapCellPositionArray :initform nil)
   (f_geographicMapInterface :initform nil)
   (f_geographicMapCellPositionFactoryInterface :initform nil)
   (f_columns :initform 0)
   (f_rows :initform 0)
   (f_tiledLayer :initform nil)))

    
(defun BasicGeographicMapCellPositionFactory.jnew_1 (_geographicMapInterface)
  (declare (ignorable _geographicMapInterface))
  (let ((this (make-instance 'BasicGeographicMapCellPositionFactory)))
    (BasicGeographicMapCellPositionFactory.jinit_1 this _geographicMapInterface)
    this))

(defun BasicGeographicMapCellPositionFactory.jinit_1 (this _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_geographicMapInterface) _geographicMapInterface)
        (setf (slot-value this 'f_geographicMapCellPositionFactoryInterface) (jm_getGeographicMapCellPositionFactoryInterface_0 (slot-value this 'f_geographicMapInterface)))
        (setf (slot-value this 'f_tiledLayer) (jm_getAllBinaryTiledLayer_0 (slot-value this 'f_geographicMapInterface)))
        (setf (slot-value this 'f_columns) (jm_getColumns_0 (slot-value this 'f_tiledLayer)))
        (setf (slot-value this 'f_rows) (jm_getRows_0 (slot-value this 'f_tiledLayer)))
        (setf (slot-value this 'f_geographicMapCellPositionArray) (JR.newArray nil (slot-value this 'f_rows) (slot-value this 'f_columns)))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this BasicGeographicMapCellPositionFactory))
  (declare (ignorable this))
  (let (_tiledLayer _columns _rows _width _height _row _column)
  (declare (ignorable _tiledLayer _columns _rows _width _height _row _column))
    (block jreturn
        (setf _tiledLayer (slot-value this 'f_tiledLayer))
        (setf _columns (jm_getColumns_0 this))
        (setf _rows (jm_getRows_0 this))
        (setf _width (jm_getCellWidth_0 _tiledLayer))
        (setf _height (jm_getCellHeight_0 _tiledLayer))
        (progn
            (setf _column 0)
            (block jbreak (loop while (< _column _columns) do
                (block jcontinue
            (progn
                (setf _row 0)
                (block jbreak (loop while (< _row _rows) do
                    (block jcontinue
                (jm_createInstance_4 this _column _row _width _height))
                    (setf _row (JR.i32 (+ _row 1)))))))
                (setf _column (JR.i32 (+ _column 1)))))))))

    
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this BasicGeographicMapCellPositionFactory) _geographicMapCelPositionFactoryInitVisitorInterface)
  (declare (ignorable this _geographicMapCelPositionFactoryInitVisitorInterface))
  (let (_tiledLayer _columns _rows _cellPosition _row _column _commonSeps)
  (declare (ignorable _tiledLayer _columns _rows _cellPosition _row _column _commonSeps))
    (block jreturn
        (setf _tiledLayer (slot-value this 'f_tiledLayer))
        (setf _columns (jm_getColumns_0 this))
        (setf _rows (jm_getRows_0 this))
        (handler-case (progn
            (setf _cellPosition nil)
            (progn
                (setf _column 0)
                (block jbreak (loop while (< _column _columns) do
                    (block jcontinue
                (progn
                    (setf _row 0)
                    (block jbreak (loop while (< _row _rows) do
                        (block jcontinue
                    (setf _cellPosition (jm_getAt_2 this _column _row))
                    (jm_visit_2 _geographicMapCelPositionFactoryInitVisitorInterface _tiledLayer _cellPosition))
                        (setf _row (JR.i32 (+ _row 1)))))))
                    (setf _column (JR.i32 (+ _column 1)))))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonSeps (CommonSeps.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value _commonSeps 'f_BRACKET_OPEN)) _rows) (slot-value _commonSeps 'f_BRACKET_CLOSE)) (slot-value _commonSeps 'f_BRACKET_OPEN)) _columns) (slot-value _commonSeps 'f_BRACKET_CLOSE))) this "visit" _e)
            (JR.throw _e)))))))

    
(unless (fboundp 'jm_getAt_2) (defgeneric jm_getAt_2 (this p1 p2)))
(defmethod jm_getAt_2 ((this BasicGeographicMapCellPositionFactory) _i_column _i_row)
  (declare (ignorable this _i_column _i_row))
  (let ()
    (block jreturn
        (return-from jreturn (aref (aref (slot-value this 'f_geographicMapCellPositionArray) _i_row) _i_column)))))

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this BasicGeographicMapCellPositionFactory) _anotherMapGeographicMapCellPosition)
  (declare (ignorable this _anotherMapGeographicMapCellPosition))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getAt_2 this (jm_getColumn_0 _anotherMapGeographicMapCellPosition) (jm_getRow_0 _anotherMapGeographicMapCellPosition))))))

    
(unless (fboundp 'jm_createInstance_4) (defgeneric jm_createInstance_4 (this p1 p2 p3 p4)))
(defmethod jm_createInstance_4 ((this BasicGeographicMapCellPositionFactory) _i_column _i_row _width _height)
  (declare (ignorable this _i_column _i_row _width _height))
  (let (_cellPositionCanBeNull)
  (declare (ignorable _cellPositionCanBeNull))
    (block jreturn
        (setf _cellPositionCanBeNull (aref (aref (slot-value this 'f_geographicMapCellPositionArray) _i_row) _i_column))
        (if (null _cellPositionCanBeNull)
            (progn
            (setf _cellPositionCanBeNull (jm_getInstance_7 (slot-value this 'f_geographicMapCellPositionFactoryInterface) (slot-value this 'f_geographicMapInterface) _i_column _i_row (slot-value this 'f_columns) (slot-value this 'f_rows) _width _height))
            (setf (aref (aref (slot-value this 'f_geographicMapCellPositionArray) _i_row) _i_column) _cellPositionCanBeNull)))
        (return-from jreturn _cellPositionCanBeNull))))

    
(unless (fboundp 'jm_getColumns_0) (defgeneric jm_getColumns_0 (this)))
(defmethod jm_getColumns_0 ((this BasicGeographicMapCellPositionFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_columns)))))

    
(unless (fboundp 'jm_getRows_0) (defgeneric jm_getRows_0 (this)))
(defmethod jm_getRows_0 ((this BasicGeographicMapCellPositionFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_rows)))))


(JR.classPackage "BasicGeographicMapCellPositionFactory" "org.allbinary.media.graphics.geography.map")

