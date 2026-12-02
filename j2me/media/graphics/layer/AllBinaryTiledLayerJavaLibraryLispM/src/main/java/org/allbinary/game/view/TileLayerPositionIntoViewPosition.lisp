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

(defclass TileLayerPositionIntoViewPosition (ViewPosition)
  ((f_tiledLayer :initform nil)))

    
(defun TileLayerPositionIntoViewPosition.jnew_0 ()
  (let ((this (make-instance 'TileLayerPositionIntoViewPosition)))
    (TileLayerPositionIntoViewPosition.jinit_0 this)
    this))

(defun TileLayerPositionIntoViewPosition.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "ViewPosition" 3 this 0 0 0)
    (setf (slot-value this 'f_tiledLayer) (NullLayer.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_getX_0) (defgeneric jm_getX_0 (this)))
(defmethod jm_getX_0 ((this TileLayerPositionIntoViewPosition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (call-next-method this) (jm_getXP_0 (slot-value this 'f_tiledLayer))))))))

    
(unless (fboundp 'jm_getY_0) (defgeneric jm_getY_0 (this)))
(defmethod jm_getY_0 ((this TileLayerPositionIntoViewPosition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (call-next-method this) (jm_getYP_0 (slot-value this 'f_tiledLayer))))))))

    
(unless (fboundp 'jm_getZ_0) (defgeneric jm_getZ_0 (this)))
(defmethod jm_getZ_0 ((this TileLayerPositionIntoViewPosition))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (call-next-method this) (jm_getZP_0 (slot-value this 'f_tiledLayer))))))))

    
(unless (fboundp 'jm_setTiledLayer_1) (defgeneric jm_setTiledLayer_1 (this p1)))
(defmethod jm_setTiledLayer_1 ((this TileLayerPositionIntoViewPosition) _tiledLayer)
  (declare (ignorable this _tiledLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_tiledLayer) _tiledLayer))))
(JR.inheritStatics "TileLayerPositionIntoViewPosition" "ViewPosition")


(JR.classPackage "TileLayerPositionIntoViewPosition" "org.allbinary.game.view")

