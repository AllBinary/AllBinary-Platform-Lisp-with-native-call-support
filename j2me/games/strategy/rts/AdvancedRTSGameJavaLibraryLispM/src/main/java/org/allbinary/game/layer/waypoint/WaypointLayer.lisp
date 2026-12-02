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
;;;; package org.allbinary.game.layer.waypoint

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WaypointLayer (AdvancedRTSGameLayer)
  ())

    
(defun WaypointLayer.jnew_10 (_remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (declare (ignorable _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y))
  (let ((this (make-instance 'WaypointLayer)))
    (WaypointLayer.jinit_10 this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
    this))

(defun WaypointLayer.jinit_10 (this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y)
  (declare (ignorable this _remoteInfo _parentLayer _groupInterface _rootName _name _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y))
  (let ()
    (block jreturn
        (progn (JR.superInit "AdvancedRTSGameLayer" 18 this _remoteInfo _parentLayer (AdvancedRTSProperties.jm_createProperties_0) _groupInterface _rootName _name (Health.jnew_1 1000) (NullRTSFormInputFactory.jm_getInstance_0) _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _animationInterfaceFactoryInterface _proceduralAnimationInterfaceFactoryInterface _rectangle _x _y (TileLayerPositionIntoViewPosition.jnew_0)) nil)
        (jm_setCollidableInferface_1 this (CollidableWaypointBehavior.jnew_1 t))
        (jm_setWaypoint_1 (jm_getWaypointBehavior_0 this) (Waypoint.jnew_2 this (AttackSound.jm_getInstance_0)))
        (jm_setAnimationInterface_1 this (slot-value this 'f_indexedButShouldBeRotationAnimationInterface))))
  this)

    
(unless (fboundp 'jm_construct_1) (defgeneric jm_construct_1 (this p1)))
(defmethod jm_construct_1 ((this WaypointLayer) _rtsPlayerLayerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_percentCompleteP) 100)
        (jm_initVisibility_1 this _rtsPlayerLayerInterface))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this WaypointLayer) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn
        (if (jm_isVisible_0 this)
            (progn
            (call-next-method this _graphics))))))

    
(unless (fboundp 'jm_processTick_1) (defgeneric jm_processTick_1 (this p1)))
(defmethod jm_processTick_1 ((this WaypointLayer) _allBinaryLayerManager)
  (declare (ignorable this _allBinaryLayerManager))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_nextFrame_0 (slot-value this 'f_indexedButShouldBeRotationAnimationInterface)))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this "processTick" _e)))))))

    
(unless (fboundp 'jm_damage_2) (defgeneric jm_damage_2 (this p1 p2)))
(defmethod jm_damage_2 ((this WaypointLayer) _damage _damageType)
  (declare (ignorable this _damage _damageType))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getDamage_1) (defgeneric jm_getDamage_1 (this p1)))
(defmethod jm_getDamage_1 ((this WaypointLayer) _damageType)
  (declare (ignorable this _damageType))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_setDestroyed_1) (defgeneric jm_setDestroyed_1 (this p1)))
(defmethod jm_setDestroyed_1 ((this WaypointLayer) _destroyed)
  (declare (ignorable this _destroyed))
  (let ()
    (block jreturn
        (call-next-method this _destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeLayer_1 (WaypointCellPositionHistory.jm_getInstance_0) this))))))

    
(unless (fboundp 'jm_getType_0) (defgeneric jm_getType_0 (this)))
(defmethod jm_getType_0 ((this WaypointLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (WaypointLayer.jm_getStaticType_0)))))

    
(defun WaypointLayer.jm_getStaticType_0 ()
  (let ()
    (block jreturn
        (return-from jreturn 4))))

    
(unless (fboundp 'jm_isSelfUpgradeable_0) (defgeneric jm_isSelfUpgradeable_0 (this)))
(defmethod jm_isSelfUpgradeable_0 ((this WaypointLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn nil))))
(JR.inheritStatics "WaypointLayer" "AdvancedRTSGameLayer")


(JR.classPackage "WaypointLayer" "org.allbinary.game.layer.waypoint")

