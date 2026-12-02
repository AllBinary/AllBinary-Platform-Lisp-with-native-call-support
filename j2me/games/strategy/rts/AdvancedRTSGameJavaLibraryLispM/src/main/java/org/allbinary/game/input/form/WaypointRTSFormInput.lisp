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
;;;; package org.allbinary.game.input.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass WaypointRTSFormInput (RTSFormInput)
  ((f_WAYPOINT_EVENT :initform nil)
   (f_dragToSpotGameNotificationEvent :initform nil)
   (f_spotTakenGameNotificationEvent :initform nil)
   (f_buildingCollisionGameNotificationEvent :initform nil)
   (f_roadCollisionGameNotificationEvent :initform nil)
   (f_newWaypointGameNotificationEvent :initform nil)
   (f_noMoneyGameNotificationEvent :initform nil)
   (f_isPrimaryWaypointCreator :initform nil)
   (f_stickyAssociatedRtsLayer :initform nil)))

    
(defun WaypointRTSFormInput.jnew_2 (_groupInterface _isPrimaryWaypointCreator)
  (declare (ignorable _groupInterface _isPrimaryWaypointCreator))
  (let ((this (make-instance 'WaypointRTSFormInput)))
    (WaypointRTSFormInput.jinit_2 this _groupInterface _isPrimaryWaypointCreator)
    this))

(defun WaypointRTSFormInput.jinit_2 (this _groupInterface _isPrimaryWaypointCreator)
  (declare (ignorable this _groupInterface _isPrimaryWaypointCreator))
  (let (_smallIntegerSingletonFactory _basicColorFactory)
  (declare (ignorable _smallIntegerSingletonFactory _basicColorFactory))
    (block jreturn
        (progn (JR.superInit "RTSFormInput" 1 this _groupInterface)
    (setf (slot-value this 'f_WAYPOINT_EVENT) (RTSLayerEvent.jnew_1 (NullRTSLayer.jstatic_NULL_RTS_LAYER)))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_stickyAssociatedRtsLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)) nil)
        (setf (slot-value this 'f_isPrimaryWaypointCreator) _isPrimaryWaypointCreator)
        (setf _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (slot-value this 'f_dragToSpotGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_DRAG_TO_SPOT) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_spotTakenGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_SPOT_TAKEN) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_buildingCollisionGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_BUILDING_COLLISION) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_roadCollisionGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_ROAD_COLLISION) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_newWaypointGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NEW_WAYPOINT) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_noMoneyGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NO_MONEY) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this WaypointRTSFormInput) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let (_geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager)
        (setf _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (slot-value this 'f_dragToSpotGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_spotTakenGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_buildingCollisionGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_roadCollisionGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_newWaypointGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_noMoneyGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface)))))

    
(unless (fboundp 'jm_processAtPoint_4) (defgeneric jm_processAtPoint_4 (this p1 p2 p3 p4)))
(defmethod jm_processAtPoint_4 ((this WaypointRTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point))
  (let (_geographicMapCompositeInterface _geographicMapInterface _allBinaryTiledLayer _x _y _geographicMapCellPosition)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface _allBinaryTiledLayer _x _y _geographicMapCellPosition))
    (block jreturn
        (jm_process_1 this _layerManager)
        (if (or (jm_isStickyItemSelected_0 this) (eq _associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (if (and (jm_isStickyItemSelected_0 this) (eq _associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
                (progn
                (setf _geographicMapCompositeInterface _layerManager)
                (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
                (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
                (setf _x (JR.i32 (+ (jm_getX_0 _point) (jm_getXP_0 _allBinaryTiledLayer))))
                (setf _y (JR.i32 (+ (jm_getY_0 _point) (jm_getYP_0 _allBinaryTiledLayer))))
                (setf _geographicMapCellPosition (jm_getCellPositionAtXY_2 _geographicMapInterface _x _y))
                (jm_processCellPosition_3 this _rtsPlayerLayerInterface _layerManager _geographicMapCellPosition))
                (progn
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_dragToSpotGameNotificationEvent)))))))
            (progn
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_spotTakenGameNotificationEvent)))))))))

    
(unless (fboundp 'jm_processCellPosition_3) (defgeneric jm_processCellPosition_3 (this p1 p2 p3)))
(defmethod jm_processCellPosition_3 ((this WaypointRTSFormInput) _rtsPlayerLayerInterface _layerManager _geographicMapCellPosition)
  (declare (ignorable this _rtsPlayerLayerInterface _layerManager _geographicMapCellPosition))
  (let (_itemIndex _cellPoint _rtsLayer _geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _itemIndex _cellPoint _rtsLayer _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (setf _itemIndex (jm_getSelectedStickyItemIndex_0 this))
        (if (eq (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (progn
            (setf (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (jm_getInstance_3 this _layerManager (jm_getSelectedStickyItem_0 this) _geographicMapCellPosition)))
            (progn
            (setf _cellPoint (jm_getPoint_0 _geographicMapCellPosition))
            (setf _rtsLayer (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex))
            (jm_setPosition_3 _rtsLayer (jm_getX_0 _cellPoint) (jm_getY_0 _cellPoint) (jm_getZP_0 _rtsLayer))
            (setf _geographicMapCompositeInterface (slot-value _rtsLayer 'f_allBinaryGameLayerManagerP))
            (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
            (jm_update_1 (slot-value _rtsLayer 'f_geographicMapCellPositionAreaBase) _geographicMapInterface)))
        (jm_attemptBuild_4 this _rtsPlayerLayerInterface _layerManager (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) _itemIndex))))

    
(unless (fboundp 'jm_processStickyGameSpecific_5) (defgeneric jm_processStickyGameSpecific_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_processStickyGameSpecific_5 ((this WaypointRTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (JR.concat "Set Sticking Item: " (JR.str _item)) this "processSticky")
        (jm_setSelectedStickyItem_1 this _item)
        (jm_setSelectedStickyItemIndex_1 this _index)
        (jm_setStickyItemSelected_1 this t)
        (setf (slot-value this 'f_stickyAssociatedRtsLayer) _associatedRtsLayer)
        (jm_put_2 (jm_getHashtable_0 this) (Layer.jstatic_ID) _associatedRtsLayer))))

    
(unless (fboundp 'jm_attemptBuild_4) (defgeneric jm_attemptBuild_4 (this p1 p2 p3 p4)))
(defmethod jm_attemptBuild_4 ((this WaypointRTSFormInput) _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex)
  (declare (ignorable this _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex))
  (let (_geographicMapCellPositionArea _list _geographicMapCompositeInterface _geographicMapInterface _raceTrackGeographicMapCellTypeFactory _geographicMapCellType _index _cost _capital _stringBuffer _geographicMapCellPosition _waypointLayer _rtsPlayerGameInput _advancedRTSPlayerLayerInterface _waypointAvancedRTSGameLayer)
  (declare (ignorable _geographicMapCellPositionArea _list _geographicMapCompositeInterface _geographicMapInterface _raceTrackGeographicMapCellTypeFactory _geographicMapCellType _index _cost _capital _stringBuffer _geographicMapCellPosition _waypointLayer _rtsPlayerGameInput _advancedRTSPlayerLayerInterface _waypointAvancedRTSGameLayer))
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (JR.concat "Layer: " (JR.str _layerInterface)) this "attemptBuild")
        (if (null _layerInterface)
            (progn
            (jm_put_4 (slot-value this 'f_logUtil) "Layer was null" this "attemptBuild" (JR.newException "Exception"))
            (return-from jreturn nil)))
        (setf _geographicMapCellPositionArea (slot-value _layerInterface 'f_geographicMapCellPositionAreaBase))
        (setf _list (jm_getOccupyingGeographicMapCellPositionList_0 _geographicMapCellPositionArea))
        (if (or (jm_anyCellPositionWithDrop_1 (DropCellPositionHistory.jm_getInstance_0) _list) (jm_anyCellPositionWithDrop_1 (WaypointCellPositionHistory.jm_getInstance_0) _list))
            (progn
            (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_buildingCollisionGameNotificationEvent))))
            (return-from jreturn nil)))
        (setf _geographicMapCompositeInterface _layerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf _raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 _geographicMapInterface))
        (setf _geographicMapCellType nil)
        (progn
            (setf _index (jm_size_0 _list))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _geographicMapCellType (jm_getCellTypeAt_1 _geographicMapInterface (jm_get_1 _list _index)))
            (if (jm_isPath_1 _raceTrackGeographicMapCellTypeFactory _geographicMapCellType)
                (progn
                (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_roadCollisionGameNotificationEvent))))
                (return-from jreturn nil)))))))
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
            (jm_removeMoney_1 _capital _cost)
            (jm_addList_2 (WaypointCellPositionHistory.jm_getInstance_0) _list _layerInterface)
            (setf _geographicMapCellPosition (jm_getCellPositionAtXY_2 _geographicMapInterface (jm_getXP_0 _layerInterface) (jm_getYP_0 _layerInterface)))
            (setf _waypointLayer _layerInterface)
            (jm_addWayPoint_1 this _waypointLayer)
            (setf _rtsPlayerGameInput (jm_getPlayerGameInput_0 _rtsPlayerLayerInterface))
            (jm_setSelectedRTSLayer_2 _rtsPlayerGameInput _layerInterface _geographicMapCellPosition)
            (setf _advancedRTSPlayerLayerInterface _rtsPlayerLayerInterface)
            (jm_addWaypoint_1 (jm_getAdvancedPlayerOwnedRTSLayers_0 _advancedRTSPlayerLayerInterface) _layerInterface)
            (jm_append_1 _layerManager _layerInterface)
            (setf _waypointAvancedRTSGameLayer _waypointLayer)
            (jm_add_1 _rtsPlayerLayerInterface (jm_getSound_0 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 _waypointAvancedRTSGameLayer))))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_newWaypointGameNotificationEvent))))
            (return-from jreturn t))
            (progn
            (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_noMoneyGameNotificationEvent))))
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_addWayPoint_1) (defgeneric jm_addWayPoint_1 (this p1)))
(defmethod jm_addWayPoint_1 ((this WaypointRTSFormInput) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let (_stickyAssociatedAdvandedRtsLayer _list)
  (declare (ignorable _stickyAssociatedAdvandedRtsLayer _list))
    (block jreturn
        (setf _stickyAssociatedAdvandedRtsLayer (slot-value this 'f_stickyAssociatedRtsLayer))
        (setf _list (jm_getOwnedWaypointList_0 (jm_getWaypointBehavior_0 _stickyAssociatedAdvandedRtsLayer)))
        (jm_destroyAndClear_1 (RTSLayerUtil.jm_getInstance_0) _list)
        (jm_add_1 _list _layerInterface)
        (if (slot-value this 'f_isPrimaryWaypointCreator)
            (progn
            (jm_setWaypointLayer_1 (PrimaryWaypointHelper.jm_getInstance_0) _layerInterface)))
        (jm_setRtsLayer_1 (slot-value this 'f_WAYPOINT_EVENT) _layerInterface)
        (jm_fireEvent_1 (WaypointEventHandlerFactory.jm_getInstance_1 (aref (jm_getGroupInterface_0 _layerInterface) 0)) (slot-value this 'f_WAYPOINT_EVENT)))))
(JR.inheritStatics "WaypointRTSFormInput" "RTSFormInput")


(JR.classPackage "WaypointRTSFormInput" "org.allbinary.game.input.form")

