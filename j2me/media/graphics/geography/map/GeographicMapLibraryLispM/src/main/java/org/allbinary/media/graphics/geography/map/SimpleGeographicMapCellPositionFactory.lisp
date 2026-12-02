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

(defclass SimpleGeographicMapCellPositionFactory (JObject)
  ())

(defvar SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION :jnone)
(defun SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION ()
  (when (eq SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION :jnone) (setf SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION (GeographicMapCellPosition.jnew_6 (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)))))
  SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION)
(defun (setf SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION) (value) (setf SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION value))

(defun SimpleGeographicMapCellPositionFactory.jnew_0 ()
  (let ((this (make-instance 'SimpleGeographicMapCellPositionFactory)))
    (SimpleGeographicMapCellPositionFactory.jinit_0 this)
    this))

(defun SimpleGeographicMapCellPositionFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_7) (defgeneric jm_getInstance_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_getInstance_7 ((this SimpleGeographicMapCellPositionFactory) _geographicMapInterface _i_column _i_row _columns _rows _width _height)
  (declare (ignorable this _geographicMapInterface _i_column _i_row _columns _rows _width _height))
  (let ()
    (block jreturn
        (return-from jreturn (GeographicMapCellPosition.jnew_6 _i_column _i_row _columns _rows _width _height)))))
(JR.inheritStatics "SimpleGeographicMapCellPositionFactory" "GeographicMapCellPositionFactoryInterface")


(JR.classPackage "SimpleGeographicMapCellPositionFactory" "org.allbinary.media.graphics.geography.map")

