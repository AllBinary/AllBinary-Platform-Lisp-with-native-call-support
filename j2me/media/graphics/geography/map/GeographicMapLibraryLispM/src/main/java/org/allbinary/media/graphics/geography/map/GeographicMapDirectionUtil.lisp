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

(defclass GeographicMapDirectionUtil (JObject)
  ((f_MESSAGE :initform nil)
   (f_ERROR :initform nil)
   (f_EQUAL :initform nil)))

(defvar GeographicMapDirectionUtil.jcell_instance :jnone)
(defun GeographicMapDirectionUtil.jstatic_instance ()
  (when (eq GeographicMapDirectionUtil.jcell_instance :jnone) (setf GeographicMapDirectionUtil.jcell_instance (GeographicMapDirectionUtil.jnew_0)))
  GeographicMapDirectionUtil.jcell_instance)
(defun (setf GeographicMapDirectionUtil.jstatic_instance) (value) (setf GeographicMapDirectionUtil.jcell_instance value))

    
(defun GeographicMapDirectionUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GeographicMapDirectionUtil.jstatic_instance)))))

    
(defun GeographicMapDirectionUtil.jnew_0 ()
  (let ((this (make-instance 'GeographicMapDirectionUtil)))
    (GeographicMapDirectionUtil.jinit_0 this)
    this))

(defun GeographicMapDirectionUtil.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_MESSAGE) "Cell Position should have been cached!!!")
    (setf (slot-value this 'f_ERROR) "Error: ")
    (setf (slot-value this 'f_EQUAL) " == ")
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getDirectionFromCellPositionToAdjacentCellPosition_2) (defgeneric jm_getDirectionFromCellPositionToAdjacentCellPosition_2 (this p1 p2)))
(defmethod jm_getDirectionFromCellPositionToAdjacentCellPosition_2 ((this GeographicMapDirectionUtil) _fromGeographicMapCellPosition _toGeographicMapCellPosition)
  (declare (ignorable this _fromGeographicMapCellPosition _toGeographicMapCellPosition))
  (let (_fromColumn _fromRow _goColumn _goRow _directionFactory)
  (declare (ignorable _fromColumn _fromRow _goColumn _goRow _directionFactory))
    (block jreturn
        (setf _fromColumn (jm_getColumn_0 _fromGeographicMapCellPosition))
        (setf _fromRow (jm_getRow_0 _fromGeographicMapCellPosition))
        (setf _goColumn (jm_getColumn_0 _toGeographicMapCellPosition))
        (setf _goRow (jm_getRow_0 _toGeographicMapCellPosition))
        (setf _directionFactory (DirectionFactory.jm_getInstance_0))
        (if (= (JR.i32 (- _fromColumn 1)) _goColumn)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_LEFT)))
            (if (= (JR.i32 (+ _fromColumn 1)) _goColumn)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_RIGHT)))
            (if (= (JR.i32 (- _fromRow 1)) _goRow)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_UP)))
            (if (= (JR.i32 (+ _fromRow 1)) _goRow)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_DOWN)))
            (if (eq _fromGeographicMapCellPosition _toGeographicMapCellPosition)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_NO_DIRECTION)))
            (if (and (= _fromRow _goRow) (= _fromColumn _goColumn))
            (progn
            (JR.throw (JR.newException "Exception" (slot-value this 'f_MESSAGE))))))))))
        (return-from jreturn (slot-value _directionFactory 'f_NOT_BORDERED_WITH)))))

    
(unless (fboundp 'jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2) (defgeneric jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2 (this p1 p2)))
(defmethod jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2 ((this GeographicMapDirectionUtil) _fromGeographicMapCellPosition _toGeographicMapCellPosition)
  (declare (ignorable this _fromGeographicMapCellPosition _toGeographicMapCellPosition))
  (let (_fromColumn _fromRow _goColumn _goRow _directionFactory)
  (declare (ignorable _fromColumn _fromRow _goColumn _goRow _directionFactory))
    (block jreturn
        (setf _fromColumn (jm_getColumn_0 _fromGeographicMapCellPosition))
        (setf _fromRow (jm_getRow_0 _fromGeographicMapCellPosition))
        (setf _goColumn (jm_getColumn_0 _toGeographicMapCellPosition))
        (setf _goRow (jm_getRow_0 _toGeographicMapCellPosition))
        (setf _directionFactory (DirectionFactory.jm_getInstance_0))
        (if (= _fromRow _goRow)
            (progn
            (if (= (JR.i32 (- _fromColumn 1)) _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_LEFT)))
                (if (= (JR.i32 (+ _fromColumn 1)) _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_RIGHT))))))
            (if (= (JR.i32 (- _fromRow 1)) _goRow)
            (progn
            (if (= _fromColumn _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_UP))))
            (if (= (JR.i32 (- _fromColumn 1)) _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_UP_LEFT)))
                (if (= (JR.i32 (+ _fromColumn 1)) _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_UP_RIGHT))))))
            (if (= (JR.i32 (+ _fromRow 1)) _goRow)
            (progn
            (if (= _fromColumn _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_DOWN))))
            (if (= (JR.i32 (- _fromColumn 1)) _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_DOWN_LEFT)))
                (if (= (JR.i32 (+ _fromColumn 1)) _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_DOWN_RIGHT))))))
            (if (eq _fromGeographicMapCellPosition _toGeographicMapCellPosition)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_NO_DIRECTION)))
            (if (and (= _fromRow _goRow) (= _fromColumn _goColumn))
            (progn
            (JR.throw (JR.newException "Exception" (slot-value this 'f_MESSAGE)))))))))
        (return-from jreturn (slot-value _directionFactory 'f_NOT_BORDERED_WITH)))))

    
(unless (fboundp 'jm_getDirectionFromCellPositionToCellPosition_2) (defgeneric jm_getDirectionFromCellPositionToCellPosition_2 (this p1 p2)))
(defmethod jm_getDirectionFromCellPositionToCellPosition_2 ((this GeographicMapDirectionUtil) _fromGeographicMapCellPosition _toGeographicMapCellPosition)
  (declare (ignorable this _fromGeographicMapCellPosition _toGeographicMapCellPosition))
  (let (_fromColumn _fromRow _goColumn _goRow _directionFactory _stringMaker _string)
  (declare (ignorable _fromColumn _fromRow _goColumn _goRow _directionFactory _stringMaker _string))
    (block jreturn
        (setf _fromColumn (jm_getColumn_0 _fromGeographicMapCellPosition))
        (setf _fromRow (jm_getRow_0 _fromGeographicMapCellPosition))
        (setf _goColumn (jm_getColumn_0 _toGeographicMapCellPosition))
        (setf _goRow (jm_getRow_0 _toGeographicMapCellPosition))
        (setf _directionFactory (DirectionFactory.jm_getInstance_0))
        (if (> _fromColumn _goColumn)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_LEFT)))
            (if (< _fromColumn _goColumn)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_RIGHT)))
            (if (> _fromRow _goRow)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_UP)))
            (if (< _fromRow _goRow)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_DOWN)))))))
        (setf _stringMaker (StringMaker.jnew_0))
        (setf _string (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 _stringMaker (CellPosition.jm_toStringCellPosition_1 _fromGeographicMapCellPosition)) " == ") (CellPosition.jm_toStringCellPosition_1 _toGeographicMapCellPosition))))
        (jm_delete_2 _stringMaker 0 (jm_length_0 _stringMaker))
        (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 _stringMaker "Error: ") _string)))))))

    
(unless (fboundp 'jm_getEightDirectionFromCellPositionToCellPosition_2) (defgeneric jm_getEightDirectionFromCellPositionToCellPosition_2 (this p1 p2)))
(defmethod jm_getEightDirectionFromCellPositionToCellPosition_2 ((this GeographicMapDirectionUtil) _fromGeographicMapCellPosition _toGeographicMapCellPosition)
  (declare (ignorable this _fromGeographicMapCellPosition _toGeographicMapCellPosition))
  (let (_fromColumn _fromRow _goColumn _goRow _directionFactory _stringBuffer)
  (declare (ignorable _fromColumn _fromRow _goColumn _goRow _directionFactory _stringBuffer))
    (block jreturn
        (setf _fromColumn (jm_getColumn_0 _fromGeographicMapCellPosition))
        (setf _fromRow (jm_getRow_0 _fromGeographicMapCellPosition))
        (setf _goColumn (jm_getColumn_0 _toGeographicMapCellPosition))
        (setf _goRow (jm_getRow_0 _toGeographicMapCellPosition))
        (setf _directionFactory (DirectionFactory.jm_getInstance_0))
        (if (eq _fromGeographicMapCellPosition _toGeographicMapCellPosition)
            (progn
            (return-from jreturn (slot-value _directionFactory 'f_NO_DIRECTION)))
            (if (= _fromRow _goRow)
            (progn
            (if (> _fromColumn _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_LEFT)))
                (if (< _fromColumn _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_RIGHT))))))
            (if (> _fromRow _goRow)
            (progn
            (if (> _fromColumn _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_UP_LEFT)))
                (if (< _fromColumn _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_UP_RIGHT)))
                (if (= _fromColumn _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_UP)))))))
            (if (< _fromRow _goRow)
            (progn
            (if (> _fromColumn _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_DOWN_LEFT)))
                (if (< _fromColumn _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_DOWN_RIGHT)))
                (if (= _fromColumn _goColumn)
                (progn
                (return-from jreturn (slot-value _directionFactory 'f_DOWN)))))))))))
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (slot-value this 'f_ERROR))
        (jm_append_1 _stringBuffer (CellPosition.jm_toStringCellPosition_1 _fromGeographicMapCellPosition))
        (jm_append_1 _stringBuffer (slot-value this 'f_EQUAL))
        (jm_append_1 _stringBuffer (CellPosition.jm_toStringCellPosition_1 _toGeographicMapCellPosition))
        (JR.throw (JR.newException "Exception" (jm_toString_0 _stringBuffer))))))


(JR.classPackage "GeographicMapDirectionUtil" "org.allbinary.media.graphics.geography.map")

