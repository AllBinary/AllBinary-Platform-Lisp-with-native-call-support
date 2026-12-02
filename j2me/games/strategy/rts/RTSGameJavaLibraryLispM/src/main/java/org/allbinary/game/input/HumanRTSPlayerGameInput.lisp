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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass HumanRTSPlayerGameInput (RTSPlayerGameInput)
  ((f_isDragging :initform nil)
   (f_gameStateFactory :initform nil)
   (f_rectangleCollisionUtil :initform nil)
   (f_touchMotionGestureFactory :initform nil)
   (f_PRESSED :initform nil)
   (f_RELEASED :initform nil)
   (f_touchButtonsBuilderFactory :initform nil)
   (f_notYoursGameNotificationEvent :initform nil)
   (f_selectedRtsLayer :initform nil)
   (f_startPoint :initform nil)
   (f_endPoint :initform nil)
   (f_POSSIBLE :initform nil)
   (f_AT :initform nil)
   (f_METHOD :initform nil)
   (f_ADDING :initform nil)
   (f_SPACE :initform nil)
   (f_multiSelectPaintable :initform nil)))

    
(defun HumanRTSPlayerGameInput.jnew_8 (_gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface _touchButtonsBuilderFactory)
  (declare (ignorable _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface _touchButtonsBuilderFactory))
  (let ((this (make-instance 'HumanRTSPlayerGameInput)))
    (HumanRTSPlayerGameInput.jinit_8 this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface _touchButtonsBuilderFactory)
    this))

(defun HumanRTSPlayerGameInput.jinit_8 (this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface _touchButtonsBuilderFactory)
  (declare (ignorable this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface _touchButtonsBuilderFactory))
  (let (_basicColorFactory)
  (declare (ignorable _basicColorFactory))
    (block jreturn
        (progn (JR.superInit "RTSPlayerGameInput" 7 this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface)
    (setf (slot-value this 'f_isDragging) nil)
    (setf (slot-value this 'f_gameStateFactory) (GameStateFactory.jm_getInstance_0))
    (setf (slot-value this 'f_rectangleCollisionUtil) (RectangleCollisionUtil.jm_getInstance_0))
    (setf (slot-value this 'f_touchMotionGestureFactory) (TouchMotionGestureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_PRESSED) (slot-value (slot-value this 'f_touchMotionGestureFactory) 'f_PRESSED))
    (setf (slot-value this 'f_RELEASED) (slot-value (slot-value this 'f_touchMotionGestureFactory) 'f_RELEASED))
    
    
    (setf (slot-value this 'f_selectedRtsLayer) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    (setf (slot-value this 'f_startPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
    (setf (slot-value this 'f_endPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
    (setf (slot-value this 'f_POSSIBLE) "Possible: ")
    (setf (slot-value this 'f_AT) "At: ")
    (setf (slot-value this 'f_METHOD) "makeSelection")
    (setf (slot-value this 'f_ADDING) "Adding: ")
    (setf (slot-value this 'f_SPACE) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
    (setf (slot-value this 'f_multiSelectPaintable) (MultiSelectPaintable.jnew_0)) nil)
        (setf (slot-value this 'f_touchButtonsBuilderFactory) _touchButtonsBuilderFactory)
        (setf _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (slot-value this 'f_notYoursGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NOT_YOURS) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (jm_addListenerInterface_1 (BasicMotionGesturesHandler.jm_getInstance_0) this)))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this HumanRTSPlayerGameInput) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let (_geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (setf _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (slot-value this 'f_notYoursGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface)))))

    
(unless (fboundp 'jm_processDraggingMotionInput_1) (defgeneric jm_processDraggingMotionInput_1 (this p1)))
(defmethod jm_processDraggingMotionInput_1 ((this HumanRTSPlayerGameInput) _layerManager)
  (declare (ignorable this _layerManager))
  (let (_motionGestureEvent _motionGestureInput _rtsFormInput _point _previousRtsFormInput)
  (declare (ignorable _motionGestureEvent _motionGestureInput _rtsFormInput _point _previousRtsFormInput))
    (block jreturn
        (setf _motionGestureEvent (jm_get_1 (jm_getMotionGestureInputList_0 this) (JR.i32 (- (jm_size_0 (jm_getMotionGestureInputList_0 this)) 1))))
        (setf _motionGestureInput (jm_getMotionGesture_0 _motionGestureEvent))
        (setf _rtsFormInput (jm_getSelectedRtsFormInput_0 this))
        (if (eq _motionGestureInput (slot-value this 'f_PRESSED))
            (progn
            (setf _point (jm_getCurrentPoint_0 _motionGestureEvent))
            (if (jm_isInForm_1 (jm_getCurrentScrollSelectionForm_0 (jm_getRtsPlayerLayerInterface_0 this)) _point)
                (progn
                (setf (slot-value this 'f_isDragging) (jm_processSticky_4 _rtsFormInput (jm_getSelectedRtsLayer_0 this) (jm_getRtsPlayerLayerInterface_0 this) _layerManager _point)))))
            (if (eq _motionGestureInput (slot-value this 'f_RELEASED))
            (progn
            (setf _point (jm_getCurrentPoint_0 _motionGestureEvent))
            (if (jm_isInForm_1 (jm_getCurrentScrollSelectionForm_0 (jm_getRtsPlayerLayerInterface_0 this)) _point)
                (progn
                (jm_processAtPoint_4 _rtsFormInput (jm_getSelectedRtsLayer_0 this) (jm_getRtsPlayerLayerInterface_0 this) _layerManager _point))
                (if (jm_isStickyItemSelected_0 _rtsFormInput)
                (progn
                (setf _previousRtsFormInput _rtsFormInput)
                (jm_select_1 this _motionGestureEvent)
                (jm_selectAllPreselected_0 (jm_getSelectedBuildingPlayerGameInput_0 this))
                (jm_processAtPoint_4 _previousRtsFormInput (jm_getSelectedRtsLayer_0 this) (jm_getRtsPlayerLayerInterface_0 this) _layerManager _point)
                (jm_deselectAllPreselected_0 (jm_getSelectedBuildingPlayerGameInput_0 this)))
                (progn
                (jm_select_1 this _motionGestureEvent))))
            (jm_setStickyItemSelected_1 _rtsFormInput nil)
            (jm_setSelectedStickyItem_1 _rtsFormInput (ABCustomItem.jm_getNullInstance_0))
            (jm_setSelectedStickyItemIndex_1 _rtsFormInput (JR.i32 (- 1)))
            (return-from jreturn t))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_makeSelection_0) (defgeneric jm_makeSelection_0 (this)))
(defmethod jm_makeSelection_0 ((this HumanRTSPlayerGameInput))
  (declare (ignorable this))
  (let (_rtsLayerList _rectX1 _rectY1 _rectX2 _rectY2 _stringBuffer _rtsLayer _viewPosition _index _gameLayer _lastRTSLayer)
  (declare (ignorable _rtsLayerList _rectX1 _rectY1 _rectX2 _rectY2 _stringBuffer _rtsLayer _viewPosition _index _gameLayer _lastRTSLayer))
    (block jreturn
        (setf _rtsLayerList (slot-value (jm_getPlayerOwnedRTSLayers_0 (jm_getRtsPlayerLayerInterface_0 this)) 'f_rtsLayerList))
        (setf _rectX1 (jm_getX_0 (slot-value this 'f_startPoint)))
        (setf _rectY1 (jm_getY_0 (slot-value this 'f_startPoint)))
        (setf _rectX2 (jm_getX_0 (slot-value this 'f_endPoint)))
        (setf _rectY2 (jm_getY_0 (slot-value this 'f_endPoint)))
        (if (> _rectX1 _rectX2)
            (progn
            (setf _rectX2 _rectX1)
            (setf _rectX1 (jm_getX_0 (slot-value this 'f_endPoint)))))
        (if (> _rectY1 _rectY2)
            (progn
            (setf _rectY2 _rectY1)
            (setf _rectY1 (jm_getY_0 (slot-value this 'f_endPoint)))))
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (slot-value this 'f_AT))
        (jm_appendint_1 _stringBuffer _rectX1)
        (jm_append_1 _stringBuffer (slot-value this 'f_SPACE))
        (jm_appendint_1 _stringBuffer _rectY1)
        (jm_append_1 _stringBuffer (slot-value this 'f_SPACE))
        (jm_appendint_1 _stringBuffer _rectX2)
        (jm_append_1 _stringBuffer (slot-value this 'f_SPACE))
        (jm_appendint_1 _stringBuffer _rectY2)
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this (slot-value this 'f_METHOD))
        (setf _rtsLayer nil)
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _rtsLayerList) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _rtsLayer (jm_get_1 _rtsLayerList _index))
            (jm_delete_2 _stringBuffer 0 (jm_length_0 _stringBuffer))
            (setf _viewPosition (jm_getViewPosition_0 _rtsLayer))
            (jm_append_1 _stringBuffer (slot-value this 'f_POSSIBLE))
            (jm_append_1 _stringBuffer (jm_getName_0 _rtsLayer))
            (jm_append_1 _stringBuffer (slot-value this 'f_SPACE))
            (jm_append_1 _stringBuffer (slot-value this 'f_AT))
            (jm_appendint_1 _stringBuffer (JR.i32 (+ (jm_getX_0 _viewPosition) (jm_getHalfWidth_0 _rtsLayer))))
            (jm_append_1 _stringBuffer (slot-value this 'f_SPACE))
            (jm_appendint_1 _stringBuffer (JR.i32 (+ (jm_getY_0 _viewPosition) (jm_getHalfHeight_0 _rtsLayer))))
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this (slot-value this 'f_METHOD))
            (if (jm_isInside_6 (slot-value this 'f_rectangleCollisionUtil) _rectX1 _rectY1 _rectX2 _rectY2 (JR.i32 (+ (jm_getX_0 _viewPosition) (jm_getHalfWidth_0 _rtsLayer))) (JR.i32 (+ (jm_getY_0 _viewPosition) (jm_getHalfHeight_0 _rtsLayer))))
                (progn
                (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value this 'f_ADDING)) (jm_getName_0 _rtsLayer))) this (slot-value this 'f_METHOD))
                (jm_select_0 _rtsLayer)
                (jm_addSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) _rtsLayer))))
                (setf _index (JR.i32 (- _index 1))))))
        (setf _gameLayer (jm_getLastSelectedRtsLayer_0 (jm_getSelectedBuildingPlayerGameInput_0 this)))
        (if (not (eq _gameLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (setf _lastRTSLayer _gameLayer)
            (if (not (eq (jm_getScrollSelectionForm_0 _lastRTSLayer) (ScrollSelectionForm.jm_getNullScrollSelectionForm_0)))
                (progn
                (jm_updateForm_2 this (jm_getScrollSelectionForm_0 _lastRTSLayer) (jm_getRTSFormInput_0 _lastRTSLayer))
                (jm_setSelectedRtsLayer_1 this _lastRTSLayer)))))
        (jm_updatePaintable_0 this))))

    
(unless (fboundp 'jm_processSelectionBoxMotionInput_1) (defgeneric jm_processSelectionBoxMotionInput_1 (this p1)))
(defmethod jm_processSelectionBoxMotionInput_1 ((this HumanRTSPlayerGameInput) _layerManager)
  (declare (ignorable this _layerManager))
  (let (_motionGestureEvent _motionGestureInput _point _index)
  (declare (ignorable _motionGestureEvent _motionGestureInput _point _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (jm_size_0 (jm_getMotionGestureInputList_0 this)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _motionGestureEvent (jm_get_1 (jm_getMotionGestureInputList_0 this) _index))
            (setf _motionGestureInput (jm_getMotionGesture_0 _motionGestureEvent))
            (setf _point (jm_getCurrentPoint_0 _motionGestureEvent))
            (if (eq _motionGestureInput (slot-value (slot-value this 'f_touchMotionGestureFactory) 'f_PRESSED))
                (progn
                (setf (slot-value this 'f_startPoint) _point)
                (setf (slot-value this 'f_endPoint) _point))
                (if (eq _motionGestureInput (slot-value (slot-value this 'f_touchMotionGestureFactory) 'f_RELEASED))
                (progn
                (setf (slot-value this 'f_endPoint) _point)
                (jm_makeSelection_0 this)
                (setf (slot-value this 'f_startPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
                (setf (slot-value this 'f_endPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO)))
                (progn
                (setf (slot-value this 'f_endPoint) _point)))))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_processMotionInput_1) (defgeneric jm_processMotionInput_1 (this p1)))
(defmethod jm_processMotionInput_1 ((this HumanRTSPlayerGameInput) _layerManager)
  (declare (ignorable this _layerManager))
  (let (_endDrag)
  (declare (ignorable _endDrag))
    (block jreturn
        (if (> (jm_size_0 (jm_getMotionGestureInputList_0 this)) 0)
            (progn
            (setf _endDrag (jm_processDraggingMotionInput_1 this _layerManager))
            (if (not (slot-value this 'f_isDragging))
                (progn
                (jm_processSelectionBoxMotionInput_1 this _layerManager)))
            (if _endDrag
                (progn
                (setf (slot-value this 'f_isDragging) nil)))))
        (jm_clear_0 (jm_getMotionGestureInputList_0 this)))))

    
(unless (fboundp 'jm_setSelectedRtsFormInput_1) (defgeneric jm_setSelectedRtsFormInput_1 (this p1)))
(defmethod jm_setSelectedRtsFormInput_1 ((this HumanRTSPlayerGameInput) _selectedRtsFormInput)
  (declare (ignorable this _selectedRtsFormInput))
  (let (_logUtil)
  (declare (ignorable _logUtil))
    (block jreturn
        (setf _logUtil (LogUtil.jm_getInstance_0))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START)) (jm_toString_1 (StringUtil.jm_getInstance_0) _selectedRtsFormInput))) this "setSelectedRtsFormInput")
        (call-next-method this _selectedRtsFormInput)
        (jm_setSelectedRtsLayer_1 this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))

    
(unless (fboundp 'jm_updateFormForLayer_1) (defgeneric jm_updateFormForLayer_1 (this p1)))
(defmethod jm_updateFormForLayer_1 ((this HumanRTSPlayerGameInput) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let (_scrollSelectionForm)
  (declare (ignorable _scrollSelectionForm))
    (block jreturn
        (setf _scrollSelectionForm (jm_getScrollSelectionForm_0 _rtsLayer))
        (if (and (not (eq _scrollSelectionForm (ScrollSelectionForm.jm_getNullScrollSelectionForm_0))) (eq (aref (jm_getGroupInterface_0 (jm_getRtsPlayerLayerInterface_0 this)) 0) (aref (jm_getGroupInterface_0 _rtsLayer) 0)))
            (progn
            (jm_updateForm_2 this _scrollSelectionForm (jm_getRTSFormInput_0 _rtsLayer))
            (jm_setSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (jm_setSelectedRtsLayer_1 this _rtsLayer))
            (progn
            (jm_setCurrentScrollSelectionForm_1 (jm_getRtsPlayerLayerInterface_0 this) (jm_getBuildingScrollSelectionForm_0 (jm_getRtsPlayerLayerInterface_0 this)))
            (jm_setSelectedRtsFormInput_1 this (jm_getRTSFormInput_0 (jm_getRtsPlayerLayerInterface_0 this)))
            (jm_setSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))))

    
(unless (fboundp 'jm_updateForm_2) (defgeneric jm_updateForm_2 (this p1 p2)))
(defmethod jm_updateForm_2 ((this HumanRTSPlayerGameInput) _scrollSelectionForm _rtfFormInput)
  (declare (ignorable this _scrollSelectionForm _rtfFormInput))
  (let ()
    (block jreturn
        (jm_setCurrentScrollSelectionForm_1 (jm_getRtsPlayerLayerInterface_0 this) _scrollSelectionForm)
        (jm_setSelectedRtsFormInput_1 this _rtfFormInput))))

    
(unless (fboundp 'jm_setSelectedRTSLayer_2) (defgeneric jm_setSelectedRTSLayer_2 (this p1 p2)))
(defmethod jm_setSelectedRTSLayer_2 ((this HumanRTSPlayerGameInput) _rtSLayer _geographicMapCellPosition)
  (declare (ignorable this _rtSLayer _geographicMapCellPosition))
  (let (_gameCanvas _endLevelNoBuildingSelectedTouchButtonsBuilder _rtsLayer _endLevelTouchButtonsBuilder)
  (declare (ignorable _gameCanvas _endLevelNoBuildingSelectedTouchButtonsBuilder _rtsLayer _endLevelTouchButtonsBuilder))
    (block jreturn
        (if (and (not (eq _rtSLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (not (eq (aref (jm_getGroupInterface_0 (jm_getRtsPlayerLayerInterface_0 this)) 0) (aref (jm_getGroupInterface_0 _rtSLayer) 0))))
            (progn
            (jm_add_1 (jm_getRtsPlayerLayerInterface_0 this) (ErrorSound.jm_getInstance_0))
            (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_notYoursGameNotificationEvent))
            (return-from jreturn)))
        (setf _gameCanvas (jm_getGameCanvas_0 this))
        (if (not (eq _rtSLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (jm_add_1 (jm_getRtsPlayerLayerInterface_0 this) (SelectBuildingSound.jm_getInstance_0))
            (setf _rtsLayer _rtSLayer)
            (jm_select_0 _rtsLayer)
            (jm_updateFormForLayer_1 this _rtsLayer)
            (if (eq (jm_getGameState_0 _gameCanvas) (slot-value (slot-value this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE))
                (progn
                (if (jm_isSelfUpgradeable_0 _rtsLayer)
                    (progn
                    (jm_updateCurrentTouchInputFactory_1 _gameCanvas (RTSTouchButtonsBuilder.jnew_0)))
                    (progn
                    (jm_updateCurrentTouchInputFactory_1 _gameCanvas (NoBuildingSelectedTouchButtonsBuilder.jnew_0)))))
                (progn
                (setf _endLevelTouchButtonsBuilder (EndLevelTouchButtonsBuilder.jnew_0))
                (if (not (null (slot-value this 'f_touchButtonsBuilderFactory)))
                    (progn
                    (jm_add_1 _endLevelTouchButtonsBuilder (jm_getInstance_0 (slot-value this 'f_touchButtonsBuilderFactory)))))
                (jm_updateCurrentTouchInputFactory_1 _gameCanvas _endLevelTouchButtonsBuilder))))
            (progn
            (jm_putF_3 (slot-value this 'f_logUtil) "Set Player Default Form" this "setSelectedRTSLayer")
            (jm_setCurrentScrollSelectionForm_1 (jm_getRtsPlayerLayerInterface_0 this) (jm_getBuildingScrollSelectionForm_0 (jm_getRtsPlayerLayerInterface_0 this)))
            (jm_setSelectedRtsFormInput_1 this (jm_getRTSFormInput_0 (jm_getRtsPlayerLayerInterface_0 this)))
            (jm_setSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (if (eq (jm_getGameState_0 _gameCanvas) (slot-value (slot-value this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE))
                (progn
                (jm_updateCurrentTouchInputFactory_1 _gameCanvas (NoBuildingSelectedTouchButtonsBuilder.jnew_0)))
                (progn
                (setf _endLevelNoBuildingSelectedTouchButtonsBuilder (EndLevelNoBuildingSelectedTouchButtonsBuilder.jnew_0))
                (if (not (null (slot-value this 'f_touchButtonsBuilderFactory)))
                    (progn
                    (jm_add_1 _endLevelNoBuildingSelectedTouchButtonsBuilder (jm_getInstance_0 (slot-value this 'f_touchButtonsBuilderFactory)))))
                (jm_updateCurrentTouchInputFactory_1 _gameCanvas _endLevelNoBuildingSelectedTouchButtonsBuilder)))))
        (jm_setSelectedGeographicCellPosition_1 (jm_getSelectedRtsFormInput_0 this) _geographicMapCellPosition)
        (jm_setSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) _rtSLayer)
        (jm_updatePaintable_0 this))))

    
(unless (fboundp 'jm_updatePaintable_0) (defgeneric jm_updatePaintable_0 (this)))
(defmethod jm_updatePaintable_0 ((this HumanRTSPlayerGameInput))
  (declare (ignorable this))
  (let (_list _rtsLayer _geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _list _rtsLayer _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (setf _list (jm_getSelectedBasicArrayList_0 (jm_getSelectedBuildingPlayerGameInput_0 this)))
        (if (> (jm_size_0 _list) 1)
            (progn
            (setf _geographicMapCompositeInterface (jm_getGameCanvas_0 this))
            (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
            (jm_setBasicColorP_1 (slot-value this 'f_multiSelectPaintable) (jm_getForegroundBasicColor_0 _geographicMapInterface))
            (jm_update_1 (slot-value this 'f_multiSelectPaintable) _list)
            (jm_updateRTSLayerInfoSelection_1 (jm_getRTSLayerInfoPaintable_0 this) (slot-value this 'f_multiSelectPaintable)))
            (if (= (jm_size_0 _list) 1)
            (progn
            (setf _rtsLayer (jm_get_1 _list 0))
            (jm_updateRTSLayerInfoSelection_1 (jm_getRTSLayerInfoPaintable_0 this) (jm_createHudPaintable_0 _rtsLayer)))
            (progn
            (jm_updateRTSLayerInfoInit_1 (jm_getRTSLayerInfoPaintable_0 this) (NullInitUpdatePaintable.jm_getInstance_0))))))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this HumanRTSPlayerGameInput) _graphics)
  (declare (ignorable this _graphics))
  (let (_rectX1 _rectY1 _rectX2 _rectY2)
  (declare (ignorable _rectX1 _rectY1 _rectX2 _rectY2))
    (block jreturn
        (call-next-method this _graphics)
        (if (and (not (eq (slot-value this 'f_startPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))) (not (eq (slot-value this 'f_endPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))))
            (progn
            (jm_setColor_1 _graphics (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED)))
            (setf _rectX1 (jm_getX_0 (slot-value this 'f_startPoint)))
            (setf _rectY1 (jm_getY_0 (slot-value this 'f_startPoint)))
            (setf _rectX2 (jm_getX_0 (slot-value this 'f_endPoint)))
            (setf _rectY2 (jm_getY_0 (slot-value this 'f_endPoint)))
            (if (> _rectX1 _rectX2)
                (progn
                (setf _rectX2 _rectX1)
                (setf _rectX1 (jm_getX_0 (slot-value this 'f_endPoint)))))
            (if (> _rectY1 _rectY2)
                (progn
                (setf _rectY2 _rectY1)
                (setf _rectY1 (jm_getY_0 (slot-value this 'f_endPoint)))))
            (jm_drawRect_4 _graphics _rectX1 _rectY1 (JR.i32 (- _rectX2 _rectX1)) (JR.i32 (- _rectY2 _rectY1))))))))

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (defgeneric jm_onMotionGestureEvent_1 (this p1)))
(defmethod jm_onMotionGestureEvent_1 ((this HumanRTSPlayerGameInput) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let ()
    (block jreturn
        (jm_add_1 (jm_getMotionGestureInputList_0 this) _motionGestureEvent))))

    
(unless (fboundp 'jm_onScrolledMotionGestureEvent_1) (defgeneric jm_onScrolledMotionGestureEvent_1 (this p1)))
(defmethod jm_onScrolledMotionGestureEvent_1 ((this HumanRTSPlayerGameInput) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getSelectedRtsLayer_0) (defgeneric jm_getSelectedRtsLayer_0 (this)))
(defmethod jm_getSelectedRtsLayer_0 ((this HumanRTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_selectedRtsLayer)))))

    
(unless (fboundp 'jm_setSelectedRtsLayer_1) (defgeneric jm_setSelectedRtsLayer_1 (this p1)))
(defmethod jm_setSelectedRtsLayer_1 ((this HumanRTSPlayerGameInput) _selectedRtsLayer)
  (declare (ignorable this _selectedRtsLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_selectedRtsLayer) _selectedRtsLayer))))
(JR.inheritStatics "HumanRTSPlayerGameInput" "RTSPlayerGameInput")
(JR.inheritStatics "HumanRTSPlayerGameInput" "BaseMotionGestureEventListener")


(JR.classPackage "HumanRTSPlayerGameInput" "org.allbinary.game.input")

