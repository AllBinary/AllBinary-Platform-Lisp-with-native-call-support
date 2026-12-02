;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.behavior.topview

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PlayerTopViewCharacterBehavior (TopViewCharacterBehavior)
  ((f_logUtil :initform nil)))

(defun PlayerTopViewCharacterBehavior.jnew_0 ()
  (let ((this (make-instance 'PlayerTopViewCharacterBehavior)))
    (PlayerTopViewCharacterBehavior.jinit_0 this)
    this))

(defun PlayerTopViewCharacterBehavior.jinit_0 (this)
  (JR.superInit "TopViewCharacterBehavior" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_terrainEvent_6) (defgeneric jm_terrainEvent_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_terrainEvent_6 ((this PlayerTopViewCharacterBehavior) _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellPosition)
  (declare (ignorable this _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellPosition))
  (let ()
    (block jreturn
        (jm_fireEvent_1 (TrackingEventHandler.jm_getInstance_0) (jm_getNextInstance_1 (TrackingEventCircularStaticPool.jm_getInstance_0) _layer)))))

    
(unless (fboundp 'jm_terrainMove_4) (defgeneric jm_terrainMove_4 (this p1 p2 p3 p4)))
(defmethod jm_terrainMove_4 ((this PlayerTopViewCharacterBehavior) _layer _geographicMapInterfaceArray _x _y)
  (declare (ignorable this _layer _geographicMapInterfaceArray _x _y))
  (let (_basicGeographicMapUtil)
  (declare (ignorable _basicGeographicMapUtil))
    (block jreturn
        (setf _basicGeographicMapUtil (BasicGeographicMapUtil.jm_getInstance_0))
        (jm_setPosition_3 _basicGeographicMapUtil _geographicMapInterfaceArray _x _y))))

    
(unless (fboundp 'jm_moveIfOnScreen_3) (defgeneric jm_moveIfOnScreen_3 (this p1 p2 p3)))
(defmethod jm_moveIfOnScreen_3 ((this PlayerTopViewCharacterBehavior) _layer _ax _ay)
  (declare (ignorable this _layer _ax _ay))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_isTiledLayerMoveable_3) (defgeneric jm_isTiledLayerMoveable_3 (this p1 p2 p3)))
(defmethod jm_isTiledLayerMoveable_3 ((this PlayerTopViewCharacterBehavior) _terrainTiledLayer _x _y)
  (declare (ignorable this _terrainTiledLayer _x _y))
  (let ()
    (block jreturn
        (return-from jreturn (and (or (< (JR.i32 (+ (jm_getXP_0 _terrainTiledLayer) (jm_getLastWidth_0 (DisplayInfoSingleton.jm_getInstance_0)))) (jm_getWidth_0 _terrainTiledLayer)) (< _x 0)) (or (> (jm_getXP_0 _terrainTiledLayer) 0) (> _x 0)))))))
(JR.inheritStatics "PlayerTopViewCharacterBehavior" "TopViewCharacterBehavior")


(JR.classPackage "PlayerTopViewCharacterBehavior" "org.allbinary.game.behavior.topview")

