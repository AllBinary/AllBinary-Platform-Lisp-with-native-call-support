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
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass TiledLayerUtil (JObject)
  ())

(defvar TiledLayerUtil.jcell_instance :jnone)
(defun TiledLayerUtil.jstatic_instance ()
  (when (eq TiledLayerUtil.jcell_instance :jnone) (setf TiledLayerUtil.jcell_instance (TiledLayerUtil.jnew_0)))
  TiledLayerUtil.jcell_instance)
(defun (setf TiledLayerUtil.jstatic_instance) (value) (setf TiledLayerUtil.jcell_instance value))

(defun TiledLayerUtil.jnew_0 ()
  (let ((this (make-instance 'TiledLayerUtil)))
    (TiledLayerUtil.jinit_0 this)
    this))

(defun TiledLayerUtil.jinit_0 (this)
  this)

    
(defun TiledLayerUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (TiledLayerUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_keepOnBorderdMapX_4) (defgeneric jm_keepOnBorderdMapX_4 (this p1 p2 p3 p4)))
(defmethod jm_keepOnBorderdMapX_4 ((this TiledLayerUtil) _terrainTiledLayer _x _width _mapBorderBufferWidth)
  (declare (ignorable this _terrainTiledLayer _x _width _mapBorderBufferWidth))
  (let (_newX _maxRight)
  (declare (ignorable _newX _maxRight))
    (block jreturn
        (setf _newX _x)
        (setf _maxRight (JR.i32 (- (JR.i32 (- (jm_getWidth_0 _terrainTiledLayer) _width)) _mapBorderBufferWidth)))
        (if (> (JR.i32 (+ _x _width)) _maxRight)
            (progn
            (setf _newX _maxRight)))
        (if (< _x _mapBorderBufferWidth)
            (progn
            (setf _newX _mapBorderBufferWidth)))
        (return-from jreturn _newX))))

    
(unless (fboundp 'jm_keepOnBorderdMapY_4) (defgeneric jm_keepOnBorderdMapY_4 (this p1 p2 p3 p4)))
(defmethod jm_keepOnBorderdMapY_4 ((this TiledLayerUtil) _terrainTiledLayer _y _height _mapBorderBufferHeight)
  (declare (ignorable this _terrainTiledLayer _y _height _mapBorderBufferHeight))
  (let (_newY _maxBottom)
  (declare (ignorable _newY _maxBottom))
    (block jreturn
        (setf _newY _y)
        (setf _maxBottom (JR.i32 (- (JR.i32 (- (jm_getHeight_0 _terrainTiledLayer) _height)) _mapBorderBufferHeight)))
        (if (> (JR.i32 (+ _y _height)) _maxBottom)
            (progn
            (setf _newY _maxBottom)))
        (if (< _y _mapBorderBufferHeight)
            (progn
            (setf _newY _mapBorderBufferHeight)))
        (return-from jreturn _newY))))

    
(unless (fboundp 'jm_keepOnMapX_3) (defgeneric jm_keepOnMapX_3 (this p1 p2 p3)))
(defmethod jm_keepOnMapX_3 ((this TiledLayerUtil) _terrainTiledLayer _x _width)
  (declare (ignorable this _terrainTiledLayer _x _width))
  (let (_newX _maxRight)
  (declare (ignorable _newX _maxRight))
    (block jreturn
        (setf _newX _x)
        (setf _maxRight (JR.i32 (- (jm_getWidth_0 _terrainTiledLayer) _width)))
        (if (>= _x _maxRight)
            (progn
            (setf _newX _maxRight)))
        (if (< _x 0)
            (progn
            (setf _newX 0)))
        (return-from jreturn _newX))))

    
(unless (fboundp 'jm_keepOnMapY_3) (defgeneric jm_keepOnMapY_3 (this p1 p2 p3)))
(defmethod jm_keepOnMapY_3 ((this TiledLayerUtil) _terrainTiledLayer _y _height)
  (declare (ignorable this _terrainTiledLayer _y _height))
  (let (_newY _maxBottom)
  (declare (ignorable _newY _maxBottom))
    (block jreturn
        (setf _newY _y)
        (setf _maxBottom (JR.i32 (- (jm_getHeight_0 _terrainTiledLayer) _height)))
        (if (>= _y _maxBottom)
            (progn
            (setf _newY _maxBottom)))
        (if (< _y 0)
            (progn
            (setf _newY 0)))
        (return-from jreturn _newY))))


(JR.classPackage "TiledLayerUtil" "org.allbinary.game.layer")

