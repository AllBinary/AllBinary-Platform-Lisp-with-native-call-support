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

(defclass TiledLayerFactory (JObject)
  ())

(defun TiledLayerFactory.jnew_0 ()
  (let ((this (make-instance 'TiledLayerFactory)))
    (TiledLayerFactory.jinit_0 this)
    this))

(defun TiledLayerFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this TiledLayerFactory) _raceTrackData)
  (declare (ignorable this _raceTrackData))
  (let (_mapArray)
  (declare (ignorable _mapArray))
    (block jreturn
        (setf _mapArray (jm_getMapArray_0 _raceTrackData))
        (return-from jreturn (TiledLayer.jnew_5 (length (aref _mapArray 0)) (length _mapArray) (jm_getTileSetImage_0 _raceTrackData) (jm_getCellWidth_0 _raceTrackData) (jm_getCellHeight_0 _raceTrackData))))))

    
(unless (fboundp 'jm_getMiniInstance_1) (defgeneric jm_getMiniInstance_1 (this p1)))
(defmethod jm_getMiniInstance_1 ((this TiledLayerFactory) _raceTrackData)
  (declare (ignorable this _raceTrackData))
  (let (_mapArray)
  (declare (ignorable _mapArray))
    (block jreturn
        (setf _mapArray (jm_getMapArray_0 _raceTrackData))
        (return-from jreturn (TiledLayer.jnew_5 (length (aref _mapArray 0)) (length _mapArray) (jm_getMiniTileSetImage_0 _raceTrackData) (jm_getMiniCellWidth_0 _raceTrackData) (jm_getMiniCellHeight_0 _raceTrackData))))))


(JR.classPackage "TiledLayerFactory" "org.allbinary.media.graphics.geography.map.racetrack")

