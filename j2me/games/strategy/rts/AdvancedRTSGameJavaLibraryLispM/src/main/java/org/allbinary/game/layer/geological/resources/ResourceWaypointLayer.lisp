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
;;;; package org.allbinary.game.layer.geological.resources

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass ResourceWaypointLayer (WaypointLayer)
  ())

    
(defun ResourceWaypointLayer.jnew_10 (_remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (declare (ignorable _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y))
  (let ((this (make-instance 'ResourceWaypointLayer)))
    (ResourceWaypointLayer.jinit_10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
    this))

(defun ResourceWaypointLayer.jinit_10 (this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (declare (ignorable this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y))
  (let ()
    (block jreturn
        (progn (JR.superInit "WaypointLayer" 10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y) nil)))
  this)

    
(unless (fboundp 'jm_createHudPaintable_0) (defgeneric jm_createHudPaintable_0 (this)))
(defmethod jm_createHudPaintable_0 ((this ResourceWaypointLayer))
  (declare (ignorable this))
  (let (_rtsLayerHudPaintable)
  (declare (ignorable _rtsLayerHudPaintable))
    (block jreturn
        (setf _rtsLayerHudPaintable (GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0))
        (jm_setBasicColorP_1 _rtsLayerHudPaintable (jm_getForegroundBasicColor_0 (slot-value this 'f_allBinaryGameLayerManagerP)))
        (jm_setRtsLayer_1 _rtsLayerHudPaintable this)
        (return-from jreturn _rtsLayerHudPaintable))))

    
(unless (fboundp 'jm_getHudPaintable_0) (defgeneric jm_getHudPaintable_0 (this)))
(defmethod jm_getHudPaintable_0 ((this ResourceWaypointLayer))
  (declare (ignorable this))
  (let (_rtsLayerHudPaintable)
  (declare (ignorable _rtsLayerHudPaintable))
    (block jreturn
        (setf _rtsLayerHudPaintable (GeologicalResourceInfoHudPaintableSingleton.jm_getInstance_0))
        (return-from jreturn _rtsLayerHudPaintable))))
(JR.inheritStatics "ResourceWaypointLayer" "WaypointLayer")


(JR.classPackage "ResourceWaypointLayer" "org.allbinary.game.layer.geological.resources")

