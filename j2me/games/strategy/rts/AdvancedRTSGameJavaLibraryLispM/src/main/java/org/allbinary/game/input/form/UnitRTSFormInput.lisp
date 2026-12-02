;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass UnitRTSFormInput (RTSFormInput)
  ((f_noMoneyGameNotificationEvent :initform nil)
   (f_newUnitGameNotificationEvent :initform nil)))

(defvar UnitRTSFormInput.jcell_DECAL_ID :jnone)
(defun UnitRTSFormInput.jstatic_DECAL_ID ()
  (when (eq UnitRTSFormInput.jcell_DECAL_ID :jnone) (setf UnitRTSFormInput.jcell_DECAL_ID (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 23)))
  UnitRTSFormInput.jcell_DECAL_ID)
(defun (setf UnitRTSFormInput.jstatic_DECAL_ID) (value) (setf UnitRTSFormInput.jcell_DECAL_ID value))

    
(defun UnitRTSFormInput.jnew_1 (_groupInterface)
  (declare (ignorable _groupInterface))
  (let ((this (make-instance 'UnitRTSFormInput)))
    (UnitRTSFormInput.jinit_1 this _groupInterface)
    this))

(defun UnitRTSFormInput.jinit_1 (this _groupInterface)
  (declare (ignorable this _groupInterface))
  (let (_smallIntegerSingletonFactory _basicColorFactory)
  (declare (ignorable _smallIntegerSingletonFactory _basicColorFactory))
    (block jreturn
        (progn (JR.superInit "RTSFormInput" 1 this _groupInterface)
    
     nil)
        (setf _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (slot-value this 'f_noMoneyGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NO_MONEY) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_newUnitGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NEW_UNIT) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (jm_put_2 (jm_getHashtable_0 this) (WorkWaypoint.jstatic_ID) (jm_getAt_1 _smallIntegerSingletonFactory 50))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this UnitRTSFormInput) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let (_geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager)
        (setf _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (slot-value this 'f_noMoneyGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_newUnitGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface)))))

    
(unless (fboundp 'jm_processGameSpecific_5) (defgeneric jm_processGameSpecific_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_processGameSpecific_5 ((this UnitRTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex))
  (let (_associatedRtsLayer2 _geographicMapCellPositionArea _geographicMapCellPosition _selectedCellPoint _positionedLayer _geographicMapCompositeInterface _geographicMapInterface _cellPoint _rtsLayer)
  (declare (ignorable _associatedRtsLayer2 _geographicMapCellPositionArea _geographicMapCellPosition _selectedCellPoint _positionedLayer _geographicMapCompositeInterface _geographicMapInterface _cellPoint _rtsLayer))
    (block jreturn
        (jm_process_1 this _layerManager)
        (setf _associatedRtsLayer2 _associatedRtsLayer)
        (setf _geographicMapCellPositionArea (slot-value _associatedRtsLayer2 'f_geographicMapCellPositionAreaBase))
        (setf _geographicMapCellPosition (jm_getNextSurroundingGeographicMapCellPosition_0 _geographicMapCellPositionArea))
        (jm_put_2 (jm_getHashtable_0 this) (Layer.jstatic_ID) _associatedRtsLayer)
        (jm_put_2 (jm_getHashtable_0 this) (UnitRTSFormInput.jstatic_DECAL_ID) (jm_getDecalBasicColor_0 _rtsPlayerLayerInterface))
        (if (eq (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (progn
            (setf (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (jm_getInstance_3 this _layerManager _item _geographicMapCellPosition)))
            (progn
            (setf _selectedCellPoint (jm_getPoint_0 _geographicMapCellPosition))
            (setf _positionedLayer (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex))
            (jm_setPosition_3 _positionedLayer (jm_getX_0 _selectedCellPoint) (jm_getY_0 _selectedCellPoint) (jm_getZP_0 _positionedLayer))
            (setf _geographicMapCompositeInterface (slot-value _positionedLayer 'f_allBinaryGameLayerManagerP))
            (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
            (jm_update_1 (slot-value _positionedLayer 'f_geographicMapCellPositionAreaBase) _geographicMapInterface)))
        (setf _cellPoint (jm_getMidPoint_0 _geographicMapCellPosition))
        (setf _rtsLayer (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex))
        (jm_setPosition_3 _rtsLayer (JR.i32 (- (jm_getX_0 _cellPoint) (jm_getHalfWidth_0 _rtsLayer))) (JR.i32 (- (jm_getY_0 _cellPoint) (jm_getHalfHeight_0 _rtsLayer))) (jm_getZP_0 _rtsLayer))
        (jm_attemptBuild_5 this _associatedRtsLayer2 _rtsPlayerLayerInterface _layerManager _rtsLayer _itemIndex))))

    
(unless (fboundp 'jm_attemptBuild_5) (defgeneric jm_attemptBuild_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_attemptBuild_5 ((this UnitRTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex))
  (let (_cost _capital _stringBuffer _advancedRTSPlayerLayerInterface _advancedPlayerOwnedRTSLayers)
  (declare (ignorable _cost _capital _stringBuffer _advancedRTSPlayerLayerInterface _advancedPlayerOwnedRTSLayers))
    (block jreturn
        (setf _cost (jm_getCost_0 _layerInterface))
        (setf _capital (jm_getCapital_0 _rtsPlayerLayerInterface))
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "Trying to Build: ")
        (jm_append_1 _stringBuffer (jm_getName_0 _layerInterface))
        (jm_append_1 _stringBuffer " for: $")
        (jm_appendint_1 _stringBuffer _cost)
        (jm_append_1 _stringBuffer " with ")
        (jm_appendint_1 _stringBuffer (jm_getTotalMoney_0 _capital))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "attemptBuild")
        (if (<= _cost (jm_getTotalMoney_0 _capital))
            (progn
            (jm_construct_1 _layerInterface _rtsPlayerLayerInterface)
            (setf (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (jm_add_1 _rtsPlayerLayerInterface (BuildingSound.jm_getInstance_0))
            (jm_removeMoney_1 _capital _cost)
            (jm_set_2 (AssignWaypointsUtil.jm_getInstance_0) _layerInterface _associatedRtsLayer)
            (jm_appendAt_2 _layerManager _layerInterface (PlayersSingletonFactory.jstatic_total))
            (setf _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
            (setf _advancedPlayerOwnedRTSLayers (jm_getAdvancedPlayerOwnedRTSLayers_0 _advancedRTSPlayerLayerInterface))
            (jm_addUnit_1 _advancedPlayerOwnedRTSLayers _layerInterface)
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_newUnitGameNotificationEvent)))))
            (progn
            (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_noMoneyGameNotificationEvent)))))))))
(JR.inheritStatics "UnitRTSFormInput" "RTSFormInput")


(JR.classPackage "UnitRTSFormInput" "org.allbinary.game.input.form")

