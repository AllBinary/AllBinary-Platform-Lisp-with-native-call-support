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
;;;; package org.allbinary.game.layer.pickup

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RaceTrackPickupLayer (PickupLayer)
  ((f_viewPositionEventHandler :initform nil)))

(defvar RaceTrackPickupLayer.jcell_NAME :jnone)
(defun RaceTrackPickupLayer.jstatic_NAME ()
  (when (eq RaceTrackPickupLayer.jcell_NAME :jnone) (setf RaceTrackPickupLayer.jcell_NAME "RaceTrackPickupLayer"))
  RaceTrackPickupLayer.jcell_NAME)
(defun (setf RaceTrackPickupLayer.jstatic_NAME) (value) (setf RaceTrackPickupLayer.jcell_NAME value))

    
(defun RaceTrackPickupLayer.jnew_0 ()
  (let ((this (make-instance 'RaceTrackPickupLayer)))
    (RaceTrackPickupLayer.jinit_0 this)
    this))

(defun RaceTrackPickupLayer.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn
        (progn (JR.superInit "PickupLayer" 7 this (RaceTrackPickupLayer.jstatic_NAME) (RemoteInfo.jstatic_REMOTE_INFO) 0 (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) 0 0) (TileLayerPositionIntoViewPosition.jnew_0))
    (setf (slot-value this 'f_viewPositionEventHandler) (ViewPositionEventHandler.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_setTiledLayer_1) (defgeneric jm_setTiledLayer_1 (this p1)))
(defmethod jm_setTiledLayer_1 ((this RaceTrackPickupLayer) _tiledLayer)
  (declare (ignorable this _tiledLayer))
  (let (_viewPosition)
  (declare (ignorable _viewPosition))
    (block jreturn
        (setf _viewPosition (jm_getViewPosition_0 this))
        (jm_setTiledLayer_1 _viewPosition _tiledLayer)
        (jm_addListener_1 (slot-value this 'f_viewPositionEventHandler) this))))

    
(unless (fboundp 'jm_setDestroyed_1) (defgeneric jm_setDestroyed_1 (this p1)))
(defmethod jm_setDestroyed_1 ((this RaceTrackPickupLayer) _destroyed)
  (declare (ignorable this _destroyed))
  (let ()
    (block jreturn
        (call-next-method this _destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeListener_1 (slot-value this 'f_viewPositionEventHandler) this))))))
(JR.inheritStatics "RaceTrackPickupLayer" "PickupLayer")


(JR.classPackage "RaceTrackPickupLayer" "org.allbinary.game.layer.pickup")

