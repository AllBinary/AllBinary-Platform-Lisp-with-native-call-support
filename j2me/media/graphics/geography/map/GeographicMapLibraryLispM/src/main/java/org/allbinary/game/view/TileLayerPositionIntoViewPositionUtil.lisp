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
;;;; package org.allbinary.game.view

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TileLayerPositionIntoViewPositionUtil (JObject)
  ())

(defun TileLayerPositionIntoViewPositionUtil.jnew_0 ()
  (let ((this (make-instance 'TileLayerPositionIntoViewPositionUtil)))
    (TileLayerPositionIntoViewPositionUtil.jinit_0 this)
    this))

(defun TileLayerPositionIntoViewPositionUtil.jinit_0 (this)
  this)

    
(defun TileLayerPositionIntoViewPositionUtil.jm_init_2 (_gameCanvasInterface _viewPosition)
  (declare (ignorable _gameCanvasInterface _viewPosition))
  (let (_geographicMapCompositeInterface _geographicMapInterface _tiledLayer)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface _tiledLayer))
    (block jreturn
        (setf _geographicMapCompositeInterface (jm_getLayerManager_0 _gameCanvasInterface))
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (jm_setTiledLayer_1 _viewPosition _tiledLayer))))


(JR.classPackage "TileLayerPositionIntoViewPositionUtil" "org.allbinary.game.view")

