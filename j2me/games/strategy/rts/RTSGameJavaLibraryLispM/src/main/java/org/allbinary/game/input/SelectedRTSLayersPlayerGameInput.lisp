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

(defclass SelectedRTSLayersPlayerGameInput (PlayerGameInput)
  ((f_inputProcessorArray :initform nil)
   (f_list :initform nil)
   (f_isSingleKeyProcessing :initform nil)
   (f_selectedRTSLayersList :initform nil)
   (f_preSelectedRTSLayersList :initform nil)
   (f_paintSelectedRTSLayersList :initform nil)
   (f_rtsPlayerLayerInterface :initform nil)
   (f_selectRTSLayerVisitorInterface :initform nil)
   (f_upgradeGameNotificationEvent :initform nil)
   (f_noMoneyGameNotificationEvent :initform nil)
   (f_downgradeGameNotificationEvent :initform nil)))

    
(defun SelectedRTSLayersPlayerGameInput.jnew_5 (_towerInfoPaintable _rtsPlayerLayerInterface _list _playerInputId _selectRTSLayerVisitorFactoryInterface)
  (declare (ignorable _towerInfoPaintable _rtsPlayerLayerInterface _list _playerInputId _selectRTSLayerVisitorFactoryInterface))
  (let ((this (make-instance 'SelectedRTSLayersPlayerGameInput)))
    (SelectedRTSLayersPlayerGameInput.jinit_5 this _towerInfoPaintable _rtsPlayerLayerInterface _list _playerInputId _selectRTSLayerVisitorFactoryInterface)
    this))

(defun SelectedRTSLayersPlayerGameInput.jinit_5 (this _towerInfoPaintable _rtsPlayerLayerInterface _list _playerInputId _selectRTSLayerVisitorFactoryInterface)
  (declare (ignorable this _towerInfoPaintable _rtsPlayerLayerInterface _list _playerInputId _selectRTSLayerVisitorFactoryInterface))
  (let (_smallIntegerSingletonFactory _basicColorFactory)
  (declare (ignorable _smallIntegerSingletonFactory _basicColorFactory))
    (block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this _list (BasicArrayListD.jnew_0) _playerInputId)
    (setf (slot-value this 'f_inputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    
    (setf (slot-value this 'f_isSingleKeyProcessing) (or (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_REPEAT_PRESS)) (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_PRESS))))
    (setf (slot-value this 'f_selectedRTSLayersList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_preSelectedRTSLayersList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_paintSelectedRTSLayersList) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
    
    
    
    
     nil)
        (jm_initInputProcessors_0 this)
        (setf (slot-value this 'f_rtsPlayerLayerInterface) _rtsPlayerLayerInterface)
        (setf (slot-value this 'f_list) _list)
        (setf (slot-value this 'f_selectRTSLayerVisitorInterface) (jm_create_1 _selectRTSLayerVisitorFactoryInterface this))
        (setf _smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf _basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (slot-value this 'f_upgradeGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_UPGRADE) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_noMoneyGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NO_MONEY) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (slot-value this 'f_downgradeGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_DOWNGRADE) (jm_getAt_1 _smallIntegerSingletonFactory 2) (slot-value _basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(defmethod jm_setAllBinaryGameLayerManager_1 ((this SelectedRTSLayersPlayerGameInput) _allBinaryGameLayerManager)
  (declare (ignorable this _allBinaryGameLayerManager))
  (let (_geographicMapCompositeInterface _geographicMapInterface)
  (declare (ignorable _geographicMapCompositeInterface _geographicMapInterface))
    (block jreturn
        (setf _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (setf _geographicMapInterface (aref (jm_getGeographicMapInterface_0 _geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (slot-value this 'f_upgradeGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_noMoneyGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface))
        (jm_setBasicColorP_1 (slot-value this 'f_downgradeGameNotificationEvent) (jm_getForegroundBasicColor_0 _geographicMapInterface)))))

    
(unless (fboundp 'jm_isSelected_1) (defgeneric jm_isSelected_1 (this p1)))
(defmethod jm_isSelected_1 ((this SelectedRTSLayersPlayerGameInput) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (if (jm_contains_1 (slot-value this 'f_selectedRTSLayersList) _rtsLayer)
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_upgrade_0) (defgeneric jm_upgrade_0 (this)))
(defmethod jm_upgrade_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let (_anyChanged _rtsLayer _capital _upgradeCost _index _rtsPlayerGameInput)
  (declare (ignorable _anyChanged _rtsLayer _capital _upgradeCost _index _rtsPlayerGameInput))
    (block jreturn
        (setf _anyChanged nil)
        (progn
            (setf _index (JR.i32 (- (jm_size_0 (slot-value this 'f_selectedRTSLayersList)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _rtsLayer (jm_get_1 (slot-value this 'f_selectedRTSLayersList) _index))
            (if (jm_isUpgradeable_0 _rtsLayer)
                (progn
                (setf _capital (jm_getCapital_0 (slot-value this 'f_rtsPlayerLayerInterface)))
                (setf _upgradeCost (jm_getUpgradeCost_0 _rtsLayer))
                (if (<= _upgradeCost (jm_getTotalMoney_0 _capital))
                    (progn
                    (setf _anyChanged t)
                    (jm_add_1 (slot-value this 'f_rtsPlayerLayerInterface) (UpgradeSound.jm_getInstance_0))
                    (jm_upgrade_0 _rtsLayer)
                    (jm_removeMoney_1 _capital _upgradeCost)
                    (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 (slot-value this 'f_rtsPlayerLayerInterface)))
                        (progn
                        (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_upgradeGameNotificationEvent)))))
                    (progn
                    (jm_add_1 (slot-value this 'f_rtsPlayerLayerInterface) (ErrorSound.jm_getInstance_0))
                    (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 (slot-value this 'f_rtsPlayerLayerInterface)))
                        (progn
                        (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_noMoneyGameNotificationEvent)))))))))
                (setf _index (JR.i32 (- _index 1))))))
        (if _anyChanged
            (progn
            (setf _rtsPlayerGameInput (jm_getPlayerGameInput_0 (slot-value this 'f_rtsPlayerLayerInterface)))
            (jm_updatePaintable_0 _rtsPlayerGameInput))))))

    
(unless (fboundp 'jm_downgrade_0) (defgeneric jm_downgrade_0 (this)))
(defmethod jm_downgrade_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let (_anyChanged _rtsLayer _downgradeCost _capital _index _rtsPlayerGameInput)
  (declare (ignorable _anyChanged _rtsLayer _downgradeCost _capital _index _rtsPlayerGameInput))
    (block jreturn
        (setf _anyChanged nil)
        (progn
            (setf _index (jm_size_0 (slot-value this 'f_selectedRTSLayersList)))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (setf _rtsLayer (jm_get_1 (slot-value this 'f_selectedRTSLayersList) _index))
            (if (jm_isDowngradeable_0 _rtsLayer)
                (progn
                (setf _anyChanged t)
                (jm_add_1 (slot-value this 'f_rtsPlayerLayerInterface) (DowngradeSound.jm_getInstance_0))
                (setf _downgradeCost (jm_getDowngradeCost_0 _rtsLayer))
                (jm_downgrade_0 _rtsLayer)
                (setf _capital (jm_getCapital_0 (slot-value this 'f_rtsPlayerLayerInterface)))
                (jm_addMoney_1 _capital _downgradeCost)
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 (slot-value this 'f_rtsPlayerLayerInterface)))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (slot-value this 'f_downgradeGameNotificationEvent))))))))))
        (if _anyChanged
            (progn
            (setf _rtsPlayerGameInput (jm_getPlayerGameInput_0 (slot-value this 'f_rtsPlayerLayerInterface)))
            (jm_updatePaintable_0 _rtsPlayerGameInput))))))

    
(unless (fboundp 'jm_initInputProcessors_0) (defgeneric jm_initInputProcessors_0 (this)))
(defmethod jm_initInputProcessors_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM1)) (SelectedRTSLayersPlayerUpgradeGameInputProcessor.jnew_1 this))
        (setf (aref (slot-value this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM3)) (SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew_1 this))
        (GameInputProcessorUtil.jm_init_1 (slot-value this 'f_inputProcessorArray)))))

    
(unless (fboundp 'jm_processInputKey_1) (defgeneric jm_processInputKey_1 (this p1)))
(defmethod jm_processInputKey_1 ((this SelectedRTSLayersPlayerGameInput) _key)
  (declare (ignorable this _key))
  (let ()
    (block jreturn
        (if (not (null (slot-value this 'f_selectedRTSLayersList)))
            (progn
            (jm_processEvent_2 (aref (slot-value this 'f_inputProcessorArray) _key) (AllBinaryGameLayerManager.jm_getNullInstance_0) (GameKeyEvent.jstatic_NONE)))))))

    
(unless (fboundp 'jm_processInput_1) (defgeneric jm_processInput_1 (this p1)))
(defmethod jm_processInput_1 ((this SelectedRTSLayersPlayerGameInput) _layerManager)
  (declare (ignorable this _layerManager))
  (let (_size _key _gameKeyEvent _index)
  (declare (ignorable _size _key _gameKeyEvent _index))
    (block jreturn
        (handler-case (progn
            (setf _size (jm_size_0 (slot-value this 'f_list)))
            (setf _key 0)
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _gameKeyEvent (jm_get_1 (slot-value this 'f_list) _index))
                (setf _key (jm_getKey_0 _gameKeyEvent))
                (jm_processInputKey_1 this _key))
                    (setf _index (JR.i32 (+ _index 1))))))
            (if (slot-value this 'f_isSingleKeyProcessing)
                (progn
                (jm_clear_0 this))
                (progn
                (jm_update_0 this))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_gameInputStrings) 'f_PROCESS_INPUT) _e)))))))

    
(unless (fboundp 'jm_getSelectedBasicArrayList_0) (defgeneric jm_getSelectedBasicArrayList_0 (this)))
(defmethod jm_getSelectedBasicArrayList_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_selectedRTSLayersList)))))

    
(unless (fboundp 'jm_addSelectedRTSLayer_1) (defgeneric jm_addSelectedRTSLayer_1 (this p1)))
(defmethod jm_addSelectedRTSLayer_1 ((this SelectedRTSLayersPlayerGameInput) _selectedLayer)
  (declare (ignorable this _selectedLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_paintSelectedRTSLayersList) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
        (if (eq _selectedLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (progn
            (jm_deselectAll_0 this)
            (jm_clear_0 (slot-value this 'f_selectedRTSLayersList)))
            (progn
            (if (not (jm_contains_1 (slot-value this 'f_selectedRTSLayersList) _selectedLayer))
                (progn
                (jm_add_1 (slot-value this 'f_selectedRTSLayersList) _selectedLayer)))))
        (setf (slot-value this 'f_paintSelectedRTSLayersList) (slot-value this 'f_selectedRTSLayersList)))))

    
(unless (fboundp 'jm_setSelectedRTSLayer_1) (defgeneric jm_setSelectedRTSLayer_1 (this p1)))
(defmethod jm_setSelectedRTSLayer_1 ((this SelectedRTSLayersPlayerGameInput) _selectedLayer)
  (declare (ignorable this _selectedLayer))
  (let (_stringBuffer _tempList)
  (declare (ignorable _stringBuffer _tempList))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "Selected Layer: ")
        (if (not (null _selectedLayer))
            (progn
            (jm_append_1 _stringBuffer (jm_getName_0 _selectedLayer))))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "setSelectedRTSLayer")
        (setf (slot-value this 'f_paintSelectedRTSLayersList) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
        (jm_visit_1 (slot-value this 'f_selectRTSLayerVisitorInterface) _selectedLayer)
        (jm_deselectAll_0 this)
        (if (> (jm_size_0 (slot-value this 'f_selectedRTSLayersList)) 0)
            (progn
            (jm_clear_0 (jm_getPreSelectedRTSLayersList_0 this))
            (setf _tempList (jm_getPreSelectedRTSLayersList_0 this))
            (setf (slot-value this 'f_preSelectedRTSLayersList) (slot-value this 'f_selectedRTSLayersList))
            (setf (slot-value this 'f_selectedRTSLayersList) _tempList)
            (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Preselected: ") (jm_toString_0 (slot-value this 'f_preSelectedRTSLayersList)))) this "setSelectedRTSLayer")))
        (if (not (eq _selectedLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (jm_add_1 (slot-value this 'f_selectedRTSLayersList) _selectedLayer)))
        (setf (slot-value this 'f_paintSelectedRTSLayersList) (slot-value this 'f_selectedRTSLayersList)))))

    
(unless (fboundp 'jm_getLastSelectedRtsLayer_0) (defgeneric jm_getLastSelectedRtsLayer_0 (this)))
(defmethod jm_getLastSelectedRtsLayer_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (jm_isAnyRTSLayerSelected_0 this)
            (progn
            (return-from jreturn (jm_get_1 (slot-value this 'f_selectedRTSLayersList) (JR.i32 (- (jm_size_0 (slot-value this 'f_selectedRTSLayersList)) 1)))))
            (progn
            (return-from jreturn (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))))))

    
(unless (fboundp 'jm_selectAllPreselected_0) (defgeneric jm_selectAllPreselected_0 (this)))
(defmethod jm_selectAllPreselected_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let (_stringBuffer _rtsLayer _index)
  (declare (ignorable _stringBuffer _rtsLayer _index))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "Select all Preselected: ")
        (jm_append_1 _stringBuffer (jm_toString_0 (slot-value this 'f_preSelectedRTSLayersList)))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "selectAllPreselected")
        (progn
            (setf _index (JR.i32 (- (jm_size_0 (slot-value this 'f_preSelectedRTSLayersList)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _rtsLayer (jm_get_1 (slot-value this 'f_preSelectedRTSLayersList) _index))
            (jm_select_0 _rtsLayer))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_deselectAllPreselected_0) (defgeneric jm_deselectAllPreselected_0 (this)))
(defmethod jm_deselectAllPreselected_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let (_stringBuffer _rtsLayer _index)
  (declare (ignorable _stringBuffer _rtsLayer _index))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "Deselect all Preselected: ")
        (jm_append_1 _stringBuffer (jm_toString_0 (slot-value this 'f_preSelectedRTSLayersList)))
        (jm_putF_3 (slot-value this 'f_logUtil) (jm_toString_0 _stringBuffer) this "deselectAllPreselected")
        (progn
            (setf _index (JR.i32 (- (jm_size_0 (slot-value this 'f_preSelectedRTSLayersList)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _rtsLayer (jm_get_1 (slot-value this 'f_preSelectedRTSLayersList) _index))
            (jm_deselect_0 _rtsLayer))
                (setf _index (JR.i32 (- _index 1))))))
        (jm_clear_0 (slot-value this 'f_preSelectedRTSLayersList)))))

    
(unless (fboundp 'jm_deselectAll_0) (defgeneric jm_deselectAll_0 (this)))
(defmethod jm_deselectAll_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let (_rtsLayer _index)
  (declare (ignorable _rtsLayer _index))
    (block jreturn
        (progn
            (setf _index (JR.i32 (- (jm_size_0 (slot-value this 'f_selectedRTSLayersList)) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _rtsLayer (jm_get_1 (slot-value this 'f_selectedRTSLayersList) _index))
            (jm_deselect_0 _rtsLayer))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_isAnyRTSLayerSelected_0) (defgeneric jm_isAnyRTSLayerSelected_0 (this)))
(defmethod jm_isAnyRTSLayerSelected_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (= (jm_size_0 (slot-value this 'f_selectedRTSLayersList)) 0)
            (progn
            (return-from jreturn nil)))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_getPaintSelectedRTSLayersList_0) (defgeneric jm_getPaintSelectedRTSLayersList_0 (this)))
(defmethod jm_getPaintSelectedRTSLayersList_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_paintSelectedRTSLayersList)))))

    
(unless (fboundp 'jm_getPreSelectedRTSLayersList_0) (defgeneric jm_getPreSelectedRTSLayersList_0 (this)))
(defmethod jm_getPreSelectedRTSLayersList_0 ((this SelectedRTSLayersPlayerGameInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_preSelectedRTSLayersList)))))
(JR.inheritStatics "SelectedRTSLayersPlayerGameInput" "PlayerGameInput")


(JR.classPackage "SelectedRTSLayersPlayerGameInput" "org.allbinary.game.input")

