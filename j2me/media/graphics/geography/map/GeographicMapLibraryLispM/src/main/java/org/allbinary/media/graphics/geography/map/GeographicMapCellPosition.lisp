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

(defclass GeographicMapCellPosition (CellPosition)
  ((f_point :initform nil)
   (f_midPoint :initform nil)))

    
(defun GeographicMapCellPosition.jnew_6 (_column _row _columns _rows _width _height)
  (declare (ignorable _column _row _columns _rows _width _height))
  (let ((this (make-instance 'GeographicMapCellPosition)))
    (GeographicMapCellPosition.jinit_6 this _column _row _columns _rows _width _height)
    this))

(defun GeographicMapCellPosition.jinit_6 (this _column _row _columns _rows _width _height)
  (declare (ignorable this _column _row _columns _rows _width _height))
  (let (_x _y _pointFactory)
  (declare (ignorable _x _y _pointFactory))
    (block jreturn
        (progn (JR.superInit "CellPosition" 4 this _column _row _columns _rows)
    
     nil)
        (setf _x (JR.i32 (* (jm_getColumn_0 this) _width)))
        (setf _y (JR.i32 (* (jm_getRow_0 this) _height)))
        (setf _pointFactory (PointFactory.jm_getInstance_0))
        (setf (slot-value this 'f_point) (jm_createXY_2 _pointFactory _x _y))
        (setf (slot-value this 'f_midPoint) (jm_createXY_2 _pointFactory (JR.i32 (+ _x (ash _width (- (logand 1 31))))) (JR.i32 (+ _y (ash _height (- (logand 1 31)))))))))
  this)

    
(unless (fboundp 'jm_getPoint_0) (defgeneric jm_getPoint_0 (this)))
(defmethod jm_getPoint_0 ((this GeographicMapCellPosition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_point)))))

    
(unless (fboundp 'jm_getMidPoint_0) (defgeneric jm_getMidPoint_0 (this)))
(defmethod jm_getMidPoint_0 ((this GeographicMapCellPosition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_midPoint)))))

    
(unless (fboundp 'jm_setMidPoint_1) (defgeneric jm_setMidPoint_1 (this p1)))
(defmethod jm_setMidPoint_1 ((this GeographicMapCellPosition) _midPoint)
  (declare (ignorable this _midPoint))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_midPoint) _midPoint))))
(JR.inheritStatics "GeographicMapCellPosition" "CellPosition")


(JR.classPackage "GeographicMapCellPosition" "org.allbinary.media.graphics.geography.map")

