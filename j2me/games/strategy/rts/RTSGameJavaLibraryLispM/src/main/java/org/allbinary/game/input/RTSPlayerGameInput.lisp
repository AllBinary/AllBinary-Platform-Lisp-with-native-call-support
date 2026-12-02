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

(defclass RTSPlayerGameInput (PlayerGameInput)
  ((f_inputProcessorArray :initform nil)
   (f_removeInputProcessorArray :initform nil)
   (f_inputList :initform nil)
   (f_isSingleKeyProcessing :initform nil)
   (f_gameCanvas :initform nil)
   (f_motionGestureInputList :initform nil)
   (f_scrollPlayerGameInput :initform nil)
   (f_selectedRTSLayerPlayerGameInput :initform nil)
   (f_towerInfoPaintable :initform nil)
   (f_rtsPlayerLayerInterface :initform nil)
   (f_layerPositionFinderInterface :initform nil)
   (f_selectedRtsFormInput :initform nil)))

    
(defun RTSPlayerGameInput.jnew_7 (_gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface)
  (declare (ignorable _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface))
  (let ((this (make-instance 'RTSPlayerGameInput)))
    (RTSPlayerGameInput.jinit_7 this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface)
    this))

(defun RTSPlayerGameInput.jinit_7 (this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface)
  (declare (ignorable this _gameCanvas _inputList _playerInputId _towerInfoPaintable _rtsPlayerLayerInterface _layerPositionFinderInterface _selectRTSLayerVisitorFactoryInterface))
  (let (_geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this _inputList (BasicArrayListD.jnew_0) _playerInputId)
    (setf (slot-value this 'f_inputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    (setf (slot-value this 'f_removeInputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    
    (setf (slot-value this 'f_isSingleKeyProcessing) (or (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_REPEAT_PRESS)) (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_PRESS))))
    
    (setf (slot-value this 'f_motionGestureInputList) (BasicArrayListD.jnew_0))
    
    
    
    
    
    (setf (slot-value this 'f_selectedRtsFormInput) (NullRTSFormInputFactory.jm_getInstance_0)) nil)
        (jm_initInputProcessors_0 this)
        (setf (slot-value this 'f_gameCanvas) _gameCanvas)
        (setf (slot-value this 'f_inputList) _inputList)
        (setf (slot-value this 'f_towerInfoPaintable) _towerInfoPaintable)
        (setf (slot-value this 'f_rtsPlayerLayerInterface) _rtsPlayerLayerInterface)
        (setf (slot-value this 'f_selectedRTSLayerPlayerGameInput) (SelectedRTSLayersPlayerGameInput.jnew_5 (jm_getRTSLayerInfoPaintable_0 this) (jm_getRtsPlayerLayerInterface_0 this) (slot-value this 'f_inputList) _playerInputId _selectRTSLayerVisitorFactoryInterface))
        (if (not (eq (slot-value this 'f_rtsPlayerLayerInterface) (NullRTSLayer.jstatic_NULL_RTS_LAYER)))
            (progn
            (jm_setSelectedRtsFormInput_1 this (jm_getRTSFormInput_0 (slot-value this 'f_rtsPlayerLayerInterface)))))
        (setf _geographicMapCompositeInterface (jm_getLayerManager_0 (slot-value this 'f_gameCanvas)))
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf (slot-value this 'f_scrollPlayerGameInput) (ScrollMapPlayerGameInput.jnew_3 _geographicMapInterface (slot-value this 'f_inputList) _playerInputId))
        (setf (slot-value this 'f_layerPositionFinderInterface) _layerPositionFinderInterface)))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this RTSPlayerGameInput) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let ()
    (block jreturn
        (jm_setAllBinaryGameLayerManager_1 (slot-value this 'f_selectedRTSLayerPlayerGameInput) _allBinaryGameLayerManager)
        (if (not (eq (slot-value this 'f_selectedRtsFormInput) (NullRTSFormInputFactory.jm_getInstance_0)))
            (progn
            (jm_setAllBinaryGameLayerManager_1 (slot-value this 'f_selectedRtsFormInput) _allBinaryGameLayerManager))))))

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(defmethod jm_onDisplayChangeEvent_1 ((this RTSPlayerGameInput) _displayChangeEvent)
  (declare (ignorable this _displayChangeEvent))
  (let ()
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_START) this "onDisplayChangeEvent")
            (jm_update_0 (jm_getRTSLayerInfoPaintable_0 this)))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this "onDisplayChangeEvent" _e)))))))

    
(unless (fboundp 'jm_left_0) (defgeneric jm_left_0 (this)))
(defmethod jm_left_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_processInputKey_1 (jm_getCurrentScrollSelectionForm_0 (slot-value this 'f_rtsPlayerLayerInterface)) (Canvas.jstatic_LEFT)))))

    
(unless (fboundp 'jm_right_0) (defgeneric jm_right_0 (this)))
(defmethod jm_right_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_processInputKey_1 (jm_getCurrentScrollSelectionForm_0 (slot-value this 'f_rtsPlayerLayerInterface)) (Canvas.jstatic_RIGHT)))))

    
(unless (fboundp 'jm_initInputProcessors_0) (defgeneric jm_initInputProcessors_0 (this)))
(defmethod jm_initInputProcessors_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_LEFT)) (RTSPlayerLeftGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM0)) (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_LEFT)))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_RIGHT)) (RTSPlayerRightGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_KEY_POUND)) (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_RIGHT)))
        (setf (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)) (RTSPlayerFireGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM3)) (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (setf (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM3)) (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (setf (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_LEFT)) (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (setf (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_RIGHT)) (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (setf (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM0)) (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (setf (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_POUND)) (aref (slot-value this 'f_removeInputProcessorArray) (Canvas.jstatic_KEY_NUM1)))
        (GameInputProcessorUtil.jm_init_1 (slot-value this 'f_inputProcessorArray))
        (GameInputProcessorUtil.jm_init_1 (slot-value this 'f_removeInputProcessorArray)))))

    
(unless (fboundp 'jm_processInput_1) (defgeneric jm_processInput_1 (this p1)))
(defmethod jm_processInput_1 ((this RTSPlayerGameInput) _layerManager)
  (declare (ignorable this _layerManager))
  (let (_size _key _gameKeyEvent _index)
  (declare (ignorable _size _key _gameKeyEvent _index))
    (block jreturn
        (handler-case (progn
            (jm_processMotionInput_1 this _layerManager)
            (setf _size (jm_size_0 (slot-value this 'f_inputList)))
            (setf _key 0)
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _gameKeyEvent (jm_get_1 (slot-value this 'f_inputList) _index))
                (setf _key (jm_getKey_0 _gameKeyEvent))
                (jm_processInputKey_1 (jm_getScrollPlayerGameInput_0 this) _key)
                (jm_processInputKey_1 (jm_getSelectedBuildingPlayerGameInput_0 this) _key)
                (jm_processEvent_2 (aref (slot-value this 'f_inputProcessorArray) _key) _layerManager _gameKeyEvent)
                (jm_processEvent_2 (aref (slot-value this 'f_removeInputProcessorArray) _key) _layerManager _gameKeyEvent))
                    (setf _index (JR.i32 (+ _index 1))))))
            (if (jm_isIsSingleKeyProcessing_0 this)
                (progn
                (jm_clear_0 this))
                (progn
                (jm_update_0 this))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_gameInputStrings) 'f_PROCESS_INPUT) _e)))))))

    
(unless (fboundp 'jm_processMotionInput_1) (defgeneric jm_processMotionInput_1 (this p1)))
(defmethod jm_processMotionInput_1 ((this RTSPlayerGameInput) _layerManager)
  (declare (ignorable this _layerManager))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_select_1) (defgeneric jm_select_1 (this p1)))
(defmethod jm_select_1 ((this RTSPlayerGameInput) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let (_point _geographicMapCompositeInterface _geographicMapInterface _allBinaryTiledLayer _x _y _geographicMapCellPosition _commonLabels _layer _foundRTSLayer)
  (declare (ignorable _point _geographicMapCompositeInterface _geographicMapInterface _allBinaryTiledLayer _x _y _geographicMapCellPosition _commonLabels _layer _foundRTSLayer))
    (block jreturn
        (setf _point (jm_getCurrentPoint_0 _motionGestureEvent))
        (setf _geographicMapCompositeInterface (jm_getLayerManager_0 (slot-value this 'f_gameCanvas)))
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (setf _x (JR.i32 (+ (jm_getX_0 _point) (jm_getXP_0 _allBinaryTiledLayer))))
        (setf _y (JR.i32 (+ (jm_getY_0 _point) (jm_getYP_0 _allBinaryTiledLayer))))
        (setf _geographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 _geographicMapInterface _x _y))
        (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
            (setf _layer (jm_getLayerInterface_1 (slot-value this 'f_layerPositionFinderInterface) _geographicMapCellPosition))
            (if (eq _layer (AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER))
                (progn
                (setf _layer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
                (progn
                (setf _geographicMapCellPosition (jm_getCellPositionAtXY_2 _geographicMapInterface (jm_getXP_0 _layer) (jm_getYP_0 _layer)))))
            (setf _foundRTSLayer _layer)
            (jm_setSelectedRTSLayer_2 this _foundRTSLayer _geographicMapCellPosition))
            (progn
            (setf _commonLabels (CommonLabels.jm_getInstance_0))
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Off Of Map -") (slot-value _commonLabels 'f_WIDTH_LABEL)) (jm_getWidth_0 _allBinaryTiledLayer)) (slot-value _commonLabels 'f_HEIGHT_LABEL)) (jm_getHeight_0 _allBinaryTiledLayer))) this "select"))))))

    
(unless (fboundp 'jm_setSelectedRTSLayer_2) (defgeneric jm_setSelectedRTSLayer_2 (this p1 p2)))
(defmethod jm_setSelectedRTSLayer_2 ((this RTSPlayerGameInput) _rtsLayer _geographicMapCellPosition)
  (declare (ignorable this _rtsLayer _geographicMapCellPosition))
  (let ()
    (block jreturn
        (jm_setSelectedRTSLayer_1 (jm_getSelectedBuildingPlayerGameInput_0 this) _rtsLayer))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this RTSPlayerGameInput) _graphics)
  (declare (ignorable this _graphics))
  (let (_geographicMapCellPosition _geographicMapCompositeInterface _geographicMapInterface _allBinaryTiledLayer _list _width _height _point _rtsLayer _index)
  (declare (ignorable _geographicMapCellPosition _geographicMapCompositeInterface _geographicMapInterface _allBinaryTiledLayer _list _width _height _point _rtsLayer _index))
    (block jreturn
        (setf _geographicMapCellPosition (jm_getSelectedGeographicCellPosition_0 (jm_getSelectedRtsFormInput_0 this)))
        (setf _geographicMapCompositeInterface (jm_getLayerManager_0 (slot-value this 'f_gameCanvas)))
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (setf _allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 _geographicMapInterface))
        (jm_setColor_1 _graphics (jm_intValue_0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN)))
        (setf _list (jm_getPaintSelectedRTSLayersList_0 (jm_getSelectedBuildingPlayerGameInput_0 this)))
        (setf _width 0)
        (setf _height 0)
        (if (> (jm_size_0 _list) 0)
            (progn
            (progn
                (setf _index (JR.i32 (- (jm_size_0 _list) 1)))
                (block jbreak (loop while (>= _index 0) do
                    (block jcontinue
                (setf _rtsLayer (jm_get_1 _list _index))
                (setf _width (jm_getWidth_0 _rtsLayer))
                (setf _height (jm_getHeight_0 _rtsLayer))
                (jm_drawRect_4 _graphics (JR.i32 (- (jm_getXP_0 _rtsLayer) (jm_getXP_0 _allBinaryTiledLayer))) (JR.i32 (- (jm_getYP_0 _rtsLayer) (jm_getYP_0 _allBinaryTiledLayer))) _width _height))
                    (setf _index (JR.i32 (- _index 1)))))))
            (if (not (eq _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf _point (jm_getPoint_0 _geographicMapCellPosition))
            (setf _width (jm_getCellWidth_0 _allBinaryTiledLayer))
            (setf _height (jm_getCellHeight_0 _allBinaryTiledLayer))
            (jm_drawRect_4 _graphics (JR.i32 (- (jm_getX_0 _point) (jm_getXP_0 _allBinaryTiledLayer))) (JR.i32 (- (jm_getY_0 _point) (jm_getYP_0 _allBinaryTiledLayer))) _width _height)))))))

    
(unless (fboundp 'jm_updatePaintable_0) (defgeneric jm_updatePaintable_0 (this)))
(defmethod jm_updatePaintable_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getSelectedBuildingPlayerGameInput_0) (defgeneric jm_getSelectedBuildingPlayerGameInput_0 (this)))
(defmethod jm_getSelectedBuildingPlayerGameInput_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_selectedRTSLayerPlayerGameInput)))))

    
(unless (fboundp 'jm_getSelectedRtsFormInput_0) (defgeneric jm_getSelectedRtsFormInput_0 (this)))
(defmethod jm_getSelectedRtsFormInput_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_selectedRtsFormInput)))))

    
(unless (fboundp 'jm_setSelectedRtsFormInput_1) (defgeneric jm_setSelectedRtsFormInput_1 (this p1)))
(defmethod jm_setSelectedRtsFormInput_1 ((this RTSPlayerGameInput) _selectedRtsFormInput)
  (declare (ignorable this _selectedRtsFormInput))
  (let ()
    (block jreturn
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "RTSFormInput: ") (jm_toString_1 (StringUtil.jm_getInstance_0) _selectedRtsFormInput))) this "setSelectedRtsFormInput")
        (setf (slot-value this 'f_selectedRtsFormInput) _selectedRtsFormInput))))

    
(unless (fboundp 'jm_getRtsPlayerLayerInterface_0) (defgeneric jm_getRtsPlayerLayerInterface_0 (this)))
(defmethod jm_getRtsPlayerLayerInterface_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_rtsPlayerLayerInterface)))))

    
(unless (fboundp 'jm_getRTSLayerInfoPaintable_0) (defgeneric jm_getRTSLayerInfoPaintable_0 (this)))
(defmethod jm_getRTSLayerInfoPaintable_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_towerInfoPaintable)))))

    
(unless (fboundp 'jm_getMotionGestureInputList_0) (defgeneric jm_getMotionGestureInputList_0 (this)))
(defmethod jm_getMotionGestureInputList_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_motionGestureInputList)))))

    
(unless (fboundp 'jm_getGameCanvas_0) (defgeneric jm_getGameCanvas_0 (this)))
(defmethod jm_getGameCanvas_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_gameCanvas)))))

    
(unless (fboundp 'jm_isIsSingleKeyProcessing_0) (defgeneric jm_isIsSingleKeyProcessing_0 (this)))
(defmethod jm_isIsSingleKeyProcessing_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_isSingleKeyProcessing)))))

    
(unless (fboundp 'jm_getScrollPlayerGameInput_0) (defgeneric jm_getScrollPlayerGameInput_0 (this)))
(defmethod jm_getScrollPlayerGameInput_0 ((this RTSPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_scrollPlayerGameInput)))))
(JR.inheritStatics "RTSPlayerGameInput" "PlayerGameInput")


(JR.classPackage "RTSPlayerGameInput" "org.allbinary.game.input")

