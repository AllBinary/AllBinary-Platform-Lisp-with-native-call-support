;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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

(defclass StaticTileLayerIntoPositionViewPosition (ViewPosition)
  ())

(defvar StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer :jnone)
(defun StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer ()
  (when (eq StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer :jnone) (setf StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer (NullLayer.jm_getInstance_0)))
  StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer)
(defun (setf StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer) (value) (setf StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer value))

(defvar StaticTileLayerIntoPositionViewPosition.jcell_layer :jnone)
(defun StaticTileLayerIntoPositionViewPosition.jstatic_layer ()
  (when (eq StaticTileLayerIntoPositionViewPosition.jcell_layer :jnone) (setf StaticTileLayerIntoPositionViewPosition.jcell_layer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER)))
  StaticTileLayerIntoPositionViewPosition.jcell_layer)
(defun (setf StaticTileLayerIntoPositionViewPosition.jstatic_layer) (value) (setf StaticTileLayerIntoPositionViewPosition.jcell_layer value))

    
(defun StaticTileLayerIntoPositionViewPosition.jnew_0 ()
  (let ((this (make-instance 'StaticTileLayerIntoPositionViewPosition)))
    (StaticTileLayerIntoPositionViewPosition.jinit_0 this)
    this))

(defun StaticTileLayerIntoPositionViewPosition.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "ViewPosition" 3 this 0 0 0) nil)))
  this)

    
(unless (fboundp 'jm_getX_0) (defgeneric jm_getX_0 (this)))
(defmethod jm_getX_0 ((this StaticTileLayerIntoPositionViewPosition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (call-next-method this) (jm_getXP_0 (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer))))))))

    
(unless (fboundp 'jm_getY_0) (defgeneric jm_getY_0 (this)))
(defmethod jm_getY_0 ((this StaticTileLayerIntoPositionViewPosition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (call-next-method this) (jm_getYP_0 (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer))))))))

    
(unless (fboundp 'jm_getZ_0) (defgeneric jm_getZ_0 (this)))
(defmethod jm_getZ_0 ((this StaticTileLayerIntoPositionViewPosition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (call-next-method this) (jm_getZP_0 (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer))))))))

    
(defun StaticTileLayerIntoPositionViewPosition.jm_setTiledLayer_1 (_tiledLayer)
  (declare (ignorable _tiledLayer))
  (let ()
    (block jreturn
        (setf (StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer) _tiledLayer))))
(JR.inheritStatics "StaticTileLayerIntoPositionViewPosition" "ViewPosition")


(JR.classPackage "StaticTileLayerIntoPositionViewPosition" "org.allbinary.game.view")

