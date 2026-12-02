;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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

(defclass MapSelectionGameInputProcessor (Processor)
  ((f_logUtil :initform nil)
   (f_gameCanvas :initform nil)
   (f_raceTrackGeographicMapInterfaceFactoryInterface :initform nil)
   (f_preGameSelectorPaintable :initform nil)
   (f_inputTimeHelper :initform nil)
   (f_playerGameInput :initform nil)
   (f_lockedIndex :initform 0)
   (f_abRunnable :initform nil)))

(defclass MapSelectionGameInputProcessor_MapSelectionRunnable (ABRunnable)
  ((f_inputProcessor :initform nil)))

        
(defun MapSelectionGameInputProcessor_MapSelectionRunnable.jnew_1 (_inputProcessor)
  (declare (ignorable _inputProcessor))
  (let ((this (make-instance 'MapSelectionGameInputProcessor_MapSelectionRunnable)))
    (MapSelectionGameInputProcessor_MapSelectionRunnable.jinit_1 this _inputProcessor)
    this))

(defun MapSelectionGameInputProcessor_MapSelectionRunnable.jinit_1 (this _inputProcessor)
  (declare (ignorable this _inputProcessor))
  (JR.superInit "ABRunnable" 0 this)
        
  (let ()
    (block jreturn
            (setf (slot-value this 'f_inputProcessor) _inputProcessor)))
  this)

        
(unless (fboundp 'jm_run_0) (defgeneric jm_run_0 (this)))
(defmethod jm_run_0 ((this MapSelectionGameInputProcessor_MapSelectionRunnable))
  (declare (ignorable this))
  (let (_track _wave _logUtil _commonStrings)
  (declare (ignorable _track _wave _logUtil _commonStrings))
    (block jreturn
            (handler-case (progn
                (jm_setRunning_1 this t)
                (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
                (setf _track (JR.i32 (+ (jm_getSelectedIndex_0 (jm_getPreGameSelectionForm_0 (slot-value (slot-value this 'f_inputProcessor) 'f_preGameSelectorPaintable))) 1)))
                (setf _wave (jm_getFirstWaveWithTrack_1 (slot-value (slot-value this 'f_inputProcessor) 'f_raceTrackGeographicMapInterfaceFactoryInterface) _track))
                (jm_setCurrentLevel_1 (jm_getGameInfo_0 (jm_getLayerManager_0 (slot-value (slot-value this 'f_inputProcessor) 'f_gameCanvas))) _wave)
                (jm_buildGameInit_1 (slot-value (slot-value this 'f_inputProcessor) 'f_gameCanvas) nil)
                (jm_removeListener_1 (GameKeyEventHandler.jm_getInstance_0) (jm_getPlayerGameInput_0 (slot-value this 'f_inputProcessor)))
                (jm_setRunning_1 this nil))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (jm_setRunning_1 this nil)
                (setf _logUtil (LogUtil.jm_getInstance_0))
                (setf _commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 _logUtil (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_RUN) _e)))))))
(JR.inheritStatics "MapSelectionGameInputProcessor_MapSelectionRunnable" "ABRunnable")


    
(defun MapSelectionGameInputProcessor.jnew_4 (_gameCanvas _raceTrackGeographicMapInterfaceFactoryInterface _mapSelectorPaintable _lockedIndex)
  (declare (ignorable _gameCanvas _raceTrackGeographicMapInterfaceFactoryInterface _mapSelectorPaintable _lockedIndex))
  (let ((this (make-instance 'MapSelectionGameInputProcessor)))
    (MapSelectionGameInputProcessor.jinit_4 this _gameCanvas _raceTrackGeographicMapInterfaceFactoryInterface _mapSelectorPaintable _lockedIndex)
    this))

(defun MapSelectionGameInputProcessor.jinit_4 (this _gameCanvas _raceTrackGeographicMapInterfaceFactoryInterface _mapSelectorPaintable _lockedIndex)
  (declare (ignorable this _gameCanvas _raceTrackGeographicMapInterfaceFactoryInterface _mapSelectorPaintable _lockedIndex))
  (JR.superInit "Processor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    (setf (slot-value this 'f_inputTimeHelper) (TimeDelayHelper.jnew_1 650))
    
    
    (setf (slot-value this 'f_abRunnable) (MapSelectionGameInputProcessor_MapSelectionRunnable.jnew_1 this))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_gameCanvas) _gameCanvas)
        (setf (slot-value this 'f_raceTrackGeographicMapInterfaceFactoryInterface) _raceTrackGeographicMapInterfaceFactoryInterface)
        (setf (slot-value this 'f_preGameSelectorPaintable) _mapSelectorPaintable)
        (setf (slot-value this 'f_playerGameInput) (GameInputProcessorComposite.jnew_2 "Map Selection" this))
        (setf (slot-value this 'f_lockedIndex) _lockedIndex)))
  this)

    
(unless (fboundp 'jm_process_0) (defgeneric jm_process_0 (this)))
(defmethod jm_process_0 ((this MapSelectionGameInputProcessor))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_update_0 (jm_getPlayerGameInput_0 this)))))

    
(unless (fboundp 'jm_onInput_1) (defgeneric jm_onInput_1 (this p1)))
(defmethod jm_onInput_1 ((this MapSelectionGameInputProcessor) _list)
  (declare (ignorable this _list))
  (let (_size _anyType _key _selectedIndex _index)
  (declare (ignorable _size _anyType _key _selectedIndex _index))
    (block jreturn
        (setf _size (jm_size_0 _list))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _anyType (jm_get_1 _list _index))
            (setf _key (GameKeyEventUtil.jm_getKey_1 _anyType))
            (if (or (or (or (= _key (Canvas.jstatic_LEFT)) (= _key (Canvas.jstatic_RIGHT))) (= _key (Canvas.jstatic_UP))) (= _key (Canvas.jstatic_DOWN)))
                (progn
                (if (jm_isTimeTNT_0 (slot-value this 'f_inputTimeHelper))
                    (progn
                    (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
                    (jm_processInputKey_1 (jm_getPreGameSelectionForm_0 (slot-value this 'f_preGameSelectorPaintable)) _key)
                    (return-from jbreak))))
                (if (= _key (Canvas.jstatic_KEY_NUM0))
                (progn
                (setf _selectedIndex (jm_getSelectedIndex_0 (jm_getPreGameSelectionForm_0 (slot-value this 'f_preGameSelectorPaintable))))
                (if (or (< _selectedIndex (slot-value this 'f_lockedIndex)) (not (jm_isLocked_0 (LockedUtil.jm_getInstance_0))))
                    (progn
                    (if (not (jm_isRunning_0 (slot-value this 'f_abRunnable)))
                        (progn
                        (jm_setRunning_1 (slot-value this 'f_abRunnable) t)
                        (jm_processThread_1 (ThreadObjectUtil.jm_getInstance_0) (slot-value this 'f_abRunnable))))
                    (return-from jbreak))
                    (progn
                    (jm_fire_0 (LockedFeatureNotificationUtil.jm_getInstance_0)))))))
            (jm_clear_0 _list))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_processInput_1) (defgeneric jm_processInput_1 (this p1)))
(defmethod jm_processInput_1 ((this MapSelectionGameInputProcessor) _layerManager)
  (declare (ignorable this _layerManager))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_initInputProcessors_0) (defgeneric jm_initInputProcessors_0 (this)))
(defmethod jm_initInputProcessors_0 ((this MapSelectionGameInputProcessor))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_getName_0) (defgeneric jm_getName_0 (this)))
(defmethod jm_getName_0 ((this MapSelectionGameInputProcessor))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_toString_0 this)))))

    
(unless (fboundp 'jm_getPlayerGameInput_0) (defgeneric jm_getPlayerGameInput_0 (this)))
(defmethod jm_getPlayerGameInput_0 ((this MapSelectionGameInputProcessor))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_playerGameInput)))))
(JR.inheritStatics "MapSelectionGameInputProcessor" "Processor")
(JR.inheritStatics "MapSelectionGameInputProcessor" "GameInputProcessorInterface")
(JR.inheritStatics "MapSelectionGameInputProcessor" "PlayerGameInputCompositeInterface")


(JR.classPackage "MapSelectionGameInputProcessor" "org.allbinary.game.input")

