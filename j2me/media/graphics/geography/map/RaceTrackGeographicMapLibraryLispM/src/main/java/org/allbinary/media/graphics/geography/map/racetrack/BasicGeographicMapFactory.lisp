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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BasicGeographicMapFactory (JObject)
  ())

(defun BasicGeographicMapFactory.jnew_0 ()
  (let ((this (make-instance 'BasicGeographicMapFactory)))
    (BasicGeographicMapFactory.jinit_0 this)
    this))

(defun BasicGeographicMapFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_5) (defgeneric jm_getInstance_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_getInstance_5 ((this BasicGeographicMapFactory) _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellTypeFactory)
  (declare (ignorable this _raceTrackInfo _raceTrackData _tiledLayerFactoryInterface _geographicMapCellPositionFactoryInterface _geographicMapCellTypeFactory))
  (let ()
    (block jreturn
        (return-from jreturn (BasicGeographicMap.jnew_9 (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) (JR.i32 (+ (JR.i32 (+ (jm_intValue_0 (jm_getId_0 _raceTrackInfo)) 100)) 1))) (jm_getName_0 _raceTrackInfo) (jm_getCellTypeIdToGeographicMapCellTypeArray_0 _raceTrackData) (jm_getMiniInstance_1 _tiledLayerFactoryInterface _raceTrackData) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_CLEAR_COLOR) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_CLEAR_COLOR) _geographicMapCellPositionFactoryInterface (GeographicMapCellPositionBaseFactory.jnew_0) _geographicMapCellTypeFactory)))))


(JR.classPackage "BasicGeographicMapFactory" "org.allbinary.media.graphics.geography.map.racetrack")

