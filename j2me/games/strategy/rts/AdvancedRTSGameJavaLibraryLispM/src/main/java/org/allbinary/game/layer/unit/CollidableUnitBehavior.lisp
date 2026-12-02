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
;;;; package org.allbinary.game.layer.unit

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass CollidableUnitBehavior (CollidableRTSBehavior)
  ((f_layerPartialCellPositionsUtil :initform nil)
   (f_simpleSteeringVisitor :initform nil)))

(defclass CollidableUnitBehavior_SimpleSteeringVisitor (SteeringVisitor)
  ())

(defun CollidableUnitBehavior_SimpleSteeringVisitor.jnew_0 ()
  (let ((this (make-instance 'CollidableUnitBehavior_SimpleSteeringVisitor)))
    (CollidableUnitBehavior_SimpleSteeringVisitor.jinit_0 this)
    this))

(defun CollidableUnitBehavior_SimpleSteeringVisitor.jinit_0 (this)
  (JR.superInit "SteeringVisitor" 0 this)
  this)

        
(unless (fboundp 'jm_visit_1) (defgeneric jm_visit_1 (this p1)))
(defmethod jm_visit_1 ((this CollidableUnitBehavior_SimpleSteeringVisitor) _anyType)
  (declare (ignorable this _anyType))
  (let (_logUtil _ownerLayer _allbinaryLayer _clear _commonStrings)
  (declare (ignorable _logUtil _ownerLayer _allbinaryLayer _clear _commonStrings))
    (block jreturn
            (setf _logUtil (LogUtil.jm_getInstance_0))
            (handler-case (progn
                (setf _ownerLayer _anyType)
                (if (> (jm_size_0 (jm_getList_0 this)) 0)
                    (progn
                    (setf _allbinaryLayer (jm_get_1 (jm_getList_0 this) 0))
                    (setf _clear (jm_steer_2 this _ownerLayer _allbinaryLayer))
                    (if _clear
                        (progn
                        (jm_clear_0 (jm_getList_0 this))
                        (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))
                    (return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE))))
                (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (setf _commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 _logUtil (slot-value _commonStrings 'f_EXCEPTION) this "visit" _e)
                (return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))))))
(JR.inheritStatics "CollidableUnitBehavior_SimpleSteeringVisitor" "SteeringVisitor")


    
(defun CollidableUnitBehavior.jnew_1 (_collidable)
  (declare (ignorable _collidable))
  (let ((this (make-instance 'CollidableUnitBehavior)))
    (CollidableUnitBehavior.jinit_1 this _collidable)
    this))

(defun CollidableUnitBehavior.jinit_1 (this _collidable)
  (declare (ignorable this _collidable))
  (let ()
    (block jreturn
        (progn (JR.superInit "CollidableRTSBehavior" 1 this _collidable)
    (setf (slot-value this 'f_layerPartialCellPositionsUtil) (LayerPartialCellPositionsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_simpleSteeringVisitor) (CollidableUnitBehavior_SimpleSteeringVisitor.jnew_0)) nil)))
  this)

    
(unless (fboundp 'jm_collideNone_2) (defgeneric jm_collideNone_2 (this p1 p2)))
(defmethod jm_collideNone_2 ((this CollidableUnitBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (let (_rtsLayer)
  (declare (ignorable _rtsLayer))
    (block jreturn
        (jm_chase_2 this _ownerLayer _collidableInterfaceCompositeInterface)
        (setf _rtsLayer _collidableInterfaceCompositeInterface)
        (if (= (jm_getType_0 _rtsLayer) (UnitLayer.jm_getStaticType_0))
            (progn
            (jm_collideUnit_2 this _ownerLayer _rtsLayer))))))

    
(unless (fboundp 'jm_steer_2) (defgeneric jm_steer_2 (this p1 p2)))
(defmethod jm_steer_2 ((this CollidableUnitBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (let (_ownerUnitLayer _unitLayer _angleInfo2 _angleInfo _angle)
  (declare (ignorable _ownerUnitLayer _unitLayer _angleInfo2 _angleInfo _angle))
    (block jreturn
        (setf _ownerUnitLayer _ownerLayer)
        (setf _unitLayer _collidableInterfaceCompositeInterface)
        (setf _angleInfo2 (jm_getAngleInfoP_0 (jm_getRotationAnimationInterface_0 _unitLayer)))
        (setf _angleInfo (jm_getAngleInfoP_0 (jm_getRotationAnimationInterface_0 _ownerUnitLayer)))
        (setf _angle (JR.i32 (- (jm_getAngle_0 _angleInfo) (jm_getAngle_0 _angleInfo2))))
        (if (or (< _angle 90) (> _angle 270))
            (progn
            (return-from jreturn t))
            (if (or (>= _angle 90) (<= _angle 270))
            (progn
            (jm_add_1 (jm_getGameKeyEventList_0 _ownerUnitLayer) (jm_getInstanceForKey_2 (GameKeyEventFactory.jm_getInstance_0) _ownerUnitLayer (Canvas.jstatic_RIGHT)))
            (return-from jreturn nil))))
        (JR.throw (JR.newException "Exception" "Error")))))

    
(unless (fboundp 'jm_chase_2) (defgeneric jm_chase_2 (this p1 p2)))
(defmethod jm_chase_2 ((this CollidableUnitBehavior) _ownerLayer _collidableInterfaceCompositeInterface)
  (declare (ignorable this _ownerLayer _collidableInterfaceCompositeInterface))
  (let (_rtsLayer _ownerUnitLayer _list)
  (declare (ignorable _rtsLayer _ownerUnitLayer _list))
    (block jreturn
        (setf _rtsLayer _collidableInterfaceCompositeInterface)
        (if (= (jm_getType_0 _rtsLayer) (UnitLayer.jm_getStaticType_0))
            (progn
            (if (not (jm_contains_1 (jm_getList_0 (slot-value this 'f_simpleSteeringVisitor)) _collidableInterfaceCompositeInterface))
                (progn
                (jm_add_1 (jm_getList_0 (slot-value this 'f_simpleSteeringVisitor)) _collidableInterfaceCompositeInterface)))
            (setf _ownerUnitLayer _ownerLayer)
            (setf _list (jm_getSteeringVisitorList_0 (jm_getUnitWaypointBehavior_0 _ownerUnitLayer)))
            (if (not (jm_contains_1 _list (slot-value this 'f_simpleSteeringVisitor)))
                (progn
                (jm_add_1 _list (slot-value this 'f_simpleSteeringVisitor)))))))))

    
(unless (fboundp 'jm_collideUnit_2) (defgeneric jm_collideUnit_2 (this p1 p2)))
(defmethod jm_collideUnit_2 ((this CollidableUnitBehavior) _ownerLayer _unitLayer)
  (declare (ignorable this _ownerLayer _unitLayer))
  (let (_ownerUnitLayer _partialPositionList _geographicMapCompositeInterface _geographicMapInterface _basicGeographicMap _dropCellPositionHistory _tiledLayerUtil _tiledLayer _diff _x _y)
  (declare (ignorable _ownerUnitLayer _partialPositionList _geographicMapCompositeInterface _geographicMapInterface _basicGeographicMap _dropCellPositionHistory _tiledLayerUtil _tiledLayer _diff _x _y))
    (block jreturn
        (setf _ownerUnitLayer _ownerLayer)
        (setf _partialPositionList (UnitLayer.jm_getPartialpositionlist_0))
        (setf _geographicMapCompositeInterface (slot-value _ownerUnitLayer 'f_allBinaryGameLayerManagerP))
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf _basicGeographicMap _geographicMapInterface)
        (setf _dropCellPositionHistory (DropCellPositionHistory.jm_getInstance_0))
        (setf _tiledLayerUtil (TiledLayerUtil.jm_getInstance_0))
        (setf _tiledLayer (jm_getAllBinaryTiledLayer_0 _basicGeographicMap))
        (if (and (< (jm_getXP_0 _ownerLayer) (jm_getXP_0 _unitLayer)) (> (jm_getX2_0 _ownerLayer) (jm_getXP_0 _unitLayer)))
            (progn
            (setf _diff (JR.i32 (+ (jm_getWidth_0 _ownerLayer) 1)))
            (jm_getAllDXY_5 (slot-value this 'f_layerPartialCellPositionsUtil) _basicGeographicMap _ownerLayer (JR.i32 (- _diff)) 0 _partialPositionList)
            (if (not (jm_anyCellPositionWithDrop_1 _dropCellPositionHistory _partialPositionList))
                (progn
                (setf _x (JR.i32 (- (jm_getXP_0 _unitLayer) _diff)))
                (setf _y (jm_getYP_0 _ownerLayer))
                (setf _x (jm_keepOnMapX_3 _tiledLayerUtil _tiledLayer _x (jm_getWidth_0 _ownerLayer)))
                (setf _y (jm_keepOnMapY_3 _tiledLayerUtil _tiledLayer _y (jm_getHeight_0 _ownerLayer)))
                (jm_setPosition_3 _ownerLayer _x _y (jm_getZP_0 _ownerLayer))))
            (jm_getAllDXY_5 (slot-value this 'f_layerPartialCellPositionsUtil) _basicGeographicMap _unitLayer _diff 0 _partialPositionList)
            (if (not (jm_anyCellPositionWithDrop_1 _dropCellPositionHistory _partialPositionList))
                (progn
                (setf _x (JR.i32 (+ (jm_getXP_0 _unitLayer) _diff)))
                (setf _y (jm_getYP_0 _unitLayer))
                (setf _x (jm_keepOnMapX_3 _tiledLayerUtil _tiledLayer _x (jm_getWidth_0 _unitLayer)))
                (setf _y (jm_keepOnMapY_3 _tiledLayerUtil _tiledLayer _y (jm_getHeight_0 _unitLayer)))
                (jm_setPosition_3 _unitLayer _x _y (jm_getZP_0 _unitLayer))))))
        (if (and (< (jm_getYP_0 _ownerLayer) (jm_getYP_0 _unitLayer)) (> (jm_getY2_0 _ownerLayer) (jm_getYP_0 _unitLayer)))
            (progn
            (setf _diff (JR.i32 (+ (jm_getHeight_0 _ownerLayer) 1)))
            (jm_getAllDXY_5 (slot-value this 'f_layerPartialCellPositionsUtil) _basicGeographicMap _ownerLayer 0 (JR.i32 (- _diff)) _partialPositionList)
            (if (not (jm_anyCellPositionWithDrop_1 _dropCellPositionHistory _partialPositionList))
                (progn
                (setf _x (jm_getXP_0 _ownerLayer))
                (setf _y (JR.i32 (- (jm_getYP_0 _unitLayer) _diff)))
                (setf _x (jm_keepOnMapX_3 _tiledLayerUtil _tiledLayer _x (jm_getWidth_0 _ownerLayer)))
                (setf _y (jm_keepOnMapY_3 _tiledLayerUtil _tiledLayer _y (jm_getHeight_0 _ownerLayer)))
                (jm_setPosition_3 _ownerLayer _x _y (jm_getZP_0 _ownerLayer))))
            (jm_getAllDXY_5 (slot-value this 'f_layerPartialCellPositionsUtil) _basicGeographicMap _unitLayer 0 _diff _partialPositionList)
            (if (not (jm_anyCellPositionWithDrop_1 _dropCellPositionHistory _partialPositionList))
                (progn
                (setf _x (jm_getXP_0 _unitLayer))
                (setf _y (JR.i32 (+ (jm_getYP_0 _unitLayer) _diff)))
                (setf _x (jm_keepOnMapX_3 _tiledLayerUtil _tiledLayer _x (jm_getWidth_0 _unitLayer)))
                (setf _y (jm_keepOnMapY_3 _tiledLayerUtil _tiledLayer _y (jm_getHeight_0 _unitLayer)))
                (jm_setPosition_3 _unitLayer _x _y (jm_getZP_0 _unitLayer)))))))))
(JR.inheritStatics "CollidableUnitBehavior" "CollidableRTSBehavior")


(JR.classPackage "CollidableUnitBehavior" "org.allbinary.game.layer.unit")

