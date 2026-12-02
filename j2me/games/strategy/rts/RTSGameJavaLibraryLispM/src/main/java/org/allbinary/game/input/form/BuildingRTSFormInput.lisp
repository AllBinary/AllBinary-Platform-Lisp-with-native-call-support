;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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

(defclass BuildingRTSFormInput (RTSFormInput)
  ((f_isUnitProducer :initform nil)
   (f_buildOnPathGameNotificationEvent :initform nil)
   (f_spotTakenGameNotificationEvent :initform nil)
   (f_selectBuildSpotGameNotificationEvent :initform nil)
   (f_roadCollisionGameNotificationEvent :initform nil)
   (f_noMoneyGameNotificationEvent :initform nil)
   (f_buildingCollisionGameNotificationEvent :initform nil)
   (f_structureToCloseCollisionGameNotificationEvent :initform nil)
   (f_buildingGameNotificationEvent :initform nil)
   (f_mapEdgeGameNotificationEvent :initform nil)
   (f_dropCellPositionHistory :initform nil)))

    
(defun BuildingRTSFormInput.jnew_2 (_groupInterface _isUnitProducer)
  (declare (ignorable _groupInterface _isUnitProducer))
  (let ((this (make-instance 'BuildingRTSFormInput)))
    (BuildingRTSFormInput.jinit_2 this _groupInterface _isUnitProducer)
    this))

(defun BuildingRTSFormInput.jinit_2 (this _groupInterface _isUnitProducer)
  (declare (ignorable this _groupInterface _isUnitProducer))
  (let (_smallIntegerSingletonFactory _basicColorFactory)
  (declare (ignorable _smallIntegerSingletonFactory _basicColorFactory))
    (block jreturn
        (progn (JR.superInit "RTSFormInput" 1 this _groupInterface)
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_dropCellPositionHistory) (DropCellPositionHistory.jm_getInstance_0)) nil)
        (setf (slot-value this 'f_isUnitProducer) _isUnitProducer)
        (setf _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (slot-value this 'f_buildOnPathGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_BUILD_ON_PATH) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_spotTakenGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_SPOT_TAKEN) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_selectBuildSpotGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_SELECT_BUILD_SPOT) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_roadCollisionGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_ROAD_COLLISION) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_noMoneyGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NO_MONEY) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_buildingCollisionGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_BUILDING_COLLISION) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_structureToCloseCollisionGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_STRUCTURE_TO_CLOSE) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_buildingGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_BUILDING) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_mapEdgeGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_MAP_EDGE) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this BuildingRTSFormInput) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let (_geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (call-next-method this _allBinaryGameLayerManager)
        (setf _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (slot-value this 'f_buildOnPathGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_spotTakenGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_selectBuildSpotGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_roadCollisionGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_noMoneyGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_buildingCollisionGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_structureToCloseCollisionGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_buildingGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_mapEdgeGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface)))))

    
(unless (fboundp 'jm_processGameSpecific_5) (defgeneric jm_processGameSpecific_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_processGameSpecific_5 ((this BuildingRTSFormInput) _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex)
  (declare (ignorable this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _itemIndex))
  (let ()
    (block jreturn
        (jm_process_1 this _layerManager)
        (jm_buildFromMotionInput_4 this _rtsPlayerLayerInterface _layerManager _item _itemIndex))))

    
(unless (fboundp 'jm_isPositionBlocked_0) (defgeneric jm_isPositionBlocked_0 (this)))
(defmethod jm_isPositionBlocked_0 ((this BuildingRTSFormInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_isCellPositionWithDrop_1 (slot-value this 'f_dropCellPositionHistory) (jm_getSelectedGeographicCellPosition_0 this))))))

    
(unless (fboundp 'jm_isDemoLocked_1) (defgeneric jm_isDemoLocked_1 (this p1)))
(defmethod jm_isDemoLocked_1 ((this BuildingRTSFormInput) _item)
  (declare (ignorable this _item))
  (let (_factoryItem _layerInterfaceFactoryInterface)
  (declare (ignorable _factoryItem _layerInterfaceFactoryInterface))
    (block jreturn
        (setf _factoryItem _item)
        (setf _layerInterfaceFactoryInterface (jm_getLayerInterfaceFactoryInterface_0 _factoryItem))
        (if (and (jm_isLocked_0 (LockedUtil.jm_getInstance_0)) (jm_isDemoLocked_0 _layerInterfaceFactoryInterface))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_buildFromMotionInput_4) (defgeneric jm_buildFromMotionInput_4 (this p1 p2 p3 p4)))
(defmethod jm_buildFromMotionInput_4 ((this BuildingRTSFormInput) _rtsPlayerLayerInterface _layerManager _item _itemIndex)
  (declare (ignorable this _rtsPlayerLayerInterface _layerManager _item _itemIndex))
  (let (_commonStrings _geographicMapCompositeInterface _geographicMapInterface _geographicMapCellPosition _geographicMapCellType _raceTrackGeographicMapCellTypeFactory _positionedLayer _cellPoint _rtsLayer)
  (declare (ignorable _commonStrings _geographicMapCompositeInterface _geographicMapInterface _geographicMapCellPosition _geographicMapCellType _raceTrackGeographicMapCellTypeFactory _positionedLayer _cellPoint _rtsLayer))
    (block jreturn
        (setf _commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_START) this "buildFromMotionInput")
        (if (null _layerManager)
            (progn
            (JR.throw (JR.newException "RuntimeException"))))
        (setf _geographicMapCompositeInterface _layerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (if (jm_isDemoLocked_1 this _item)
            (progn
            (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (jm_fireWithColor_1 (LockedFeatureNotificationUtil.jm_getInstance_0) (jm_getForegroundBasicColor_0 _geographicMapInterface))
            (return-from jreturn)))
        (setf _geographicMapCellPosition (jm_getSelectedGeographicCellPosition_0 this))
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (if (not (jm_isPositionBlocked_0 this))
                (progn
                (setf _geographicMapCellType (jm_getCellTypeAt_1 _geographicMapInterface _geographicMapCellPosition))
                (setf _raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 _geographicMapInterface))
                (if (not (jm_isPath_1 _raceTrackGeographicMapCellTypeFactory _geographicMapCellType))
                    (progn
                    (if (eq (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
                        (progn
                        (setf (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex) (jm_getInstance_3 this _layerManager _item _geographicMapCellPosition)))
                        (progn
                        (setf _positionedLayer (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex))
                        (setf _cellPoint (jm_getPoint_0 _geographicMapCellPosition))
                        (jm_setPosition_3 _positionedLayer (jm_getX_0 _cellPoint) (jm_getY_0 _cellPoint) (jm_getZ_0 _cellPoint))
                        (jm_update_1 (slot-value _positionedLayer 'f_geographicMapCellPositionAreaBase) _geographicMapInterface)))
                    (setf _rtsLayer (aref (slot-value this 'f_newUnconstructedRTSLayerInterfaceArray) _itemIndex))
                    (jm_attemptBuild_4 this _rtsPlayerLayerInterface _layerManager _rtsLayer _itemIndex))
                    (progn
                    (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                    (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                        (progn
                        (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_buildOnPathGameNotificationEvent)))))))
                (progn
                (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_spotTakenGameNotificationEvent)))))))
            (progn
            (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_selectBuildSpotGameNotificationEvent)))))))))

    
(unless (fboundp 'jm_attemptBuild_4) (defgeneric jm_attemptBuild_4 (this p1 p2 p3 p4)))
(defmethod jm_attemptBuild_4 ((this BuildingRTSFormInput) _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex)
  (declare (ignorable this _rtsPlayerLayerInterface _layerManager _layerInterface _itemIndex))
  (let (_geographicMapCellPositionArea _occupyList _geographicMapCellType _geographicMapCompositeInterface _geographicMapInterface _raceTrackGeographicMapCellTypeFactory _index _cost _capital _stringBuffer)
  (declare (ignorable _geographicMapCellPositionArea _occupyList _geographicMapCellType _geographicMapCompositeInterface _geographicMapInterface _raceTrackGeographicMapCellTypeFactory _index _cost _capital _stringBuffer))
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Layer: ") (jm_toString_1 (StringUtil.jm_getInstance_0) _layerInterface))) this "attemptBuild")
        (setf _geographicMapCellPositionArea (slot-value _layerInterface 'f_geographicMapCellPositionAreaBase))
        (setf _occupyList (jm_getOccupyingGeographicMapCellPositionList_0 _geographicMapCellPositionArea))
        (if (not (jm_isBuildAttemptValid_2 this _rtsPlayerLayerInterface _layerInterface))
            (progn
            (return-from jreturn nil)))
        (setf _geographicMapCellType nil)
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _occupyList) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _geographicMapCompositeInterface _layerManager)
            (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
            (setf _geographicMapCellType (jm_getCellTypeAt_1 _geographicMapInterface (jm_get_1 _occupyList _index)))
            (setf _raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 _geographicMapInterface))
            (if (jm_isPath_1 _raceTrackGeographicMapCellTypeFactory _geographicMapCellType)
                (progn
                (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_roadCollisionGameNotificationEvent))))
                (return-from jreturn nil))))
                (setf _index (JR.i32 (- _index 1))))))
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
            (jm_add_3 this _rtsPlayerLayerInterface _layerManager _layerInterface)
            (return-from jreturn t))
            (progn
            (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_noMoneyGameNotificationEvent))))
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_isBuildAttemptValid_2) (defgeneric jm_isBuildAttemptValid_2 (this p1 p2)))
(defmethod jm_isBuildAttemptValid_2 ((this BuildingRTSFormInput) _rtsPlayerLayerInterface _layerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface _layerInterface))
  (let (_geographicMapCellPositionArea _occupyList)
  (declare (ignorable _geographicMapCellPositionArea _occupyList))
    (block jreturn
        (setf _geographicMapCellPositionArea (slot-value _layerInterface 'f_geographicMapCellPositionAreaBase))
        (setf _occupyList (jm_getOccupyingGeographicMapCellPositionList_0 _geographicMapCellPositionArea))
        (if (jm_anyCellPositionWithDrop_1 (slot-value this 'f_dropCellPositionHistory) _occupyList)
            (progn
            (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_buildingCollisionGameNotificationEvent))))
            (return-from jreturn nil)))
        (if (and (slot-value this 'f_isUnitProducer) (jm_anyCellPositionWithDrop_1 (slot-value this 'f_dropCellPositionHistory) (jm_getSurroundingGeographicMapCellPositionList_0 _geographicMapCellPositionArea)))
            (progn
            (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_structureToCloseCollisionGameNotificationEvent))))
            (return-from jreturn nil))
            (progn
            (if (jm_isSurroundingCellsOffMap_1 this _layerInterface)
                (progn
                (jm_add_1 _rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_mapEdgeGameNotificationEvent))))
                (return-from jreturn nil)))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_add_3) (defgeneric jm_add_3 (this p1 p2 p3)))
(defmethod jm_add_3 ((this BuildingRTSFormInput) _rtsPlayerLayerInterface _layerManager _layerInterface)
  (declare (ignorable this _rtsPlayerLayerInterface _layerManager _layerInterface))
  (let (_geographicMapCellPositionArea _occupyList _rtsPlayerGameInput)
  (declare (ignorable _geographicMapCellPositionArea _occupyList _rtsPlayerGameInput))
    (block jreturn
        (setf _geographicMapCellPositionArea (slot-value _layerInterface 'f_geographicMapCellPositionAreaBase))
        (setf _occupyList (jm_getOccupyingGeographicMapCellPositionList_0 _geographicMapCellPositionArea))
        (jm_addAll_2 (slot-value this 'f_dropCellPositionHistory) _occupyList _layerInterface)
        (setf _rtsPlayerGameInput (jm_getPlayerGameInput_0 _rtsPlayerLayerInterface))
        (jm_setSelectedRTSLayer_2 _rtsPlayerGameInput _layerInterface (jm_getSelectedGeographicCellPosition_0 this))
        (jm_append_1 _layerManager _layerInterface)
        (jm_add_1 _rtsPlayerLayerInterface (BuildingSound.jm_getInstance_0))
        (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 _rtsPlayerLayerInterface))
            (progn
            (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_buildingGameNotificationEvent)))))))

    
(unless (fboundp 'jm_isSurroundingCellsOffMap_1) (defgeneric jm_isSurroundingCellsOffMap_1 (this p1)))
(defmethod jm_isSurroundingCellsOffMap_1 ((this BuildingRTSFormInput) _layerInterface)
  (declare (ignorable this _layerInterface))
  (let (_geographicMapCellPositionArea _occupyList _surroundList _occupySize _surroundSize _stringBuffer _isSurroundOffMap)
  (declare (ignorable _geographicMapCellPositionArea _occupyList _surroundList _occupySize _surroundSize _stringBuffer _isSurroundOffMap))
    (block jreturn
        (setf _geographicMapCellPositionArea (slot-value _layerInterface 'f_geographicMapCellPositionAreaBase))
        (setf _occupyList (jm_getOccupyingGeographicMapCellPositionList_0 _geographicMapCellPositionArea))
        (setf _surroundList (jm_getSurroundingGeographicMapCellPositionList_0 _geographicMapCellPositionArea))
        (setf _occupySize (jm_size_0 _occupyList))
        (setf _surroundSize (jm_size_0 _surroundList))
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "occupySize: ")
        (jm_appendint_1 _stringBuffer _occupySize)
        (jm_append_1 _stringBuffer " surroundSize: ")
        (jm_appendint_1 _stringBuffer _surroundSize)
        (jm_append_1 _stringBuffer " surroundList: ")
        (jm_append_1 _stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) _surroundList))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "isSurroundingCellsOffMap")
        (setf _isSurroundOffMap nil)
        (if (and (= _occupySize 1) (/= _surroundSize 8))
            (progn
            (setf _isSurroundOffMap t))
            (if (and (= _occupySize 4) (/= _surroundSize 12))
            (progn
            (setf _isSurroundOffMap t))))
        (if (or (= _occupySize 0) _isSurroundOffMap)
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))
(JR.inheritStatics "BuildingRTSFormInput" "RTSFormInput")


(JR.classPackage "BuildingRTSFormInput" "org.allbinary.game.input.form")

