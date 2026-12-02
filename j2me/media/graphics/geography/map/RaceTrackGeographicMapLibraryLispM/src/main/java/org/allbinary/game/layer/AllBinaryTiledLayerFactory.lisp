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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AllBinaryTiledLayerFactory (JObject)
  ())

(defun AllBinaryTiledLayerFactory.jnew_0 ()
  (let ((this (make-instance 'AllBinaryTiledLayerFactory)))
    (AllBinaryTiledLayerFactory.jinit_0 this)
    this))

(defun AllBinaryTiledLayerFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_2) (defgeneric jm_getInstance_2 (this p1 p2)))
(defmethod jm_getInstance_2 ((this AllBinaryTiledLayerFactory) _raceTrackInfo _raceTrackData)
  (declare (ignorable this _raceTrackInfo _raceTrackData))
  (let (_allbinaryTiledLayer _tiledLayer)
  (declare (ignorable _allbinaryTiledLayer _tiledLayer))
    (block jreturn
        (setf _allbinaryTiledLayer nil)
        (setf _tiledLayer (jm_getInstance_1 (TiledLayerFactory.jnew_0) _raceTrackData))
        (setf _allbinaryTiledLayer (AllBinaryJ2METiledLayer.jnew_4 (jm_getId_0 _raceTrackData) _tiledLayer (jm_getMapArray_0 _raceTrackData) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))))
        (jm_setCells_1 _allbinaryTiledLayer (jm_getMapArray_0 _raceTrackData))
        (return-from jreturn _allbinaryTiledLayer))))

    
(unless (fboundp 'jm_getMiniInstance_1) (defgeneric jm_getMiniInstance_1 (this p1)))
(defmethod jm_getMiniInstance_1 ((this AllBinaryTiledLayerFactory) _raceTrackData)
  (declare (ignorable this _raceTrackData))
  (let (_smallIntegerSingletonFactory _tiledLayer _allbinaryTiledLayer)
  (declare (ignorable _smallIntegerSingletonFactory _tiledLayer _allbinaryTiledLayer))
    (block jreturn
        (setf _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf _tiledLayer (jm_getMiniInstance_1 (TiledLayerFactory.jnew_0) _raceTrackData))
        (setf _allbinaryTiledLayer (AllBinaryJ2METiledLayer.jnew_4 (jm_getAt_1 _smallIntegerSingletonFactory (JR.i32 (+ (JR.i32 (+ (jm_intValue_0 (jm_getId_0 _raceTrackData)) 100)) 1))) _tiledLayer (jm_getMapArray_0 _raceTrackData) (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))))
        (jm_setCells_1 _allbinaryTiledLayer (jm_getMapArray_0 _raceTrackData))
        (return-from jreturn _allbinaryTiledLayer))))
(JR.inheritStatics "AllBinaryTiledLayerFactory" "AllBinaryTiledLayerFactoryInterface")


(JR.classPackage "AllBinaryTiledLayerFactory" "org.allbinary.game.layer")

