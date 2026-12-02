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

(defclass GeographicMapCellPositionTracking (JObject)
  ((f_currentGeographicMapCellPosition :initform nil)
   (f_previousGeographicMapCellPosition :initform nil)
   (f_newGeographicMapCellPosition :initform nil)
   (f_currentCellType :initform nil)))

    
(defun GeographicMapCellPositionTracking.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionTracking)))
    (GeographicMapCellPositionTracking.jinit_0 this)
    this))

(defun GeographicMapCellPositionTracking.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_currentGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_newGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_currentCellType) (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_getCurrentOverCellType_1) (defgeneric jm_getCurrentOverCellType_1 (this p1)))
(defmethod jm_getCurrentOverCellType_1 ((this GeographicMapCellPositionTracking) _geographicMap)
  (declare (ignorable this _geographicMap))
  (let (_geographicMapCellPosition)
  (declare (ignorable _geographicMapCellPosition))
    (block jreturn
        (setf _geographicMapCellPosition (slot-value this 'f_currentGeographicMapCellPosition))
        (if (not (eq _geographicMapCellPosition (slot-value this 'f_previousGeographicMapCellPosition)))
            (progn
            (setf (slot-value this 'f_currentCellType) (jm_getCellTypeAt_1 _geographicMap _geographicMapCellPosition))))
        (return-from jreturn (slot-value this 'f_currentCellType)))))

    
(unless (fboundp 'jm_updateStart_2) (defgeneric jm_updateStart_2 (this p1 p2)))
(defmethod jm_updateStart_2 ((this GeographicMapCellPositionTracking) _gameCanvasInterface _layer)
  (declare (ignorable this _gameCanvasInterface _layer))
  (let (_geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (if (not (eq _gameCanvasInterface (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf _geographicMapCompositeInterface (jm_getLayerManager_0 _gameCanvasInterface))
            (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
            (setf (slot-value this 'f_newGeographicMapCellPosition) (jm_getCellPositionAtXY_2 _geographicMapInterface (JR.i32 (+ (jm_getXP_0 _layer) (jm_getHalfWidth_0 _layer))) (JR.i32 (+ (jm_getYP_0 _layer) (jm_getHalfHeight_0 _layer)))))
            (if (not (eq (slot-value this 'f_newGeographicMapCellPosition) (slot-value this 'f_currentGeographicMapCellPosition)))
                (progn
                (setf (slot-value this 'f_currentGeographicMapCellPosition) (slot-value this 'f_newGeographicMapCellPosition))
                (return-from jreturn t)))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_updateEnd_0) (defgeneric jm_updateEnd_0 (this)))
(defmethod jm_updateEnd_0 ((this GeographicMapCellPositionTracking))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (not (eq (slot-value this 'f_currentGeographicMapCellPosition) (slot-value this 'f_previousGeographicMapCellPosition)))
            (progn
            (setf (slot-value this 'f_previousGeographicMapCellPosition) (slot-value this 'f_currentGeographicMapCellPosition))
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getPreviousGeographicMapCellPosition_0) (defgeneric jm_getPreviousGeographicMapCellPosition_0 (this)))
(defmethod jm_getPreviousGeographicMapCellPosition_0 ((this GeographicMapCellPositionTracking))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_previousGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(defmethod jm_getCurrentGeographicMapCellPosition_0 ((this GeographicMapCellPositionTracking))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_currentGeographicMapCellPosition)))))


(JR.classPackage "GeographicMapCellPositionTracking" "org.allbinary.media.graphics.geography.map")

